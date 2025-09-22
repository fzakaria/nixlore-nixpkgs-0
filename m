From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] haskellPackages.cryptonite: make krank ignore closed issue tracker
Date: Mon, 22 Sep 2025 12:33:21 +0000
Message-ID: <445213.patch.1a64625aa463@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/1a64625aa4639d122e0ebaf07106a272ccd04bc5
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cryptonite has been abandoned and all issues are reported as closed by
the GitHub API since the repository has been archived.
---
 pkgs/development/haskell-modules/configuration-arm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 5a4df23a384c..c124a4e5fc1f 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -117,7 +117,7 @@ self: super:
   # AARCH32-SPECIFIC OVERRIDES
 
   # KAT/ECB/D2 test segfaults on armv7l
-  # https://github.com/haskell-crypto/cryptonite/issues/367
+  # https://github.com/haskell-crypto/cryptonite/issues/367 krank:ignore-line
   cryptonite = dontCheck super.cryptonite;
 }
 // lib.optionalAttrs (with pkgs.stdenv.hostPlatform; isAarch && isAndroid) {
