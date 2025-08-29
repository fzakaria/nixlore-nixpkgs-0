From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.cabal2nix-unstable: set version according to contribution guidelines
Date: Fri, 29 Aug 2025 15:14:53 +0000
Message-ID: <438290.patch.453d0f8eab3c@nixpkgs.nixlore.dev>
In-Reply-To: <438290@nixpkgs.nixlore.dev>
References: <438290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438290/commits/453d0f8eab3c0fb27968705d7f8a45328b7cc03b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contribution guidelines require an unstable version to be leading
with a real version, or if none is available with `0-`.

This is because certain Nix operations split a package's full name into
name and version component starting with the first section starting with
a digit.
---
 maintainers/scripts/haskell/update-cabal2nix-unstable.sh | 2 +-
 pkgs/development/haskell-modules/cabal2nix-unstable.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/haskell/update-cabal2nix-unstable.sh b/maintainers/scripts/haskell/update-cabal2nix-unstable.sh
index b81592b35fc7..e083c8949b42 100755
--- a/maintainers/scripts/haskell/update-cabal2nix-unstable.sh
+++ b/maintainers/scripts/haskell/update-cabal2nix-unstable.sh
@@ -15,5 +15,5 @@ date="$(date "--date=$(jq -r .commit.commit.committer.date <<< "$head_info")" +%
 # generate nix expression from cabal file, replacing the version with the commit date
 output=pkgs/development/haskell-modules/cabal2nix-unstable.nix
 echo '# This file defines cabal2nix-unstable, used by maintainers/scripts/haskell/regenerate-hackage-packages.sh.' > "$output"
-cabal2nix --subpath cabal2nix "https://github.com/NixOS/cabal2nix/archive/$commit.tar.gz" | sed -e 's/version = ".*"/version = "'"unstable-$date"'"/' >> "$output"
+cabal2nix --subpath cabal2nix "https://github.com/NixOS/cabal2nix/archive/$commit.tar.gz" | sed -Ee 's/version = "(.*)"/version = "\1-unstable-'"$date"'"/' >> "$output"
 nixfmt "$output"
diff --git a/pkgs/development/haskell-modules/cabal2nix-unstable.nix b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
index 15a63ec9c5c7..80e377aa2cae 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
@@ -35,7 +35,7 @@
 }:
 mkDerivation {
   pname = "cabal2nix";
-  version = "unstable-2025-08-10";
+  version = "2.20.1-unstable-2025-08-10";
   src = fetchzip {
     url = "https://github.com/NixOS/cabal2nix/archive/31c6db234a905bbf4e8f34c5a986f294b231de0a.tar.gz";
     sha256 = "1ifbmcm5k8mxcpq4kscfc5ddcknawxz6a4ak30jmf0kk1lrfsikf";
