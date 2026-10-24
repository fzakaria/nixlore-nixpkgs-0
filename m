From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] wuffs: 0.4.0-alpha.9 -> 0.3.6
Date: Sat, 24 Oct 2026 17:48:07 +0000
Message-ID: <578408.patch.bc98ebcdc234@nixpkgs.nixlore.dev>
In-Reply-To: <578408@nixpkgs.nixlore.dev>
References: <578408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578408/commits/bc98ebcdc23402f98d12a74d11ad09435b66540c
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wu/wuffs/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
index cc3002541f3e..1239b3425ca5 100644
--- a/pkgs/by-name/wu/wuffs/package.nix
+++ b/pkgs/by-name/wu/wuffs/package.nix
@@ -18,7 +18,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "wuffs";
-  version = "0.4.0-alpha.9";
+  version = "0.3.6";
 
   outputs = [
     "out"
@@ -30,10 +30,10 @@ buildGoModule (finalAttrs: {
     owner = "google";
     repo = "wuffs";
     tag = "v" + finalAttrs.version;
-    hash = "sha256-XbupK4QYnPudUlO5tRWrQRncGHITzJL//Yk/E7WNxYk=";
+    hash = "sha256-TxvmC5eEuJhAdHh2cSVI9GJHOvFLWIOpAIJA9m4xWYQ=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-CRzsGHE3K/WWPX0A3B1CvvEdADlxdIhaT5fOtaA3LPo=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
@@ -63,7 +63,7 @@ buildGoModule (finalAttrs: {
 
       install -Dm444 -t "$lib/lib" gen/lib/c/${compiler}-dynamic/libwuffs.*
 
-      install -Dm444 release/c/wuffs-unsupported-snapshot.c "$dev/include/wuffs/wuffs-v0.4.c"
+      install -Dm444 release/c/wuffs-v0.3.c "$dev/include/wuffs/wuffs-v0.3.c"
 
       install -Dm444 ${pkgconfig} "$dev/lib/pkgconfig/wuffs.pc"
     '';
@@ -79,7 +79,6 @@ buildGoModule (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = [
-    ];
+    maintainers = with lib.maintainers; [ schembriaiden ];
   };
 })
