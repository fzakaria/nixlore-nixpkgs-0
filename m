From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zed-editor: 1.30.2 -> 1.31.0
Date: Wed, 02 Dec 2026 16:25:13 +0000
Message-ID: <596697.patch.715bdbc4516b@nixpkgs.nixlore.dev>
In-Reply-To: <596697@nixpkgs.nixlore.dev>
References: <596697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596697/commits/715bdbc4516bc929b41369609a623495609b5a78
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-editor/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 73760cad450f..8a75d1516f6c 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPlatform,
+  rustPackages_1_100,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -42,6 +42,8 @@
 }:
 
 let
+  # Zed uses str::trim_prefix and std::mem::DropGuard, stabilized in Rust 1.100.
+  inherit (rustPackages_1_100) rustPlatform;
   channel = "stable";
   executableName = "zeditor";
   # Based on vscode.fhs
@@ -101,7 +103,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zed-editor";
-  version = "1.30.2";
+  version = "1.31.0";
 
   outputs = [
     "out"
@@ -114,7 +116,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "zed-industries";
     repo = "zed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-exlXazwzBTm367MS1qMWCKazE6yZKGdt2LWhDvWeVaU=";
+    hash = "sha256-N5fSdfhz9Hc1gzy/klAR6Q62X5t9kTg/8HLat7+waok=";
   };
 
   postPatch = ''
@@ -137,7 +139,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail 'builder.include(&glib_path_config);' 'builder.include("${lib.getLib glib}/lib/glib-2.0/include");'
   '';
 
-  cargoHash = "sha256-ndc/gFMFHYHqZ2N+L/thrhnFRBb+o1Ik322oXAGehPg=";
+  cargoHash = "sha256-NYIc4ZTSOxMTb8/owOkQHLTU7PAtD8FQi8tLcKDxK2Q=";
 
   __structuredAttrs = true;
 
