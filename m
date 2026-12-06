From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] haskellPackages.ghc-typelits-natnormalise: patch for compile-time infinite loop
Date: Sun, 06 Dec 2026 17:00:14 +0000
Message-ID: <598371.patch.3429eacbff3f@nixpkgs.nixlore.dev>
In-Reply-To: <598371@nixpkgs.nixlore.dev>
References: <598371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598371/commits/3429eacbff3ff7145830c5690ed41fce8038a0da
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 72b64ab5925b..9c793c83d045 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2517,6 +2517,13 @@ with haskellLib;
   # has been resolved.
   lucid-htmx = doJailbreak super.lucid-htmx;
 
+  # 2026-12-06: Compile-time infinite loop on exponentiation with a type family application as base
+  # https://github.com/clash-lang/ghc-typelits-natnormalise/issues/131
+  ghc-typelits-natnormalise = appendPatch (fetchpatch {
+    url = "https://github.com/clash-lang/ghc-typelits-natnormalise/commit/3564bafcf9265ed8b4b41a5ea46cf1b0a126d13a.patch";
+    hash = "sha256-5BDh1ri2eNSmnrzhUgMifiaMzzACyaMvIBc6fJ9UuzY=";
+  }) super.ghc-typelits-natnormalise;
+
   # 2025-08-06: Upper bounds on containers <0.7 and hedgehog < 1.5 too strict.
   hermes-json = doJailbreak super.hermes-json;
 
