From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/73] haskellPackages.hs-opentelemetry-api: drop released patches
Date: Wed, 15 Oct 2025 13:11:05 +0000
Message-ID: <452254.patch.36b254f34bef@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/36b254f34bef7cb087e51c09672562327d57b07d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 102c5f4b74ba..6d8e20474e49 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -586,14 +586,6 @@ with haskellLib;
     '';
   } super.containers-unicode-symbols;
 
-  # 2025-09-03: support text 2.1.1
-  hs-opentelemetry-api = appendPatch (pkgs.fetchpatch2 {
-    name = "fix-building-with-the-latest-text-and-persistent-releases.patch";
-    url = "https://github.com/iand675/hs-opentelemetry/commit/ee8a6dad7db306eb67748ddcd77df4974ad8259e.patch";
-    hash = "sha256-CdDrEdm5rCKydTxk42dcURZWcVukgHG+7kfOLiNxhoI=";
-    relative = "api";
-  }) super.hs-opentelemetry-api;
-
   # Test file not included on hackage
   numerals-base = dontCheck (doJailbreak super.numerals-base);
 
