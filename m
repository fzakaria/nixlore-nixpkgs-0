From: "Salva HG" <salva.hg@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] cosmic-settings-daemon: 1.2.0 -> 1.4.0
Date: Thu, 23 Jul 2026 02:47:30 +0000
Message-ID: <544750.patch.17feb39f2735@nixpkgs.nixlore.dev>
In-Reply-To: <544750@nixpkgs.nixlore.dev>
References: <544750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544750/commits/17feb39f273536143656ddbace83c72749aa8c4e
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-settings-daemon/package.nix     | 22 ++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index a3bb39a29310..a73cc91a66b7 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   stdenv,
   rustPlatform,
+  makeBinaryWrapper,
   pop-gtk-theme,
   adw-gtk3,
   pkg-config,
@@ -10,6 +11,8 @@
   pipewire,
   libinput,
   udev,
+  libxkbcommon,
+  wayland,
   openssl,
   nixosTests,
   nix-update-script,
@@ -17,14 +20,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-settings-daemon";
-  version = "1.2.0";
+  version = "1.4.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-settings-daemon";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-cCxcIRrLvCxWDujXuREukkxZ0qPl3SH4n1VWAR1c/QY=";
+    hash = "sha256-j+AT56HYnenu5WQrBi9gqyog7oxDDf8vbUsKeGCiARM=";
   };
 
   postPatch = ''
@@ -34,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '/usr/share/themes/adw-gtk3' '${adw-gtk3}/share/themes/adw-gtk3'
   '';
 
-  cargoHash = "sha256-rpyMdwmcddsrXuIOI5T6Kh9+cB28DdUxotiqpeGqvCc=";
+  cargoHash = "sha256-Le0FRKuSJWx6zRwU2b1+hyJzZJ+bsT039vn/Nhkf+k0=";
 
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -42,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
+    makeBinaryWrapper
   ];
 
   buildInputs = [
@@ -50,6 +54,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     udev
     pipewire
+    libxkbcommon
+    wayland
   ];
 
   makeFlags = [
@@ -59,6 +65,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   dontCargoInstall = true;
 
+  postFixup = ''
+    wrapProgram $out/bin/cosmic-settings-daemon \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          wayland
+          libxkbcommon
+        ]
+      }
+  '';
+
   passthru = {
     tests = {
       inherit (nixosTests)
