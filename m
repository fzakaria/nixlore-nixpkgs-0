From: "Kieran Klukas" <me@dunkirk.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidraw: 1.2.12 to 1.3.2
Date: Tue, 29 Jul 2025 23:51:32 +0000
Message-ID: <429489.patch.ab65ee3bfe88@nixpkgs.nixlore.dev>
In-Reply-To: <429489@nixpkgs.nixlore.dev>
References: <429489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429489/commits/ab65ee3bfe88d16b8b0c72b4d844351dd5a9dc07
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/CyberTimon/RapidRAW/releases/tag/v1.3.1
---
 pkgs/by-name/ra/rapidraw/package.nix | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 79d0837f218b..bafcc3aea287 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -34,16 +34,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rapidraw";
-  version = "1.2.12";
+  version = "1.3.2";
 
   src = fetchFromGitHub {
     owner = "CyberTimon";
     repo = "RapidRAW";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KF7HXkR6Iuwxh/S3M3BojzAau/tVE+3Lycp4SYI1GG4=";
+    hash = "sha256-j9Mpg3o90/PdKlSpJEePcnXZoO2BfnGtJEielM/5/uQ=";
   };
 
-  cargoHash = "sha256-3YeAK7FaBs70DqAoQQlCoqakgPUehE83+bedCwFGFVk=";
+  cargoHash = "sha256-emwlK16NgeTYyQevWD4baHUxMP5xWJsKpQp/q5krAhQ=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
@@ -109,13 +109,25 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # needs to be declared twice annoyingly
   ORT_STRATEGY = "system";
 
+  postInstall = ''
+    # Patch the .desktop file to set the Categories field
+    sed -i '/^Categories=/c\Categories=Graphics;Photography' "$out/share/applications/RapidRAW.desktop"
+
+    # Ensure the resources directory exists before linking
+    mkdir -p $out/lib/RapidRAW/resources
+
+    # link the .so file
+    ln -sf ${onnxruntime}/lib/libonnxruntime.so $out/lib/RapidRAW/resources/libonnxruntime.so
+
+    # remove the .dylib file
+    rm -rf $out/lib/RapidRAW/resources/libonnxruntime.dylib
+  '';
+
   postFixup = ''
     wrapGApp $out/bin/rapidraw \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
       --set ORT_STRATEGY "system" \
       --set ORT_DYLIB_PATH "${onnxruntime}/lib/libonnxruntime.so"
-
-    rm -rf $out/lib/RapidRAW/resources
   '';
 
   meta = {
