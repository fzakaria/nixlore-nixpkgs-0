From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] eureka-editor: 1.27b -> 2.1.0
Date: Wed, 21 Oct 2026 00:12:00 +0000
Message-ID: <576606.patch.b2a7032f2d4f@nixpkgs.nixlore.dev>
In-Reply-To: <576606@nixpkgs.nixlore.dev>
References: <576606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576606/commits/b2a7032f2d4f3480f69e1d72463505da046ad91c
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eureka-editor/package.nix | 71 +++++++++++++++--------
 1 file changed, 47 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/eu/eureka-editor/package.nix b/pkgs/by-name/eu/eureka-editor/package.nix
index 91457a4052c0..f987d8b5c336 100644
--- a/pkgs/by-name/eu/eureka-editor/package.nix
+++ b/pkgs/by-name/eu/eureka-editor/package.nix
@@ -1,45 +1,68 @@
 {
   lib,
   stdenv,
-  fetchzip,
-  fltk,
-  zlib,
-  xdg-utils,
-  libxinerama,
-  libjpeg,
+  fetchFromGitHub,
+  cairo,
+  cmake,
+  fltk_1_4,
+  libGL,
   libGLU,
+  libjpeg,
+  libpng,
+  libx11,
+  libxpm,
+  wrapGAppsHook3,
+  xdg-utils,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eureka-editor";
-  version = "1.27b";
+  version = "2.1.0";
 
-  src = fetchzip {
-    url = "mirror://sourceforge/eureka-editor/Eureka/${lib.versions.majorMinor finalAttrs.version}/eureka-${finalAttrs.version}-source.tar.gz";
-    sha256 = "075w7xxsgbgh6dhndc1pfxb2h1s5fhsw28yl1c025gmx9bb4v3bf";
+  src = fetchFromGitHub {
+    owner = "ioan-chera";
+    repo = "eureka-editor";
+    tag = "eureka-${finalAttrs.version}";
+    hash = "sha256-MwFa/AKFj+jV3W9YUuao4gqQbBuuyeS9dkS1IoPb0+4=";
   };
 
-  buildInputs = [
-    fltk
-    zlib
+  nativeBuildInputs = [
+    cmake
+    wrapGAppsHook3
     xdg-utils
-    libjpeg
-    libxinerama
+  ];
+
+  buildInputs = [
+    cairo
+    fltk_1_4
+    libGL
     libGLU
+    libjpeg
+    libpng
+    libx11
+    libxpm
+    zlib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "BIN_DIR" "bin")
+    (lib.cmakeBool "ENABLE_UNIT_TESTS" false)
+    (lib.cmakeBool "USE_SYSTEM_FLTK" true)
   ];
 
-  enableParallelBuilding = true;
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev cairo}/include/cairo";
 
-  postPatch = ''
-    substituteInPlace src/main.cc --replace /usr/local $out
-    substituteInPlace Makefile    --replace /usr/local $out
+  preInstall = ''
+    export XDG_DATA_HOME=$out/share HOME=$TMPDIR
   '';
 
-  preInstall = ''
-    mkdir -p $out/bin $out/share/applications $out/share/icons $out/man/man6
-    cp misc/eureka.desktop $out/share/applications
-    cp misc/eureka.ico $out/share/icons
-    cp misc/eureka.6 $out/man/man6
+  postInstall = ''
+    install -Dm644 ../misc/eureka.6 -t $out/share/man/man6
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(--add-flags "--install $out/share/eureka")
   '';
 
   meta = {
