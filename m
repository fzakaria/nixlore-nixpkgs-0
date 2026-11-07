From: "pi" <pi@localhost>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] syncthing: 2.1.3 -> 2.1.7
Date: Sat, 07 Nov 2026 17:48:08 +0000
Message-ID: <584605.patch.d163fcf55ebc@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/d163fcf55ebc23407fbaebfd8fe5c8a507a78140
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7fddd889454325ab4fdc66a7ba03d8af54017465)
---
 pkgs/by-name/sy/syncthing/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncthing/package.nix b/pkgs/by-name/sy/syncthing/package.nix
index 258ca0bdef1d..74edf13dfbb7 100644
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
@@ -120,6 +122,7 @@ buildGoModule (finalAttrs: {
       joko
       peterhoeg
       zainkergaye
+      nivalux
     ];
     mainProgram = target;
     platforms = lib.platforms.unix;
