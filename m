From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.singletons-base: fix test suite execution
Date: Sun, 22 Nov 2026 18:24:44 +0000
Message-ID: <591805.patch.f5763ee7bc99@nixpkgs.nixlore.dev>
In-Reply-To: <591805@nixpkgs.nixlore.dev>
References: <591805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591805/commits/f5763ee7bc9995a14f8907fa6afe14669ae7f4d8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite failed since it tried to pass a relative path to GHC
while invoking it from a different directory. Upstream has provided a
patch for this problem since: https://github.com/goldfirere/singletons/pull/636
---
 .../haskell-modules/configuration-common.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 29711fe642f5..96d999e183f0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3095,6 +3095,18 @@ with haskellLib;
     simple-get-opt = self.simple-get-opt_0_4;
   };
 
+  # Make test suite work with Setup.hs / from Hackage tarball
+  # https://github.com/goldfirere/singletons/pull/636
+  singletons-base = appendPatches [
+    (pkgs.fetchpatch {
+      name = "singletons-base-absolute-package-db-path.patch";
+      url = "https://github.com/goldfirere/singletons/commit/7c0f6e2253824d1dcc2dfcea12bfec22e9cd68d2.patch";
+      hash = "sha256-IzBvCK+yJhGR6ISm+GAAhYrSPZlRplkmkqx50RzOFJw=";
+      relative = "singletons-base";
+      excludes = [ "CHANGES.md" ];
+    })
+  ] super.singletons-base;
+
   # 2025-04-23: jailbreak to allow megaparsec >= 9.7
   # 2025-04-23: test data missing from tarball
   crucible-syntax = doJailbreak (dontCheck super.crucible-syntax);
