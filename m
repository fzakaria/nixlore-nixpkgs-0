From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rapidraw: 1.7.1 -> 1.7.2
Date: Sat, 05 Dec 2026 15:13:40 +0000
Message-ID: <597968.patch.f13ad3f1cc54@nixpkgs.nixlore.dev>
In-Reply-To: <597968@nixpkgs.nixlore.dev>
References: <597968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597968/commits/f13ad3f1cc54eb7573385b6ad32dceac4e9a864f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CyberTimon/RapidRAW/releases/tag/v1.7.2
(cherry picked from commit 611f8e8a51fcf974fb6645eb78bed92a206f02b2)
---
 pkgs/by-name/ra/rapidraw/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 5ec14e8e98b6..a394fd2e8c1e 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -36,6 +36,7 @@
   gvfs,
   libheif,
   libgphoto2,
+  ffmpeg_9,
   glib-networking,
   nodejs_24,
   npmHooks,
@@ -46,16 +47,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.7.1";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+C6L/1Yo7hqDw5dLso96UvjFUkt27R0+B6DwN/otnsk=";
+    hash = "sha256-mKxYpq8Z+DFyLt8TQtyRhJScDZgRxoUZBSELYaoXHSg=";
   };
 
-  cargoHash = "sha256-EuR0faese+x90Pc4Fu4rsXc+zLeUdqZGnJuj8sRA2co=";
+  cargoHash = "sha256-JRq7IdNsrL+vpVP23Q/ONDFgBVm4T+79+DbW/OaVYB8=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
@@ -124,7 +125,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Patch out required runtime dependencies to avoid downloading them during the build
     # onnxruntime is correctly linked during postInstall
     substituteInPlace src-tauri/build.rs \
-      --replace-fail 'runtime_libraries(&target_os, &target_arch)' 'Vec::<(&str, &str, &str)>::new()'
+      --replace-fail 'runtime_libraries(&target_os, &target_arch)' 'Vec::<(&str, &str, &str)>::new()' \
+      --replace-fail 'ensure_ffmpeg(&target_os, &target_arch, &dest_dir);' ' '
   '';
 
   tauriBuildFlags = [
@@ -160,11 +162,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     lib.optionalString stdenv.hostPlatform.isLinux ''
       wrapGApp $out/bin/rapidraw \
         --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
-        --set ORT_STRATEGY "system"
+        --set ORT_STRATEGY "system" \
+        --set RAPIDRAW_FFMPEG_DIR "${lib.getLib ffmpeg_9}/lib"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       wrapGApp "$out/Applications/RapidRAW.app/Contents/MacOS/rapidraw" \
-        --set ORT_STRATEGY "system"
+        --set ORT_STRATEGY "system" \
+        --set RAPIDRAW_FFMPEG_DIR "${lib.getLib ffmpeg_9}/lib"
     '';
 
   passthru.updateScript = nix-update-script { };
