From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] top-level/release-haskell.nix: re-enable vaultenv
Date: Thu, 31 Jul 2025 10:48:59 +0000
Message-ID: <429810.patch.cf6701574303@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/cf670157430334144cd9f029b4730dc5f2a54214
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 pkgs/top-level/release-haskell.nix                        | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0d8f4f080934..0c05a1dcbc8f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2816,9 +2816,6 @@ with haskellLib;
     libraryToolDepends = (drv.libraryToolDepends or [ ]) ++ [ pkgs.buildPackages.git ];
   }) super.kmonad;
 
-  # 2024-03-17: broken
-  vaultenv = dontDistribute super.vaultenv;
-
   # 2024-01-24: support optparse-applicative 0.18
   niv = appendPatches [
     (fetchpatch {
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 2238dc9d05ba..fe37492dd6b8 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -378,7 +378,7 @@ let
         uusi
         uqm
         uuagc
-        # vaultenv: broken by connection on 2024-03-16
+        vaultenv
         xmobar
         xmonadctl
         xmonad-with-packages
