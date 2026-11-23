From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.fmt: fix doctest suite with GHC >= 9.12
Date: Mon, 23 Nov 2026 11:37:32 +0000
Message-ID: <592084.patch.dea697d3a681@nixpkgs.nixlore.dev>
In-Reply-To: <592084@nixpkgs.nixlore.dev>
References: <592084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592084/commits/dea697d3a68121b7b13660ae5fb73d96d0df233e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0823d1fe90fe0d6d6563b2ae4ee24bfa83a1c6a1)
---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1fa43620a16e..7faab950a2f0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2248,6 +2248,15 @@ with haskellLib;
   # https://github.com/phadej/cabal-fmt/issues/98
   cabal-fmt = doJailbreak super.cabal-fmt;
 
+  # https://github.com/cdornan/fmt/issues/41
+  fmt = appendPatches [
+    (pkgs.fetchpatch {
+      name = "fmt-fix-doctest-prop-ghc-9.12.5.patch";
+      url = "https://github.com/cdornan/fmt/commit/039b85cee5826e4b276ffd7d2c2c1526f136e746.patch";
+      hash = "sha256-iPK7l/akM/9qiZjr28pe8fXQJo6t5BnvUUgS9hCaPyI=";
+    })
+  ] super.fmt;
+
   # Pick bound changes from development branch, same commit also adds support for Cabal >= 3.14
   glirc = lib.pipe super.glirc [
     (warnAfterVersion "2.41")
