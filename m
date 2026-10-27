From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlist: 4.2.7 -> 4.2.9
Date: Tue, 27 Oct 2026 12:57:17 +0000
Message-ID: <579648.patch.adabd1dfb775@nixpkgs.nixlore.dev>
In-Reply-To: <579648@nixpkgs.nixlore.dev>
References: <579648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579648/commits/adabd1dfb7751e7945eb7e9790b3a4f692ea3ee8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d076ebb6c512006f0db12d797c563b647a1234c7)
---
 pkgs/by-name/op/openlist/frontend.nix | 34 ++++-----------------------
 pkgs/by-name/op/openlist/package.nix  |  6 ++---
 pkgs/by-name/op/openlist/update.nix   | 30 -----------------------
 3 files changed, 7 insertions(+), 63 deletions(-)

diff --git a/pkgs/by-name/op/openlist/frontend.nix b/pkgs/by-name/op/openlist/frontend.nix
index 0aeb055d87df..972d11ce8ce7 100644
--- a/pkgs/by-name/op/openlist/frontend.nix
+++ b/pkgs/by-name/op/openlist/frontend.nix
@@ -12,18 +12,18 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "openlist-frontend";
-  version = "4.2.7";
+  version = "4.2.9";
 
   src = fetchFromGitHub {
     owner = "OpenListTeam";
     repo = "OpenList-Frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YNOYPQjOT4a0qDBrg629Rzz2cXlepwymTCYGsNraleY=";
+    hash = "sha256-x9FQ5k2YpNGwU3xa6utHz5csHC6PdHKHDUY/uc/RN10=";
   };
 
   i18n = fetchzip {
     url = "https://github.com/OpenListTeam/OpenList-Frontend/releases/download/v${finalAttrs.version}/i18n.tar.gz";
-    hash = "sha256-hEcmca4wCCUwNFdW4I5L8RHi9VkPVgHXmEcLX22GXj8=";
+    hash = "sha256-RkIRLA8Zc90lYYnZfWwR+gxBl1jj81OpXVLL5qQJT+c=";
     stripRoot = false;
   };
 
@@ -41,7 +41,7 @@ buildNpmPackage (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = openlistPnpm;
     fetcherVersion = 4;
-    hash = "sha256-ZnpFKOaXMflqzefzTrr1MXOhdrfQYZqGUdZqxXGL6ag=";
+    hash = "sha256-Hlz82KV41gpFx8BltxD/f4z0we4/KSMAtQdLo+V7WBM=";
   };
 
   npmConfigHook = pnpmConfigHook;
