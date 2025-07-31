From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] haskellPackages.nix-derivation: allow filepath >= 1.5
Date: Thu, 31 Jul 2025 10:48:27 +0000
Message-ID: <429810.patch.18dc520f2382@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/18dc520f2382759a6218dd530fbbf9ad01ecfc0f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5c6cb857b2d1..8b8d824e9710 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -848,6 +848,10 @@ with haskellLib;
     hnix-store-core = self.hnix-store-core_0_6_1_0;
   };
 
+  # 2025-08-03: Too strict bound on filepath (<1.5)
+  # https://github.com/Gabriella439/Haskell-Nix-Derivation-Library/pull/29
+  nix-derivation = doJailbreak super.nix-derivation;
+
   # Fails for non-obvious reasons while attempting to use doctest.
   focuslist = dontCheck super.focuslist;
   search = dontCheck super.search;
