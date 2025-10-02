From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.agda2hs: 1.3-unstable-2025-07-25 -> 1.4
Date: Thu, 02 Oct 2025 06:59:34 +0000
Message-ID: <447929.patch.2fd518674dce@nixpkgs.nixlore.dev>
In-Reply-To: <447929@nixpkgs.nixlore.dev>
References: <447929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447929/commits/2fd518674dcedbe2be1e36bdb1cbcb88fbed3870
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

agda2hs has released 1.4, I think it's better to bump to a released
version
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f801088db9ec..0886a68deaa4 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2933,13 +2933,13 @@ with haskellLib;
   # agda2hs 1.3 is not compatible with Agda 2.8.0
   agda2hs = lib.pipe super.agda2hs [
     (warnAfterVersion "1.3")
-    (overrideSrc {
-      version = "1.3-unstable-2025-07-25";
+    (overrideSrc rec {
+      version = "1.4";
       src = pkgs.fetchFromGitHub {
         owner = "agda";
         repo = "agda2hs";
-        rev = "01cc0532b522f64223782617cbde1a6f21b8880e";
-        hash = "sha256-SXhnkZa8OmgpYRTb2IVTfebtX+GG5mkVcqKchl2Noic=";
+        rev = "v${version}";
+        hash = "sha256-ZhemGUY6V0cplSwDAXkny+s6yQWKDDShTiUotIDhTXY=";
       };
     })
   ];
