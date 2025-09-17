From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.cabal2nix-unstable: set version according to contribution guidelines
Date: Wed, 17 Sep 2025 07:40:45 +0000
Message-ID: <443675.patch.3f34a58e0cba@nixpkgs.nixlore.dev>
In-Reply-To: <443675@nixpkgs.nixlore.dev>
References: <443675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443675/commits/3f34a58e0cba95b06834dad12da9e411b5fda627
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contribution guidelines require an unstable version to be leading
with a real version, or if none is available with `0-`.

This is because certain Nix operations split a package's full name into
name and version component starting with the first section starting with
a digit.

(cherry picked from commit 453d0f8eab3c0fb27968705d7f8a45328b7cc03b)
---
 maintainers/scripts/haskell/update-cabal2nix-unstable.sh | 2 +-
 pkgs/development/haskell-modules/cabal2nix-unstable.nix  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/haskell/update-cabal2nix-unstable.sh b/maintainers/scripts/haskell/update-cabal2nix-unstable.sh
index 866e7d2a6639..367b67fd072d 100755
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
index dbb99b7c62c7..0fa925538706 100644
--- a/pkgs/development/haskell-modules/cabal2nix-unstable.nix
+++ b/pkgs/development/haskell-modules/cabal2nix-unstable.nix
@@ -35,7 +35,7 @@
 }:
 mkDerivation {
   pname = "cabal2nix";
-  version = "unstable-2025-09-09";
+  version = "2.20.1-unstable-2025-09-09";
   src = fetchzip {
     url = "https://github.com/NixOS/cabal2nix/archive/987474e0b0ed1c6b0e3fd0d07313f6996ec98b7e.tar.gz";
     sha256 = "0nixn8incqypsfyfclj40p8bdx2yn4783kzwpqfp19ql2sbc57dc";
