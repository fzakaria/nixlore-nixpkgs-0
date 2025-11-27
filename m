From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woodpecker-{agent,cli,server}: build from source
Date: Thu, 27 Nov 2025 01:56:45 +0000
Message-ID: <465460.patch.40829e80c6df@nixpkgs.nixlore.dev>
In-Reply-To: <465460@nixpkgs.nixlore.dev>
References: <465460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465460/commits/40829e80c6df96eb6b4588262bf5c0ed74f565f8
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../woodpecker/common.nix                     | 17 +++----
 .../woodpecker/server.nix                     | 14 ++++--
 .../woodpecker/update.sh                      | 29 ++++++++---
 .../woodpecker/webui.nix                      | 48 +++++++++++++++++++
 4 files changed, 91 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/tools/continuous-integration/woodpecker/webui.nix

diff --git a/pkgs/development/tools/continuous-integration/woodpecker/common.nix b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
index 442012bf5319..2a94c25d452b 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/common.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/common.nix
@@ -1,16 +1,17 @@
-{ lib, fetchzip }:
+{ lib, fetchFromGitHub }:
 let
   version = "3.12.0";
-  srcHash = "sha256-36802UcUufQS8zhpWDfbO1wTRZElDD3HpxSwNTrXGp0=";
-  vendorHash = null; # The tarball contains vendored dependencies
+  vendorHash = "sha256-TXQ53G+YGIcURZvJtkvGU66dlQx0NxMTeRkrmReCDU8=";
+  nodeModulesHash = "sha256-34N20FvgBbJAa28u56ZrYrT16J/+8OPuIm1O7EYGVc0=";
 in
 {
-  inherit version vendorHash;
+  inherit version vendorHash nodeModulesHash;
 
-  src = fetchzip {
-    url = "https://github.com/woodpecker-ci/woodpecker/releases/download/v${version}/woodpecker-src.tar.gz";
-    hash = srcHash;
-    stripRoot = false;
+  src = fetchFromGitHub {
+    owner = "woodpecker-ci";
+    repo = "woodpecker";
+    tag = "v${version}";
+    hash = "sha256-TaFAQa8QlogqzhznKeveaCiDbpk1Bl+aPSMGxiaE2ko=";
   };
 
   postInstall = ''
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
index fce029e63388..f1847654cf76 100644
--- a/pkgs/development/tools/continuous-integration/woodpecker/server.nix
+++ b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
@@ -1,8 +1,11 @@
-{ buildGoModule, callPackage }:
+{
+  buildGoModule,
+  callPackage,
+}:
 let
   common = callPackage ./common.nix { };
 in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "woodpecker-server";
   inherit (common)
     version
@@ -16,7 +19,12 @@ buildGoModule {
 
   env.CGO_ENABLED = 1;
 
+  postPatch = ''
+    cp -r ${finalAttrs.passthru.webui} web/dist
+  '';
+
   passthru = {
+    webui = callPackage ./webui.nix { };
     updateScript = ./update.sh;
   };
 
@@ -24,4 +32,4 @@ buildGoModule {
     description = "Woodpecker Continuous Integration server";
     mainProgram = "woodpecker-server";
   };
-}
+})
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/update.sh b/pkgs/development/tools/continuous-integration/woodpecker/update.sh
index 10b16d9f5062..ac18dfcce100 100755
--- a/pkgs/development/tools/continuous-integration/woodpecker/update.sh
+++ b/pkgs/development/tools/continuous-integration/woodpecker/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix wget jq nix-prefetch
+#!nix-shell -i bash -p nix wget jq nix-prefetch-github nurl
 
 # shellcheck shell=bash
 
@@ -13,20 +13,37 @@ if [[ $# -gt 1 || $1 == -* ]]; then
     exit 1
 fi
 
-cd "$(dirname "$0")"
 version="$1"
 
 set -euo pipefail
 
+NIXPKGS_ROOT="$(git rev-parse --show-toplevel)"
+
 if [ -z "$version" ]; then
     version="$(wget -q -O- "${TOKEN_ARGS[@]}" "https://api.github.com/repos/woodpecker-ci/woodpecker/releases?per_page=10" | jq -r '[.[] | select(.prerelease == false)][0].tag_name')"
 fi
 
 # strip leading "v"
 version="${version#v}"
+rev="v$version"
+
+cd "$(dirname "$0")"
+
+# Woodpecker repository source hash
+src_hash=$(nix-prefetch-github woodpecker-ci woodpecker --rev "$rev" | jq -r .hash)
+sed -i -E -e "s#hash = \".*\"#hash = \"$src_hash\"#" common.nix
 sed -i -E -e "s#version = \".*\"#version = \"$version\"#" common.nix
 
-# Woodpecker repository
-src_hash=$(nix-prefetch-url --type sha256 --unpack "https://github.com/woodpecker-ci/woodpecker/releases/download/v$version/woodpecker-src.tar.gz")
-src_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$src_hash")
-sed -i -E -e "s#srcHash = \".*\"#srcHash = \"$src_hash\"#" common.nix
+# Go modules vendor hash
+vendor_hash=$(nurl -e "(import $NIXPKGS_ROOT/. { }).woodpecker-server.goModules")
+sed -i -E -e "s#vendorHash = \".*\"#vendorHash = \"$vendor_hash\"#" common.nix
+
+# pnpm dependencies hash for web UI
+pnpm_hash=$(nurl -e "(import $NIXPKGS_ROOT/. { }).woodpecker-server.pnpmDeps")
+sed -i -E -e "s#nodeModulesHash = \".*\"#nodeModulesHash = \"$pnpm_hash\"#" common.nix
+
+echo "Update complete!"
+echo "Version: $version"
+echo "Source hash: $src_hash"
+echo "go vendor hash: $vendor_hash"
+echo "pnpm dependencies hash: $pnpm_hash"
diff --git a/pkgs/development/tools/continuous-integration/woodpecker/webui.nix b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
new file mode 100644
index 000000000000..b39f29bfb867
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/woodpecker/webui.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  nodejs,
+  pnpm,
+}:
+let
+  common = callPackage ./common.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "woodpecker-webui";
+  inherit (common) version src;
+
+  sourceRoot = "${common.src.name}/web";
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    sourceRoot = "${common.src.name}/web";
+    fetcherVersion = 2;
+    hash = common.nodeModulesHash;
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+
+    runHook postInstall
+  '';
+
+  meta = common.meta // {
+    description = "Woodpecker Continuous Integration server webui";
+  };
+})
