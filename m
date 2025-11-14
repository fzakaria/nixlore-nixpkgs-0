From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_openorienteering-mapper:_0.9.5_=E2=86=92_0.9.6?=
Date: Fri, 14 Nov 2025 21:11:21 +0000
Message-ID: <461708.patch.90bb684e4dda@nixpkgs.nixlore.dev>
In-Reply-To: <461708@nixpkgs.nixlore.dev>
References: <461708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461708/commits/90bb684e4ddacc283d5a9c4b76a6d2d122e793aa
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/openorienteering-mapper/package.nix    | 51 +++++++------------
 1 file changed, 19 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/op/openorienteering-mapper/package.nix b/pkgs/by-name/op/openorienteering-mapper/package.nix
index 21a0d40c1832..9efc9ee40e1b 100644
--- a/pkgs/by-name/op/openorienteering-mapper/package.nix
+++ b/pkgs/by-name/op/openorienteering-mapper/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   clipper,
   cmake,
   cups,
@@ -11,43 +10,25 @@
   ninja,
   proj,
   qt5,
+  xcbuild,
   zlib,
 }:
 
 stdenv.mkDerivation rec {
   pname = "OpenOrienteering-Mapper";
-  version = "0.9.5";
+  version = "0.9.6";
 
   src = fetchFromGitHub {
     owner = "OpenOrienteering";
     repo = "mapper";
-    rev = "v${version}";
-    hash = "sha256-BQbryRV5diBkOtva9sYuLD8yo3IwFqrkz3qC+C6eEfE=";
+    tag = "v${version}";
+    hash = "sha256-JfjQe7t3F/9/ik7b+6UUbsYIcpkSDxHBgnbQEYyDTMI=";
   };
 
-  patches = [
-    # https://github.com/OpenOrienteering/mapper/pull/1907
-    (fetchpatch {
-      url = "https://github.com/OpenOrienteering/mapper/commit/bc52aa567e90a58d6963b44d5ae1909f3f841508.patch";
-      hash = "sha256-pQzw2EfVay+0GOtIbh1KJOkILcj5LRMzmMYy9q+abK4=";
-    })
-    # https://github.com/OpenOrienteering/mapper/pull/2337
-    (fetchpatch {
-      url = "https://github.com/OpenOrienteering/mapper/commit/d1f214ee2abf140ae3615a2995f08c19ad81418a.patch";
-      hash = "sha256-eJZpHdFPW7A69aazI+WRSK9N87d4A6x973hMYTHdw5I=";
-    })
-    # https://github.com/OpenOrienteering/mapper/pull/2227
-    (fetchpatch {
-      url = "https://github.com/OpenOrienteering/mapper/commit/fa694d74f2840d7f18976d7f35debcb99bd173eb.patch";
-      hash = "sha256-GVlNeIFiCG7anPsJR2nDCbgXEeUEAUvTcSaJ53Q/eV4=";
-    })
-  ];
-
   postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "find_package(ClangTidy" "#find_package(ClangTidy"
     substituteInPlace packaging/custom_install.cmake.in \
-      --replace "fixup_bundle_portable(" "#fixup_bundle_portable("
+      --replace-fail "fixup_bundle_portable(" "#fixup_bundle_portable("
+    substituteInPlace src/CMakeLists.txt --replace-fail plutil echo
   '';
 
   nativeBuildInputs = [
@@ -56,6 +37,9 @@ stdenv.mkDerivation rec {
     ninja
     qt5.qttools
     qt5.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    xcbuild # for plutil
   ];
 
   buildInputs = [
@@ -88,13 +72,16 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "Mapper_PACKAGE_GDAL" false)
   ];
 
-  postInstall =
-    with stdenv;
-    lib.optionalString isDarwin ''
-      mkdir -p $out/{Applications,bin}
-      mv $out/Mapper.app $out/Applications
-      ln -s $out/Applications/Mapper.app/Contents/MacOS/Mapper $out/bin/Mapper
-    '';
+  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    chmod +w src/Mapper.app/Contents/Info.plist
+    plutil -replace NSHighResolutionCapable -bool true src/Mapper.app/Contents/Info.plist
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    mv $out/Mapper.app $out/Applications
+    ln -s $out/Applications/Mapper.app/Contents/MacOS/Mapper $out/bin/Mapper
+  '';
 
   meta = {
     homepage = "https://www.openorienteering.org/apps/mapper/";
