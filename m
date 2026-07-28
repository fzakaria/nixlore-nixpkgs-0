From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker-sbx: add custom update script
Date: Tue, 28 Jul 2026 15:05:36 +0000
Message-ID: <546714.patch.c6d41c3ca3ce@nixpkgs.nixlore.dev>
In-Reply-To: <546714@nixpkgs.nixlore.dev>
References: <546714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546714/commits/c6d41c3ca3ce3b67a37932054b6d640b6f95a211
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f95a82055dca10348357c9ab0a94f8c73783b892)
---
 pkgs/by-name/do/docker-sbx/package.nix | 46 ++++++++++----------
 pkgs/by-name/do/docker-sbx/update.sh   | 59 ++++++++++++++++++++++++++
 2 files changed, 81 insertions(+), 24 deletions(-)
 create mode 100755 pkgs/by-name/do/docker-sbx/update.sh

diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
index 74cecebba681..af7d5f432f7c 100644
--- a/pkgs/by-name/do/docker-sbx/package.nix
+++ b/pkgs/by-name/do/docker-sbx/package.nix
@@ -12,29 +12,31 @@
   zlib,
   zstd,
   versionCheckHook,
-  nix-update-script,
 }:
+let
+  hashes = {
+    "x86_64-linux" = "sha256-5H9LOyKi0/SBVJ0ld6OkcP1h9r9eHrAb4fsVVVdMusg=";
+    "aarch64-linux" = "sha256-dZ/ttnmaf62rA5Cs8YSmZGHVQoy9PQh3Ok/AnIjCqZ4=";
+    "aarch64-darwin" = "sha256-aBh6NbtQ5o2zxuR+d1U1gZpm2bch/J3Y8GZ73DeUBUk=";
+  };
+  platformName = {
+    "x86_64-linux" = "linux-amd64";
+    "aarch64-linux" = "linux-arm64";
+    "aarch64-darwin" = "darwin";
+  };
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "docker-sbx";
   version = "0.34.0";
   src =
-    if stdenvNoCC.hostPlatform.system == "x86_64-linux" then
-      fetchurl {
-        url = "https://github.com/docker/sbx-releases/releases/download/v${finalAttrs.version}/DockerSandboxes-linux-amd64.tar.gz";
-        hash = "sha256-5H9LOyKi0/SBVJ0ld6OkcP1h9r9eHrAb4fsVVVdMusg=";
-      }
-    else if stdenvNoCC.hostPlatform.system == "aarch64-linux" then
-      fetchurl {
-        url = "https://github.com/docker/sbx-releases/releases/download/v${finalAttrs.version}/DockerSandboxes-linux-arm64.tar.gz";
-        hash = "sha256-dZ/ttnmaf62rA5Cs8YSmZGHVQoy9PQh3Ok/AnIjCqZ4=";
-      }
-    else if stdenvNoCC.hostPlatform.system == "aarch64-darwin" then
-      fetchurl {
-        url = "https://github.com/docker/sbx-releases/releases/download/v${finalAttrs.version}/DockerSandboxes-darwin.tar.gz";
-        hash = "sha256-aBh6NbtQ5o2zxuR+d1U1gZpm2bch/J3Y8GZ73DeUBUk=";
-      }
-    else
-      throw "Unsupported host platform ${stdenvNoCC.hostPlatform.system}";
+    let
+      throwPlat = throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
+      p = platformName.${stdenvNoCC.hostPlatform.system} or throwPlat;
+    in
+    fetchurl {
+      url = "https://github.com/docker/sbx-releases/releases/download/v${finalAttrs.version}/DockerSandboxes-${p}.tar.gz";
+      hash = hashes.${stdenvNoCC.hostPlatform.system} or throwPlat;
+    };
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -102,7 +104,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         runHook postInstall
       '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Safe environments for agents";
@@ -114,11 +116,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://docs.docker.com/reference/cli/sbx/";
     changelog = "https://github.com/docker/sbx-releases/releases/tag/v${finalAttrs.version}";
     mainProgram = "sbx";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
+    platforms = builtins.attrNames hashes;
     license = lib.licenses.unfree;
     maintainers = [
       lib.maintainers.skyesoss
diff --git a/pkgs/by-name/do/docker-sbx/update.sh b/pkgs/by-name/do/docker-sbx/update.sh
new file mode 100755
index 000000000000..87dd5694b965
--- /dev/null
+++ b/pkgs/by-name/do/docker-sbx/update.sh
@@ -0,0 +1,59 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash gh gnugrep gnused
+# shellcheck shell=bash
+
+set -euo pipefail
+
+dir="$(CDPATH="" cd "$(dirname "$0")" && pwd)"
+pkg="$dir/package.nix"
+if ! [ -e "$pkg" ]; then
+  echo "Unable to find package.nix"
+  exit 1
+fi
+
+old_vsn="$(grep --only-matching --perl-regexp 'version = "\K[^"]+' "$pkg")"
+
+new_vsn="$(gh api repos/docker/sbx-releases/releases/latest --jq .tag_name | \
+  grep --only-matching --perl-regexp '\d+\.\d+\.\d+')"
+
+if [ "$old_vsn" = "$new_vsn" ]; then
+  echo "No new version available, skipping"
+  exit 0
+fi
+
+echo "docker-sbx: $old_vsn -> $new_vsn"
+
+fetch_arch () {
+  local vsn="$1" plat="$2" url hash
+  url="https://github.com/docker/sbx-releases/releases/download/v${vsn}/DockerSandboxes-${plat}.tar.gz"
+  hash="$(nix-prefetch-url --type sha256 "$url")";
+  nix-hash --to-sri --type sha256 "$hash"
+}
+
+declare -A hashes
+declare -A platNames=(
+  ["linux-amd64"]="x86_64-linux"
+  ["linux-arm64"]="aarch64-linux"
+  ["darwin"]="aarch64-darwin"
+)
+declare -a platforms=(
+  "linux-amd64"
+  "linux-arm64"
+  "darwin"
+)
+
+for plat in "${platforms[@]}"; do
+  hashes[$plat]="$(fetch_arch "$new_vsn" "$plat")"
+done
+
+declare -a sedArgs=(
+  -e 's:version = "'"$old_vsn"'":version = "'"$new_vsn"'":'
+)
+
+for plat in "${platforms[@]}"; do
+  p="${platNames[$plat]}"
+  sedArgs+=(
+    -e '0,/"'"$p"'" = / s:"'"$p"'" = .*;:"'"$p"'" = "'"${hashes[$plat]}"'";:'
+  )
+done
+sed -i "${sedArgs[@]}" "$pkg"
