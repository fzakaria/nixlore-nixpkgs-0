From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] ghcWithPackages: make krank ignore informational issue references
Date: Mon, 22 Sep 2025 12:33:06 +0000
Message-ID: <445213.patch.b7c88f16f4c9@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/b7c88f16f4c9545e4b3a78754b63e2f1f0cca59c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/with-packages-wrapper.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
index aba7c109a6b3..0637c97a3714 100644
--- a/pkgs/development/haskell-modules/with-packages-wrapper.nix
+++ b/pkgs/development/haskell-modules/with-packages-wrapper.nix
@@ -124,7 +124,8 @@ else
         fi
       done
 
-      # haddock was referring to the base ghc, https://github.com/NixOS/nixpkgs/issues/36976
+      # haddock needs to be wrapped like GHC, see
+      # https://github.com/NixOS/nixpkgs/issues/36976 krank:ignore-line
       if [[ -x "${ghc}/bin/haddock" ]]; then
         rm -f $out/bin/haddock
         makeWrapper ${ghc}/bin/haddock $out/bin/haddock    \
@@ -171,7 +172,7 @@ else
         # ghc-pkg is now trying to open the file.  These file are symlink
         # to another nix derivation, so they are not writable.  Removing
         # them allow the correct behavior of ghc-pkg recache
-        # See: https://github.com/NixOS/nixpkgs/issues/79441
+        # See: https://github.com/NixOS/nixpkgs/issues/79441 krank:ignore-line
         rm ${packageCfgDir}/package.cache.lock
         rm ${packageCfgDir}/package.cache
 
