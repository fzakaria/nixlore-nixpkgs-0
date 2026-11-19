From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: split update script with update-script-combinators
Date: Thu, 19 Nov 2026 13:06:23 +0000
Message-ID: <590460.patch.54558f21e886@nixpkgs.nixlore.dev>
In-Reply-To: <590460@nixpkgs.nixlore.dev>
References: <590460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590460/commits/54558f21e8862ce7ce9fde9aadd7c94c1fc3fd4d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/su/sunshine/package.nix | 14 ++++-
 pkgs/by-name/su/sunshine/updater.sh  | 92 ++++++----------------------
 2 files changed, 33 insertions(+), 73 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 9f090bdb6c38..67509a9491c8 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -8,6 +8,8 @@
   makeWrapper,
   buildNpmPackage,
   nixosTests,
+  nix-update-script,
+  _experimental-update-script-combinators,
   cmake,
   avahi,
   libevdev,
@@ -314,8 +316,18 @@ stdenv'.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = lib.optionals isLinux [ udevCheckHook ];
 
   passthru = {
+    inherit ffmpegPrebuilt;
     tests = { inherit (nixosTests) sunshine; };
-    updateScript = ./updater.sh;
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [
+          "--use-github-releases"
+          "--subpackage"
+          "ui"
+        ];
+      })
+      ./updater.sh
+    ];
   };
 
   meta = {
diff --git a/pkgs/by-name/su/sunshine/updater.sh b/pkgs/by-name/su/sunshine/updater.sh
index fffa494eb920..f60eeb49010f 100755
--- a/pkgs/by-name/su/sunshine/updater.sh
+++ b/pkgs/by-name/su/sunshine/updater.sh
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -i bash -p gnugrep gnused coreutils curl jq nix-update nix-prefetch-git
+#! nix-shell -i bash -p gnugrep gnused coreutils curl jq
 # shellcheck shell=bash
 
 set -euo pipefail
@@ -17,53 +17,9 @@ api() {
     curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --location "$@"
 }
 
-log "Querying latest Sunshine release from GitHub"
-version=$(api https://api.github.com/repos/LizardByte/Sunshine/releases/latest | jq --raw-output .tag_name | grep -oP "^v\K.*")
-log "Latest version: $version"
+version=$(nix-instantiate --eval --raw -A sunshine.version)
+log "Sunshine version: $version"
 
-if [[ "${UPDATE_NIX_OLD_VERSION:-}" == "$version" ]]; then
-    log "Already up to date!"
-    exit 0
-fi
-
-log "Updating sunshine version (src hash refreshed separately, see below)"
-# --no-src: nix-update can't fetch submodules, so we refresh the src hash
-# ourselves via nix-prefetch-git below.
-nix-update sunshine --version "$version" --no-src
-
-log "Prefetching sunshine src with submodules (this can take several minutes)"
-# nix-prefetch-git outputs SRI under .hash on recent versions. The submodule
-# tree NAR-hashes identically on Linux and Darwin, so one hash serves both.
-src_hash=$(nix-prefetch-git \
-    --quiet \
-    --fetch-submodules \
-    --url "https://github.com/LizardByte/Sunshine" \
-    --rev "v$version" \
-    | jq --raw-output .hash)
-
-if [[ -z "$src_hash" || "$src_hash" == "null" ]]; then
-    echo "ERROR: failed to prefetch sunshine src hash" >&2
-    exit 1
-fi
-log "src hash: $src_hash"
-
-log "Patching src hash in $package_nix"
-# The src fetchFromGitHub is the only one with fetchSubmodules; anchor on it so
-# we don't touch the ffmpeg or npmDepsHash entries. sed -z spans newlines.
-sed -i -zE "s#hash = \"sha256-[A-Za-z0-9+/=]+\";(\\s*fetchSubmodules = true;)#hash = \"$src_hash\";\\1#" "$package_nix"
-
-if ! grep -q "$src_hash" "$package_nix"; then
-    echo "ERROR: failed to write src hash into $package_nix" >&2
-    exit 1
-fi
-
-log "Refreshing sunshine.ui npmDepsHash"
-nix-update sunshine --version=skip --no-src --subpackage ui
-
-# Update the LizardByte/build-deps tag and pinned ffmpeg tarball hashes.
-# Sunshine pins build-deps via a git submodule at third-party/build-deps; the
-# tag we need is whichever build-deps release tag points at that submodule's
-# commit.
 log "Resolving LizardByte/build-deps submodule commit and tag"
 build_deps_sha=$(api "https://api.github.com/repos/LizardByte/Sunshine/contents/third-party?ref=v$version" \
     | jq --raw-output '.[] | select(.name=="build-deps") | .sha')
@@ -78,43 +34,35 @@ if [[ -z "$build_deps_tag" ]]; then
 fi
 log "build-deps tag: $build_deps_tag"
 
-# Compute the SRI hash of a `fetchzip` (default stripRoot=true) for a URL.
-# `nix-prefetch-url --unpack` produces the same NAR hash AND caches by URL
-# (whereas the empty-hash + fetchzip trick re-downloads every invocation).
+current_build_deps_tag=$(grep -oP 'buildDepsTag = "\K[^"]+' "$package_nix")
+if [[ "$build_deps_tag" == "$current_build_deps_tag" ]]; then
+    log "build-deps already at $build_deps_tag, nothing to do"
+    exit 0
+fi
+
 prefetch_unpacked_sri() {
     local raw
     raw=$(nix-prefetch-url --unpack --type sha256 "$1")
     nix-hash --type sha256 --to-sri "$raw"
 }
 
-ffmpeg_url() {
-    echo "https://github.com/LizardByte/build-deps/releases/download/$build_deps_tag/$1-ffmpeg.tar.gz"
-}
-
-# Map nix system → upstream tarball arch token. Keep this in sync with the
-# `ffmpegArch` attrset in package.nix.
-declare -A ffmpeg_arch=(
-    [x86_64-linux]=Linux-x86_64
-    [aarch64-linux]=Linux-aarch64
-    [aarch64-darwin]=Darwin-arm64
-)
+mapfile -t systems < <(nix-instantiate --eval --strict --json -A sunshine.meta.platforms | jq --raw-output '.[]')
 
-declare -A ffmpeg_hash
-for system in "${!ffmpeg_arch[@]}"; do
-    log "Prefetching ffmpeg tarball for $system (${ffmpeg_arch[$system]})"
-    h=$(prefetch_unpacked_sri "$(ffmpeg_url "${ffmpeg_arch[$system]}")")
-    if [[ -z "$h" ]]; then
+sed_args=(-e "s|\"$current_build_deps_tag\"|\"$build_deps_tag\"|")
+for system in "${systems[@]}"; do
+    old_url=$(nix-instantiate --eval --raw --argstr system "$system" -A sunshine.ffmpegPrebuilt.url)
+    old_hash=$(nix-instantiate --eval --raw --argstr system "$system" -A sunshine.ffmpegPrebuilt.outputHash)
+    url=${old_url//"$current_build_deps_tag"/"$build_deps_tag"}
+    log "Prefetching $url"
+    new_hash=$(prefetch_unpacked_sri "$url")
+    if [[ -z "$new_hash" ]]; then
         echo "ERROR: failed to prefetch ffmpeg tarball for $system" >&2
         exit 1
     fi
-    log "  $system -> $h"
-    ffmpeg_hash[$system]=$h
+    log "  $system -> $new_hash"
+    sed_args+=(-e "s|\"$old_hash\"|\"$new_hash\"|")
 done
 
 log "Patching $package_nix"
-sed_args=(-E -e "s#buildDepsTag = \"v[^\"]*\";#buildDepsTag = \"$build_deps_tag\";#")
-for system in "${!ffmpeg_hash[@]}"; do
-    sed_args+=(-e "s#$system = (lib\\.fakeHash|\"sha256-[A-Za-z0-9+/=]+\");#$system = \"${ffmpeg_hash[$system]}\";#")
-done
 sed -i "${sed_args[@]}" "$package_nix"
 log "Done."
