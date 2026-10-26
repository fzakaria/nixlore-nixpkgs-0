From: "Youser Nayme" <7685106-NeuralModder@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] airshipper: update dependencies
Date: Mon, 26 Oct 2026 17:41:53 +0000
Message-ID: <579312.patch.bee15ba53154@nixpkgs.nixlore.dev>
In-Reply-To: <579312@nixpkgs.nixlore.dev>
References: <579312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579312/commits/bee15ba53154c445d2e443a22875f1c1f3a3d2fa
X-GitHub-Login: NeuralModder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some old dependencies no longer needed, some added. Setting the
LD_LIBRARY_PATH was redundant with the binary patching solution, though
without it we must patchelf the airshipper binary as well.

(cherry picked from commit bdb96af53835bb43083cafe880b68c20de81863a)
---
 pkgs/by-name/ai/airshipper/package.nix | 51 ++++++++++----------------
 1 file changed, 20 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index ca457f4b2809..fa4de92417b8 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -16,10 +16,7 @@
   alsa-lib,
   stdenv,
   libxcb,
-  bzip2,
   cmake,
-  fontconfig,
-  freetype,
   pkg-config,
   makeWrapper,
   writeShellScript,
@@ -42,6 +39,8 @@ let
         libxi
         vulkan-loader
         libGL
+        wayland
+        wayland-protocols
       ];
     in
     writeShellScript "voxygen-patch" ''
@@ -63,7 +62,7 @@ let
       veloren-server-cli
   '';
 in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage rec {
   pname = "airshipper";
   inherit version;
 
@@ -77,7 +76,6 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-ry0hFvMDnotDQu6mqgyt+6hKOvGRJLmZKs3SxEVtDRg=";
 
   buildInputs = [
-    fontconfig
     openssl
     wayland
     wayland-protocols
@@ -86,9 +84,10 @@ rustPlatform.buildRustPackage {
     libxrandr
     libxi
     libxcursor
+    vulkan-loader
+    libGL
   ];
   nativeBuildInputs = [
-    cmake
     pkg-config
     makeWrapper
   ];
@@ -100,31 +99,21 @@ rustPlatform.buildRustPackage {
     install -Dm444    "client/assets/net.veloren.airshipper.png"  "$out/share/icons/net.veloren.airshipper.png"
   '';
 
-  postFixup =
-    let
-      libPath = lib.makeLibraryPath [
-        libGL
-        vulkan-loader
-        wayland
-        wayland-protocols
-        bzip2
-        fontconfig
-        freetype
-        libxkbcommon
-        libx11
-        libxrandr
-        libxi
-        libxcursor
-      ];
-    in
-    ''
-      # We set LD_LIBRARY_PATH instead of using patchelf in order to propagate the libs
-      # to both Airshipper itself as well as the binaries downloaded by Airshipper.
-      wrapProgram "$out/bin/airshipper" \
-        --set VELOREN_VOXYGEN_PATCHER "${patchVoxygen}" \
-        --set VELOREN_SERVER_CLI_PATCHER "${patchServer}" \
-        --prefix LD_LIBRARY_PATH : "${libPath}"
-    '';
+  postFixup = ''
+    ${patchelf}/bin/patchelf \
+      --set-rpath ${
+        lib.makeLibraryPath (
+          buildInputs
+          ++ [
+            (lib.getLib stdenv.cc.cc)
+            stdenv.cc.libc
+          ]
+        )
+      } "$out/bin/airshipper"
+    wrapProgram "$out/bin/airshipper" \
+      --set VELOREN_VOXYGEN_PATCHER "${patchVoxygen}" \
+      --set VELOREN_SERVER_CLI_PATCHER "${patchServer}"
+  '';
 
   doCheck = false;
   cargoBuildFlags = [
