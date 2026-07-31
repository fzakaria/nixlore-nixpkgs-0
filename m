From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] valhalla: migrate to pkgs/by-name
Date: Fri, 31 Jul 2026 11:22:27 +0000
Message-ID: <547718.patch.c12fda4aebc9@nixpkgs.nixlore.dev>
In-Reply-To: <547718@nixpkgs.nixlore.dev>
References: <547718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547718/commits/c12fda4aebc9ce91bc53bdfe407895c9fd8cba30
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valhalla/package.nix          | 105 ++++++++++++++++++
 .../libraries/valhalla/default.nix            | 105 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 105 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/va/valhalla/package.nix
 delete mode 100644 pkgs/development/libraries/valhalla/default.nix

diff --git a/pkgs/by-name/va/valhalla/package.nix b/pkgs/by-name/va/valhalla/package.nix
new file mode 100644
index 000000000000..c413808d84d5
--- /dev/null
+++ b/pkgs/by-name/va/valhalla/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  boost,
+  curl,
+  cxxopts,
+  expat,
+  geos,
+  libgeotiff,
+  libspatialite,
+  libtiff,
+  luajit,
+  lz4,
+  openssl,
+  prime-server,
+  protobuf,
+  python3,
+  rapidjson,
+  spatialite-tools,
+  sqlite,
+  zeromq,
+  zlib,
+  testers,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "valhalla";
+  version = "3.8.3";
+
+  src = fetchFromGitHub {
+    owner = "valhalla";
+    repo = "valhalla";
+    tag = finalAttrs.version;
+    hash = "sha256-wWiiadJqoZylV2YK+mu+cQBfd597id39RQgwaQDtvW4=";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    substituteInPlace src/bindings/python/CMakeLists.txt \
+      --replace-fail "\''${Python_SITEARCH}" "${placeholder "out"}/${python3.sitePackages}"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    spatialite-tools
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "ENABLE_TESTS" false)
+    (lib.cmakeBool "ENABLE_SINGLE_FILES_WERROR" false)
+    (lib.cmakeBool "PREFER_EXTERNAL_DEPS" true)
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # On darwin Valhalla only looks at the Homebrew paths
+    (lib.cmakeFeature "SQLITE3_INCLUDE_DIR" "${lib.getDev sqlite}/include")
+    (lib.cmakeFeature "SQLITE3_LIBRARY" "${lib.getLib sqlite}/lib/libsqlite3.dylib")
+  ];
+
+  buildInputs = [
+    boost
+    cxxopts
+    expat
+    libgeotiff
+    libtiff
+    lz4
+    openssl
+    python3
+    rapidjson
+    zeromq
+  ];
+
+  propagatedBuildInputs = [
+    curl
+    geos
+    libspatialite
+    luajit
+    prime-server
+    protobuf
+    sqlite
+    zlib
+  ];
+
+  passthru = {
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    changelog = "https://github.com/valhalla/valhalla/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Open Source Routing Engine for OpenStreetMap";
+    homepage = "https://valhalla.readthedocs.io/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.Thra11 ];
+    pkgConfigModules = [ "libvalhalla" ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
deleted file mode 100644
index c413808d84d5..000000000000
--- a/pkgs/development/libraries/valhalla/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  boost,
-  curl,
-  cxxopts,
-  expat,
-  geos,
-  libgeotiff,
-  libspatialite,
-  libtiff,
-  luajit,
-  lz4,
-  openssl,
-  prime-server,
-  protobuf,
-  python3,
-  rapidjson,
-  spatialite-tools,
-  sqlite,
-  zeromq,
-  zlib,
-  testers,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "valhalla";
-  version = "3.8.3";
-
-  src = fetchFromGitHub {
-    owner = "valhalla";
-    repo = "valhalla";
-    tag = finalAttrs.version;
-    hash = "sha256-wWiiadJqoZylV2YK+mu+cQBfd597id39RQgwaQDtvW4=";
-    fetchSubmodules = true;
-  };
-
-  postPatch = ''
-    substituteInPlace src/bindings/python/CMakeLists.txt \
-      --replace-fail "\''${Python_SITEARCH}" "${placeholder "out"}/${python3.sitePackages}"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    spatialite-tools
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-    (lib.cmakeBool "ENABLE_TESTS" false)
-    (lib.cmakeBool "ENABLE_SINGLE_FILES_WERROR" false)
-    (lib.cmakeBool "PREFER_EXTERNAL_DEPS" true)
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # On darwin Valhalla only looks at the Homebrew paths
-    (lib.cmakeFeature "SQLITE3_INCLUDE_DIR" "${lib.getDev sqlite}/include")
-    (lib.cmakeFeature "SQLITE3_LIBRARY" "${lib.getLib sqlite}/lib/libsqlite3.dylib")
-  ];
-
-  buildInputs = [
-    boost
-    cxxopts
-    expat
-    libgeotiff
-    libtiff
-    lz4
-    openssl
-    python3
-    rapidjson
-    zeromq
-  ];
-
-  propagatedBuildInputs = [
-    curl
-    geos
-    libspatialite
-    luajit
-    prime-server
-    protobuf
-    sqlite
-    zlib
-  ];
-
-  passthru = {
-    tests = {
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    changelog = "https://github.com/valhalla/valhalla/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    description = "Open Source Routing Engine for OpenStreetMap";
-    homepage = "https://valhalla.readthedocs.io/";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.Thra11 ];
-    pkgConfigModules = [ "libvalhalla" ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e373ac75d85f..8d75916f4d87 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6738,8 +6738,6 @@ with pkgs;
 
   valeStyles = recurseIntoAttrs (callPackages ../by-name/va/vale/styles.nix { });
 
-  valhalla = callPackage ../development/libraries/valhalla { };
-
   vencord-web-extension = callPackage ../by-name/ve/vencord/package.nix { buildWebExtension = true; };
 
   vid-stab = callPackage ../development/libraries/vid-stab {
