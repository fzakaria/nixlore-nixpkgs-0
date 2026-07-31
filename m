From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] valhalla: 3.6.3 -> 3.8.3
Date: Fri, 31 Jul 2026 11:22:26 +0000
Message-ID: <547718.patch.a2423f21102a@nixpkgs.nixlore.dev>
In-Reply-To: <547718@nixpkgs.nixlore.dev>
References: <547718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547718/commits/a2423f21102a9073d56bff697e1b467843c3cafc
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/valhalla/valhalla/blob/3.8.3/CHANGELOG.md

- gdal was replaced by libgeotiff/libtiff upstream
- python bindings moved from pybind11 to nanobind
- spatialite-tools added for configure
- new dependencies for data tools: openssl and expat
- remove protobuf 21 + boost-python pins, aren't needed anymore
---
 .../libraries/valhalla/default.nix            | 26 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               | 12 +--------
 2 files changed, 20 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
index d04e95489d14..c413808d84d5 100644
--- a/pkgs/development/libraries/valhalla/default.nix
+++ b/pkgs/development/libraries/valhalla/default.nix
@@ -7,30 +7,35 @@
   boost,
   curl,
   cxxopts,
-  gdal,
+  expat,
   geos,
+  libgeotiff,
   libspatialite,
+  libtiff,
   luajit,
   lz4,
+  openssl,
   prime-server,
   protobuf,
   python3,
   rapidjson,
+  spatialite-tools,
   sqlite,
   zeromq,
   zlib,
   testers,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valhalla";
-  version = "3.6.3";
+  version = "3.8.3";
 
   src = fetchFromGitHub {
     owner = "valhalla";
     repo = "valhalla";
     tag = finalAttrs.version;
-    hash = "sha256-Q+h1k26UPiZEVhtonjipUS6gGIUZHM16pYgCxq/Zav0=";
+    hash = "sha256-wWiiadJqoZylV2YK+mu+cQBfd597id39RQgwaQDtvW4=";
     fetchSubmodules = true;
   };
 
@@ -42,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
+    spatialite-tools
   ];
 
   cmakeFlags = [
@@ -59,15 +65,18 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     cxxopts
+    expat
+    libgeotiff
+    libtiff
     lz4
-    (python3.withPackages (ps: [ ps.pybind11 ]))
+    openssl
+    python3
     rapidjson
     zeromq
   ];
 
   propagatedBuildInputs = [
     curl
-    gdal
     geos
     libspatialite
     luajit
@@ -77,8 +86,11 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  passthru.tests = {
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  passthru = {
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17754b9aa31d..e373ac75d85f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6738,17 +6738,7 @@ with pkgs;
 
   valeStyles = recurseIntoAttrs (callPackages ../by-name/va/vale/styles.nix { });
 
-  valhalla = callPackage ../development/libraries/valhalla {
-    boost = boost.override {
-      enablePython = true;
-      python = python3;
-    };
-    protobuf = protobuf_21.override {
-      abseil-cpp = abseil-cpp_202103.override {
-        cxxStandard = "17";
-      };
-    };
-  };
+  valhalla = callPackage ../development/libraries/valhalla { };
 
   vencord-web-extension = callPackage ../by-name/ve/vencord/package.nix { buildWebExtension = true; };
 
