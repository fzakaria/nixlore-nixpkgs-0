From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.ghc-typelits-natnormalise: patch for compile-time infinite loop
Date: Mon, 07 Dec 2026 14:56:48 +0000
Message-ID: <598789.patch.e84afd3218e7@nixpkgs.nixlore.dev>
In-Reply-To: <598789@nixpkgs.nixlore.dev>
References: <598789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598789/commits/e84afd3218e7c3967d6fcab6fc1b427e38e33da1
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
index 384cc2e9246f..c80b330f3ff2 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2501,6 +2501,13 @@ with haskellLib;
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
 
