From: "pi" <pi@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: 2.1.3 -> 2.1.7
Date: Wed, 21 Oct 2026 13:04:54 +0000
Message-ID: <576825.patch.7fddd8894543@nixpkgs.nixlore.dev>
In-Reply-To: <576825@nixpkgs.nixlore.dev>
References: <576825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576825/commits/7fddd889454325ab4fdc66a7ba03d8af54017465
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthing/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index 858cfec49d3d..3ddea25463ee 100644
--- a/pkgs/by-name/sy/syncthing/package.nix
+++ b/pkgs/by-name/sy/syncthing/package.nix
@@ -22,16 +22,16 @@ assert builtins.elem target [
 
 buildGoModule (finalAttrs: {
   pname = "syncthing";
-  version = "2.1.3";
+  version = "2.1.7";
 
   src = fetchFromGitHub {
     owner = "syncthing";
     repo = "syncthing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uTjmOAjis2eBm2SnZbyvDDiQXKN8De+DhjNHbFLLbn0=";
+    hash = "sha256-XJqXWzZ0gePbrXeMpCgwXhYN1Lqco16wmEESJDAhFiA=";
   };
 
-  vendorHash = "sha256-ueUf9YEa5z7mG6MofIJ3Xco+PxVPi/85Rdi+1aean6c=";
+  vendorHash = "sha256-gLbRwLPldH4GRuDu8nmZagBfFzg3FZ7Rpa2nDBRWcZo=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     # Recent versions of macOS seem to require binaries to be signed when
@@ -43,6 +43,8 @@ buildGoModule (finalAttrs: {
   ];
 
   doCheck = false;
+  strictDeps = true;
+  __structuredAttrs = true;
 
   env = {
     BUILD_USER = "nix";
@@ -125,6 +127,7 @@ buildGoModule (finalAttrs: {
       noahbiewesch
       peterhoeg
       zainkergaye
+      nivalux
     ];
     mainProgram = target;
     platforms = lib.platforms.unix;
