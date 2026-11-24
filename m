From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] haskellPackages.git-annex: Support structured attrs
Date: Tue, 24 Nov 2026 13:25:05 +0000
Message-ID: <592570.patch.69ea68c06045@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570/commits/69ea68c06045f812c21d86f957eba6864c864247
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-annex copies the standard check phase and replaces the Setup.hs part,
so all we do is copy the new structured-attrs-supporting check phase and again
replace Setup.hs by gitannex's custom executable
---
 pkgs/development/haskell-modules/configuration-nix.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index d1b7512060f4..0c55fdc6cb20 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1303,10 +1303,13 @@ builtins.intersectAttrs super {
 
           checkFlagsArray+=("-J$NIX_BUILD_CORES")
 
-          echo checkFlags: $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
+          local -a haskellCheckFlagsArray
+          concatTo haskellCheckFlagsArray checkFlags checkFlagsArray
+
+          echo checkFlags: "''${haskellCheckFlagsArray[@]}"
 
           # Doesn't use Cabal's test mechanism
-          git-annex test $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
+          git-annex test "''${haskellCheckFlagsArray[@]}"
 
           runHook postCheck
         '';
