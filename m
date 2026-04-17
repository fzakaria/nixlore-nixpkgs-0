From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/73] haskellPackages.ghc-bench: work around missing test files
Date: Fri, 17 Apr 2026 12:29:32 +0000
Message-ID: <510883.patch.9f3f142e52d7@nixpkgs.nixlore.dev>
In-Reply-To: <510883@nixpkgs.nixlore.dev>
References: <510883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510883/commits/9f3f142e52d717114dc051435db751480b575c1f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e4f05977f8e4..b9c566f9541b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -464,6 +464,10 @@ with haskellLib;
   # https://github.com/morphismtech/distributors/issues/23
   distributors = dontCheck super.distributors;
 
+  # Test files missing from sdist
+  # https://github.com/sol/ghc-bench/issues/81
+  ghc-bench = dontCheck super.ghc-bench;
+
   # Needs QuickCheck >= 2.16
   # https://github.com/input-output-hk/io-sim/issues/248
   io-sim = dontCheck super.io-sim;
