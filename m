From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphonenumber: split outputs
Date: Sun, 11 Jan 2026 19:55:35 +0000
Message-ID: <479123.patch.5b9509bf00b4@nixpkgs.nixlore.dev>
In-Reply-To: <479123@nixpkgs.nixlore.dev>
References: <479123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479123/commits/5b9509bf00b4f24658dcbf6e0bbe3645ff5254cd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libphonenumber/cmake-include-dir.patch | 34 +++++++++++++++++++
 pkgs/by-name/li/libphonenumber/package.nix    |  7 ++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/li/libphonenumber/cmake-include-dir.patch

diff --git a/pkgs/by-name/li/libphonenumber/cmake-include-dir.patch b/pkgs/by-name/li/libphonenumber/cmake-include-dir.patch
new file mode 100644
index 000000000000..59de2beb6480
--- /dev/null
+++ b/pkgs/by-name/li/libphonenumber/cmake-include-dir.patch
@@ -0,0 +1,34 @@
+--- a/cpp/CMakeLists.txt
++++ b/cpp/CMakeLists.txt
+@@ -458,12 +458,12 @@ if (BUILD_STATIC_LIB)
+   # Build a static library (without -fPIC).
+   add_library (phonenumber STATIC ${SOURCES})
+   target_link_libraries (phonenumber ${LIBRARY_DEPS})
+-  target_include_directories(phonenumber PUBLIC $<INSTALL_INTERFACE:include>)
++  target_include_directories(phonenumber PUBLIC $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+
+   if (BUILD_GEOCODER)
+     add_library (geocoding STATIC ${GEOCODING_SOURCES})
+     target_link_libraries (geocoding ${LIBRARY_DEPS})
+-    target_include_directories(geocoding PUBLIC $<INSTALL_INTERFACE:include>)
++    target_include_directories(geocoding PUBLIC $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+     add_dependencies (geocoding generate_geocoding_data)
+     add_dependencies (phonenumber generate_geocoding_data)
+   endif ()
+@@ -478,7 +478,7 @@ if (BUILD_SHARED_LIBS)
+   # Build a shared library (with -fPIC).
+   add_library (phonenumber-shared SHARED ${SOURCES})
+   target_link_libraries (phonenumber-shared ${LIBRARY_DEPS})
+-  target_include_directories(phonenumber-shared PUBLIC $<INSTALL_INTERFACE:include>)
++  target_include_directories(phonenumber-shared PUBLIC $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+
+   set_target_properties (phonenumber-shared
+     PROPERTIES
+@@ -494,7 +494,7 @@ if (BUILD_SHARED_LIBS)
+   if (BUILD_GEOCODER)
+     add_library (geocoding-shared SHARED ${GEOCODING_SOURCES})
+     target_link_libraries (geocoding-shared ${LIBRARY_DEPS})
+-    target_include_directories(geocoding-shared PUBLIC $<INSTALL_INTERFACE:include>)
++    target_include_directories(geocoding-shared PUBLIC $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+     add_dependencies (geocoding-shared generate_geocoding_data)
+     add_dependencies (phonenumber-shared generate_geocoding_data)
\ No newline at end of file
diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 47887927a754..e334b09f1232 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -28,6 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     # An earlier version of this patch was submitted upstream but did not get
     # any interest there - https://github.com/google/libphonenumber/pull/2921
     ./build-reproducibility.patch
+    # Fix include directory in generated cmake files with split outputs
+    ./cmake-include-dir.patch
+  ];
+
+  outputs = [
+    "out"
+    "dev"
   ];
 
   nativeBuildInputs = [
