From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages.singletons-base: fix test suite execution
Date: Mon, 23 Nov 2026 11:37:33 +0000
Message-ID: <592084.patch.82baab30bdfe@nixpkgs.nixlore.dev>
In-Reply-To: <592084@nixpkgs.nixlore.dev>
References: <592084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592084/commits/82baab30bdfe488e46dc210994cf7bd62647ee44
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test suite failed since it tried to pass a relative path to GHC
while invoking it from a different directory. Upstream has provided a
patch for this problem since: https://github.com/goldfirere/singletons/pull/636

(cherry picked from commit f5763ee7bc9995a14f8907fa6afe14669ae7f4d8)
(cherry picked from commit 26ab5f71f7552514636dd7b0c35319a45ebf1612)
---
 .../haskell-modules/configuration-common.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7faab950a2f0..c27e9bc3ac0a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3116,6 +3116,18 @@ with haskellLib;
     simple-get-opt = self.simple-get-opt_0_4;
   };
 
+  # Make test suite work with Setup.hs / from Hackage tarball
+  # https://github.com/goldfirere/singletons/pull/636
+  singletons-base = appendPatches [
+    (pkgs.fetchpatch {
+      name = "singletons-base-absolute-package-db-path.patch";
+      url = "https://github.com/goldfirere/singletons/commit/66e04b19e14dc173b1017ca5930f49d2e1f06a5f.patch";
+      hash = "sha256-IzBvCK+yJhGR6ISm+GAAhYrSPZlRplkmkqx50RzOFJw=";
+      relative = "singletons-base";
+      excludes = [ "CHANGES.md" ];
+    })
+  ] super.singletons-base;
+
   # 2025-04-23: jailbreak to allow megaparsec >= 9.7
   # 2025-04-23: test data missing from tarball
   crucible-syntax = doJailbreak (dontCheck super.crucible-syntax);
