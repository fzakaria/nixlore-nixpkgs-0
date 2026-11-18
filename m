From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uw-ttyp0: fix license
Date: Wed, 18 Nov 2026 22:45:00 +0000
Message-ID: <590135.patch.51a8f7332f32@nixpkgs.nixlore.dev>
In-Reply-To: <590135@nixpkgs.nixlore.dev>
References: <590135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590135/commits/51a8f7332f32af8ed84b33665ce2d4c81498b765
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uw-ttyp0/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uw/uw-ttyp0/package.nix b/pkgs/by-name/uw/uw-ttyp0/package.nix
index eeefc2bac934..0d4ab8295481 100644
--- a/pkgs/by-name/uw/uw-ttyp0/package.nix
+++ b/pkgs/by-name/uw/uw-ttyp0/package.nix
@@ -71,10 +71,14 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Monospace bitmap screen fonts for X11";
     homepage = "https://people.mpi-inf.mpg.de/~uwe/misc/uw-ttyp0/";
-    license = with lib.licenses; [
-      free
-      mit
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        # fonts and associated files
+        ttyp0
+        # utilities and manpages
+        mit
+      ];
     maintainers = with lib.maintainers; [ rnhmjoj ];
   };
 
