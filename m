From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] haskell.packages.ghc914.xmobar: jailbreak for base bound
Date: Sat, 21 Nov 2026 12:31:47 +0000
Message-ID: <591265.patch.57f238754575@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/57f23875457560bab04115c2d14ff94393204b0e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-ghc-9.14.x.nix                | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index d670f2d6dfb9..e7ae06646cd5 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -243,12 +243,17 @@ with haskellLib;
   # longer possible since time 1.15 hides Data.Time.Format.Internal.
   # https://github.com/haskell/time/issues/297
   # https://github.com/ygale/timezone-series/issues/41
-  xmobar = disableCabalFlag "with_datezone" (
-    super.xmobar.override {
-      timezone-olson = null;
-      timezone-series = null;
-    }
-  );
+  xmobar = lib.pipe super.xmobar [
+    (
+      pkg:
+      pkg.override {
+        timezone-olson = null;
+        timezone-series = null;
+      }
+    )
+    (disableCabalFlag "with_datezone")
+    doJailbreak # 2026-11-15: base <4.22
+  ];
 
   #
   # Test suite issues
