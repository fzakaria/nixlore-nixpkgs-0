From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] haskell: use lib.subtractLists
Date: Fri, 18 Sep 2026 18:58:52 +0000
Message-ID: <564688.patch.80de0d3c2856@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688/commits/80de0d3c2856e6d384afa1b7857531ce14c49741
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 686d09922259..7f761442f852 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -185,17 +185,6 @@ let
 
   recursiveUpdateMany = builtins.foldl' lib.recursiveUpdate { };
 
-  # Remove multiple elements from a list at once.
-  #
-  # removeMany
-  #   :: [a]  -- list of elements to remove
-  #   -> [a]  -- list of elements from which to remove
-  #   -> [a]
-  #
-  # > removeMany ["aarch64-linux" "aarch64-darwin"] ["aarch64-linux" "aarch64-darwin" "x86_64-linux"]
-  # ["x86_64-linux"]
-  removeMany = itemsToRemove: list: lib.foldr lib.remove list itemsToRemove;
-
   # Recursively remove platforms from the values in an attribute set.
   #
   # removePlatforms
@@ -219,7 +208,7 @@ let
   removePlatforms =
     platformsToRemove: packageSet:
     lib.mapAttrsRecursive (
-      _: val: if lib.isList val then removeMany platformsToRemove val else val
+      _: val: if lib.isList val then lib.subtractLists platformsToRemove val else val
     ) packageSet;
 
   jobs = recursiveUpdateMany [
