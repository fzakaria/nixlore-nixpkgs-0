From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.fmt: fix doctest suite with GHC >= 9.12
Date: Sun, 22 Nov 2026 17:20:00 +0000
Message-ID: <591788.patch.0823d1fe90fe@nixpkgs.nixlore.dev>
In-Reply-To: <591788@nixpkgs.nixlore.dev>
References: <591788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591788/commits/0823d1fe90fe0d6d6563b2ae4ee24bfa83a1c6a1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 29711fe642f5..366bb3ece68d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2274,6 +2274,15 @@ with haskellLib;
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
