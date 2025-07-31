From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] haskellPackages.mod: drop upstreamed patch
Date: Thu, 31 Jul 2025 10:48:13 +0000
Message-ID: <429810.patch.bd6abcb8b56e@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/bd6abcb8b56e36e0941ad9938c2718cfb1811f0f
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1312f5dfc609..233e0052415a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2678,12 +2678,6 @@ with haskellLib;
   # https://github.com/phadej/aeson-extra/issues/62
   aeson-extra = doJailbreak super.aeson-extra;
 
-  # Support tasty-quickcheck 0.11: https://github.com/Bodigrim/mod/pull/26
-  mod = appendPatch (fetchpatch {
-    url = "https://github.com/Bodigrim/mod/commit/30596fb9d85b69ec23ecb05ef9a7c91d67901cfd.patch";
-    sha256 = "sha256-9XuzIxEbepaw5bRoIOUka8fkiZBfturIybh/9nhGmWQ=";
-  }) super.mod;
-
   # Fixes build of test suite: not yet released
   primitive-unlifted = appendPatch (fetchpatch {
     url = "https://github.com/haskell-primitive/primitive-unlifted/commit/26922952ef20c4771d857f3e96c9e710cb3c2df9.patch";
