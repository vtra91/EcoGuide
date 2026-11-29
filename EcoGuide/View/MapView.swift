import SwiftUI
import MapKit

struct MapView: View {
    @State var cameraPos: MapCameraPosition = .region(
        MKCoordinateRegion (
            center: CLLocationCoordinate2D(
                            latitude: 53.5,    // центр Байкала
                            longitude: 108.0
                        ),
                        span: MKCoordinateSpan(
                            latitudeDelta: 5.0,   // насколько "широко" смотрим по вертикали
                            longitudeDelta: 5.0   // насколько "широко" смотрим по горизонтали
                        )
        )
        )
    @State var searchObject = ""
    @State private var isShowingSheet = true
    var body: some View {
        ZStack {
            NavigationStack { 
                VStack {
                    HStack {
                        Text("Карта")
                            .font(.title.bold())
                        Spacer()
                        Image(systemName: "square.3.layers.3d")
                            .padding(.horizontal)
                        Image(systemName: "square.and.arrow.down")
                            .padding(.horizontal)
                    }
                    .padding(.horizontal)
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.gray)
                        TextField("Найти маршрут или место", text: $searchObject)
                            

                    }
                    .padding(8)
                    .overlay {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(.clear)
                            .stroke(.gray)
                        
                    }
                    .padding(4)
                    .contentShape(RoundedRectangle(cornerRadius: 16))
                    Map(position: $cameraPos)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .overlay {
                                    Button (
                                        action: {},
                                        label: {
                                            ZStack {
                                                Circle()
                                                    .fill(.white)
                                                    .frame(width: 30)
                                                Image(systemName: "teddybear")
                                            }
                                                
                                            }
                                    )
                                }
                    //            .padding()
                }
                .sheet(isPresented: $isShowingSheet) {
                    VStack {
                        HStack {
                            Text("Рядом с вами").bold()
                            Spacer()
                        }
                        HStack {
                            NearObject()
                            NearObject()
                        }
                    }
                    .padding(24)
                    .presentationDetents([.fraction(0.2), .medium, .large])
                    .presentationBackgroundInteraction(.enabled(upThrough: .medium))
                    
                    Spacer()
                }

            }
        }

        
            
    }
}

#Preview {
    MapView()
}

struct NearObject: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
    }
}
