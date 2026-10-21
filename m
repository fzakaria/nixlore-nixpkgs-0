From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eureka-editor: support darwin
Date: Wed, 21 Oct 2026 00:12:02 +0000
Message-ID: <576606.patch.316093952ae8@nixpkgs.nixlore.dev>
In-Reply-To: <576606@nixpkgs.nixlore.dev>
References: <576606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576606/commits/316093952ae82f5c4c87da2957b897bfe09e30e7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/eu/eureka-editor/package.nix | 38 +++++++++++++++++------
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/eu/eureka-editor/package.nix b/pkgs/by-name/eu/eureka-editor/package.nix
index 28bc757fc855..ad7bb0b50c40 100644
--- a/pkgs/by-name/eu/eureka-editor/package.nix
+++ b/pkgs/by-name/eu/eureka-editor/package.nix
@@ -11,6 +11,7 @@
   libpng,
   libx11,
   libxpm,
+  makeWrapper,
   nix-update-script,
   versionCheckHook,
   wrapGAppsHook3,
@@ -32,22 +33,32 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MwFa/AKFj+jV3W9YUuao4gqQbBuuyeS9dkS1IoPb0+4=";
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail "fltk_jpeg fltk_png fltk_z" "jpeg png z"
+  '';
+
   nativeBuildInputs = [
     cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     wrapGAppsHook3
     xdg-utils
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
   buildInputs = [
     cairo
     fltk_1_4
-    libGL
-    libGLU
     libjpeg
     libpng
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libGLU
     libx11
     libxpm
-    zlib
   ];
 
   cmakeFlags = [
@@ -59,18 +70,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-I${lib.getDev cairo}/include/cairo";
 
-  preInstall = ''
+  preInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     export XDG_DATA_HOME=$out/share HOME=$TMPDIR
   '';
 
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r "Eureka Doom Editor.app" $out/Applications/
+    makeWrapper "$out/Applications/Eureka Doom Editor.app/Contents/MacOS/Eureka Doom Editor" $out/bin/eureka
+
+    runHook postInstall
+  '';
+
   postInstall = ''
     install -Dm644 ../misc/eureka.6 -t $out/share/man/man6
   '';
 
-  doInstallCheck = true;
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     gappsWrapperArgs+=(--add-flags "--install $out/share/eureka")
   '';
 
@@ -87,8 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ioan-chera/eureka-editor/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ keenanweaver ];
-    platforms = lib.platforms.all;
-    badPlatforms = lib.platforms.darwin;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "eureka";
   };
 })
