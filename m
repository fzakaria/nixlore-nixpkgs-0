From: "Renna Z." <is@renna.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscreen: 1.3.0 -> 1.4.0
Date: Fri, 15 May 2026 04:43:27 +0000
Message-ID: <520316.patch.e3f84c878698@nixpkgs.nixlore.dev>
In-Reply-To: <520316@nixpkgs.nixlore.dev>
References: <520316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520316/commits/e3f84c87869855bf2776309a7bd73558eb7cafc0
X-GitHub-Login: Renna42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscreen/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 148efac3e616..87e810e0a033 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -6,33 +6,38 @@
   copyDesktopItems,
   makeWrapper,
   makeDesktopItem,
-  electron_39,
+  xcbuild,
+  electron_41,
   nodejs_22,
   nix-update-script,
-
-  nodejs ? nodejs_22,
-  electron ? electron_39,
 }:
+let
+  electron = electron_41;
+  nodejs = nodejs_22;
+in
 buildNpmPackage (finalAttrs: {
   inherit nodejs;
 
   pname = "openscreen";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "siddharthvaddem";
     repo = "openscreen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0L+SGbhKNvSH5IpjHjS5G1uhnoWV5oIaSs2mRSAl/mM=";
+    hash = "sha256-ZBWDQVYDXJ/IQGhlmscmCOMjpl03kVIdMoJXOW8OjUI=";
   };
 
-  npmDepsHash = "sha256-pKfOxRzVfMNVHxA9oM9naWz024api8jxiTJwy0+6W9A=";
+  npmDepsHash = "sha256-SMAYgOwlZg9+/KZBUhVviOxEdMeL3Z2YdC8Hx8Q/ioY=";
 
   npmRebuildFlags = [ "--ignore-scripts" ]; # Prevent running `node-gyp build`
 
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    xcbuild
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
@@ -60,7 +65,8 @@ buildNpmPackage (finalAttrs: {
       npm exec electron-builder -- \
         --dir \
         -c.electronDist=${electron.dist} \
-        -c.electronVersion=${electron.version}
+        -c.electronVersion=${electron.version} \
+        -c.npmRebuild=false
     ''}
 
     runHook postBuild
