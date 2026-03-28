From: "MCB-SMART-BOY" <2720838051@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] gridix: update to 3.8.0
Date: Sat, 28 Mar 2026 00:28:45 +0000
Message-ID: <504260.patch.f6195d355ea2@nixpkgs.nixlore.dev>
In-Reply-To: <504260@nixpkgs.nixlore.dev>
References: <504260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504260/commits/f6195d355ea2d8b898d0a1beb464d10bc52339a7
X-GitHub-Login: MCB-SMART-BOY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridix/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridix/package.nix b/pkgs/by-name/gr/gridix/package.nix
index 35356da28ebe..5085460cb457 100644
--- a/pkgs/by-name/gr/gridix/package.nix
+++ b/pkgs/by-name/gr/gridix/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridix";
-  version = "3.7.1";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "MCB-SMART-BOY";
     repo = "Gridix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I0I6OgSS9iviM77ddHRdVAwRk6Mhl4qZyeAj/gnCvT4=";
+    hash = "sha256-Y+2dwAm9LHTvCsHeZNY78vnOSC+m5b1xVnG+sj0V04c=";
   };
 
-  cargoHash = "sha256-XgF0gRJWvFg4obaBNBXc117q7pf5hWDZ3T6T46gRB+Y=";
+  cargoHash = "sha256-u+AAurOE6Ie9A81sdz9CI4Huw98sNUk2DsmIRmIz0DE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -33,6 +33,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xdotool
   ];
 
+  preCheck = ''
+    export RUST_TEST_THREADS=1
+  '';
+
   meta = {
     description = "Fast, secure database management tool with Helix/Vim keybindings";
     longDescription = ''
