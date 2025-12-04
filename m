From: "Akshay Mankar" <itsakshaymankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] element-web-unwrapped: Build shared-components
Date: Thu, 04 Dec 2025 15:34:05 +0000
Message-ID: <467855.patch.6b7b75b9afbf@nixpkgs.nixlore.dev>
In-Reply-To: <467855@nixpkgs.nixlore.dev>
References: <467855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467855/commits/6b7b75b9afbf5086fa18ea3c3cc99d8e8e3e3257
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add comment for offlineCacheSharedComponents
- add webSharedComponentsYarnHash to update.sh

(cherry picked from commit d45d12e45162c019a1b6921dc1d95cca373c4459)
---
 pkgs/by-name/el/element-desktop/update.sh         |  5 +++++
 .../el/element-web-unwrapped/element-web-pin.nix  |  1 +
 pkgs/by-name/el/element-web-unwrapped/package.nix | 15 ++++++++++++++-
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/element-desktop/update.sh b/pkgs/by-name/el/element-desktop/update.sh
index ca573c6e994c..63ef2e2d39f1 100755
--- a/pkgs/by-name/el/element-desktop/update.sh
+++ b/pkgs/by-name/el/element-desktop/update.sh
@@ -54,6 +54,11 @@ getHashes() {
   };
 }
 EOF
+
+  if [ "$variant" = "web" ]; then
+    local shared_components_yarn_hash="$(fixupHash "$(prefetch-yarn-deps "$src_path/packages/shared-components/yarn.lock")")"
+    sed -i "/^    \"webYarnHash/a \    \"webSharedComponentsYarnHash\" = \"$shared_components_yarn_hash\";" "$output"
+  fi
 }
 
 getHashes web ../element-web-unwrapped/element-web-pin.nix
diff --git a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
index 47037b899d13..a5d786ed2276 100644
--- a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
@@ -3,5 +3,6 @@
   "hashes" = {
     "webSrcHash" = "sha256-5sRKVgKbU4hr1cubY/0PdLDClBcFGxdu9TITORL6beI=";
     "webYarnHash" = "sha256-S+glH2HkGyINEGHWn1TMK2y45gk7WtxTe+u4luqVgsw=";
+    "webSharedComponentsYarnHash" = "sha256-azvUG/Oyq38q/llJd0AtEliFCX0+TrEtzfHsd+UpaEs=";
   };
 }
diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index b747fafd8d91..850a5217a91e 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -11,7 +11,7 @@
 
 let
   pinData = import ./element-web-pin.nix;
-  inherit (pinData.hashes) webSrcHash webYarnHash;
+  inherit (pinData.hashes) webSrcHash webYarnHash webSharedComponentsYarnHash;
   noPhoningHome = {
     disable_guests = true; # disable automatic guest account registration at matrix.org
   };
@@ -35,6 +35,13 @@ stdenv.mkDerivation (
       hash = webSrcHash;
     };
 
+    # https://github.com/element-hq/element-web/commit/e883b05206129857aa00ca726252e10a0eb05cf9
+    # introduced a link: dependency that we need to fetch as well
+    offlineCacheSharedComponents = fetchYarnDeps {
+      yarnLock = finalAttrs.src + "/packages/shared-components/yarn.lock";
+      sha256 = webSharedComponentsYarnHash;
+    };
+
     offlineCache = fetchYarnDeps {
       yarnLock = finalAttrs.src + "/yarn.lock";
       sha256 = webYarnHash;
@@ -50,6 +57,12 @@ stdenv.mkDerivation (
       runHook preBuild
 
       export VERSION=${finalAttrs.version}
+
+      pushd packages/shared-components
+      yarnOfflineCache=${finalAttrs.offlineCacheSharedComponents} yarnConfigHook
+      popd
+      yarn --offline --cwd packages/shared-components prepare
+
       yarn --offline build:res
       yarn --offline build:module_system
       yarn --offline build:bundle
