From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] haskellPackages.splot: vendor patch from opened pr
Date: Fri, 02 Jan 2026 22:16:02 +0000
Message-ID: <476389.patch.cdd7f743fc19@nixpkgs.nixlore.dev>
In-Reply-To: <476389@nixpkgs.nixlore.dev>
References: <476389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476389/commits/cdd7f743fc19dc7d3a1026956bf2471a78ae0e6e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  5 +----
 ...splot-fix-build-remove-broken-module.patch | 22 +++++++++++++++++++
 2 files changed, 23 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/splot-fix-build-remove-broken-module.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 03fc097308f1..d3b012f0f3a2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1741,10 +1741,7 @@ with haskellLib;
   ascii-numbers = doJailbreak super.ascii-numbers;
 
   # Upstream PR: https://github.com/jkff/splot/pull/9
-  splot = appendPatch (fetchpatch {
-    url = "https://github.com/jkff/splot/commit/a6710b05470d25cb5373481cf1cfc1febd686407.patch";
-    sha256 = "1c5ck2ibag2gcyag6rjivmlwdlp5k0dmr8nhk7wlkzq2vh7zgw63";
-  }) super.splot;
+  splot = appendPatch ./patches/splot-fix-build-remove-broken-module.patch super.splot;
 
   # Support ansi-terminal 1.1: https://github.com/facebookincubator/retrie/pull/73
   retrie = appendPatch (fetchpatch {
diff --git a/pkgs/development/haskell-modules/patches/splot-fix-build-remove-broken-module.patch b/pkgs/development/haskell-modules/patches/splot-fix-build-remove-broken-module.patch
new file mode 100644
index 000000000000..6ad3e0220630
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/splot-fix-build-remove-broken-module.patch
@@ -0,0 +1,22 @@
+From a6710b05470d25cb5373481cf1cfc1febd686407 Mon Sep 17 00:00:00 2001
+From: Bas van Dijk <v.dijk.bas@gmail.com>
+Date: Tue, 7 Jul 2020 18:48:28 +0200
+Subject: [PATCH] Fix build by not requiring the broken Tools.SPlotTest module
+
+Also include Paths_splot to fix a cabal warning.
+---
+ splot.cabal | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/splot.cabal b/splot.cabal
+index f644883..b76a45a 100644
+--- a/splot.cabal
++++ b/splot.cabal
+@@ -29,6 +29,6 @@ executable splot
+ 
+   Build-Depends: cairo, bytestring, bytestring-lexing == 0.5.*, strptime >= 0.1.7, time, 
+                  containers, colour, mtl, HUnit, template-haskell, vcs-revision >= 0.0.2
+-  Other-Modules: Tools.ColorMap Tools.SPlotTest Tools.SPlotTest Tools.StatePlot
++  Other-Modules: Tools.ColorMap Tools.StatePlot Paths_splot
+   Main-Is: Tools/SPlotMain.hs
+   Ghc-Options: -O2 -rtsopts
