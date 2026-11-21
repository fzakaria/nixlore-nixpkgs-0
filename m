From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] haskell.packages.ghc914.xmobar: disable with_datezone flag
Date: Sat, 21 Nov 2026 12:31:46 +0000
Message-ID: <591265.patch.16bea12ed784@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/16bea12ed784771a6567dfc43d50c4d246fb7221
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

timezone-series no longer builds with time 1.15, which hides
Data.Time.Format.Internal.
---
 .../haskell-modules/configuration-ghc-9.14.x.nix      | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
index 8dacf9628b32..d670f2d6dfb9 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.14.x.nix
@@ -239,6 +239,17 @@ with haskellLib;
   # 2026-11-15: containers <0.8
   pango = doJailbreak super.pango;
 
+  # timezone-series defines FormatTime and ParseTime instances, which is no
+  # longer possible since time 1.15 hides Data.Time.Format.Internal.
+  # https://github.com/haskell/time/issues/297
+  # https://github.com/ygale/timezone-series/issues/41
+  xmobar = disableCabalFlag "with_datezone" (
+    super.xmobar.override {
+      timezone-olson = null;
+      timezone-series = null;
+    }
+  );
+
   #
   # Test suite issues
   #