@@ -50,13 +50,6 @@ buildNpmPackage (finalAttrs: {
   # Error: getaddrinfo ENOTFOUND localhost
   __darwinAllowLocalNetworking = true;
 
-  preBuild = ''
-    rm -rf node_modules/mpegts.js
-    cp -R ${finalAttrs.passthru.mpegts-js}/lib/node_modules/mpegts.js node_modules/mpegts.js
-    chmod -R u+w node_modules/mpegts.js
-    test -f node_modules/mpegts.js/dist/mpegts.js
-  '';
-
   installPhase = ''
     runHook preInstall
 
@@ -66,25 +59,6 @@ buildNpmPackage (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru = {
-    # OpenList depends on a forked mpegts.js git package whose source does not include the generated dist/
-    mpegts-js = buildNpmPackage {
-      pname = "mpegts-js-openlist";
-      version = "1.8.1-unstable-2026-05-16";
-
-      src = fetchFromGitHub {
-        owner = "OpenListTeam";
-        repo = "mpegts.js";
-        rev = "1e51e0f6f918cf08e05dfae9c7bfcf658d6b4ac2";
-        hash = "sha256-z+S3iSYqrMuxFRGa5JZIfGMyi7IErpnluwZUVLxqz2o=";
-      };
-
-      npmDepsHash = "sha256-UDI0iPK/ouVgpzscGrQXNnVUseLWYmR0W9THpBm4WqA=";
-
-      meta.license = lib.licenses.asl20;
-    };
-  };
-
   meta = {
     description = "Frontend of OpenList";
     homepage = "https://github.com/OpenListTeam/OpenList-Frontend";
diff --git a/pkgs/by-name/op/openlist/package.nix b/pkgs/by-name/op/openlist/package.nix
index 4e33a807105f..9205eda64755 100644
--- a/pkgs/by-name/op/openlist/package.nix
+++ b/pkgs/by-name/op/openlist/package.nix
@@ -12,13 +12,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openlist";
-  version = "4.2.7";
+  version = "4.2.9";
 
   src = fetchFromGitHub {
     owner = "OpenListTeam";
     repo = "OpenList";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MNrUiMzf+2I2AG752Is7ffh63vaiA3AKQhSwugKMgg=";
+    hash = "sha256-zsbrS5kIKmuZkIrb+GD/34ij6hLoygZq9lfj4xYCuLM=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
   frontend = callPackage ./frontend.nix { };
 
   proxyVendor = true;
-  vendorHash = "sha256-SbM8FHcZbqmoDcXd71GzhCxqjIofetrbH9+wQlrXs70=";
+  vendorHash = "sha256-3Ve8phO3GSnVu9FJWzPbIDBgLi76GsQXUkW5hyQ2Ho8=";
 
   nativeBuildInputs = [
     installShellFiles
diff --git a/pkgs/by-name/op/openlist/update.nix b/pkgs/by-name/op/openlist/update.nix
index 3a822ebce8bf..6f19b57dde58 100644
--- a/pkgs/by-name/op/openlist/update.nix
+++ b/pkgs/by-name/op/openlist/update.nix
@@ -26,24 +26,6 @@ writeShellApplication {
              -s "https://api.github.com/repos/OpenListTeam/$repo/releases/latest" | jq -r ".tag_name"
     }
 
-    get_github_commit_date() {
-        local repo=$1
-        local rev=$2
-
-        curl --fail ''${GITHUB_TOKEN:+ -H "Authorization: bearer $GITHUB_TOKEN"} \
-             -s "https://api.github.com/repos/OpenListTeam/$repo/commits/$rev" \
-          | jq -e -r '.commit.committer.date[0:10]'
-    }
-
-    get_github_package_version_at_rev() {
-        local repo=$1
-        local rev=$2
-
-        curl --fail ''${GITHUB_TOKEN:+ -H "Authorization: bearer $GITHUB_TOKEN"} \
-             -s "https://raw.githubusercontent.com/OpenListTeam/$repo/$rev/package.json" \
-          | jq -e -r '.version'
-    }
-
     version=$(get_latest_release "OpenList")
     version="''${version#v}"
     frontendVersion=$(get_latest_release "OpenList-Frontend")
@@ -59,18 +41,6 @@ writeShellApplication {
       --source-key=i18n --ignore-same-version \
       --file=pkgs/by-name/op/openlist/frontend.nix
 
-    frontendLockFile="$(nix-build --no-out-link -A openlist.frontend.src)/pnpm-lock.yaml"
-    mpegtsRev=$(sed -nE 's/.*github:OpenListTeam\/mpegts\.js#([0-9a-f]{40}).*/\1/p' "$frontendLockFile"| head -n1)
-    mpegtsBaseVersion=$(get_github_package_version_at_rev "mpegts.js" "$mpegtsRev")
-    mpegtsDate=$(get_github_commit_date "mpegts.js" "$mpegtsRev")
-
-    update-source-version openlist.frontend.mpegts-js "$mpegtsBaseVersion-unstable-$mpegtsDate" \
-      --rev="$mpegtsRev" \
-      --file=pkgs/by-name/op/openlist/frontend.nix
-    nix-update openlist.frontend.mpegts-js \
-      --version=skip \
-      --override-filename=pkgs/by-name/op/openlist/frontend.nix
-
     nix-update openlist --version="$version"
   '';
 }
