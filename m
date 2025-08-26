From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] styluslabs-write: 2024-10-12 -> 2025-01-10; add update script; refactor
Date: Tue, 26 Aug 2025 22:50:36 +0000
Message-ID: <437318.patch.372dbae6e415@nixpkgs.nixlore.dev>
In-Reply-To: <437318@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318/commits/372dbae6e41553a6ca43ab42c068768e6cf82fe0
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/st/styluslabs-write/package.nix | 49 +++++++++++---------
 pkgs/by-name/st/styluslabs-write/update.sh   | 47 +++++++++++++++++++
 2 files changed, 74 insertions(+), 22 deletions(-)
 create mode 100755 pkgs/by-name/st/styluslabs-write/update.sh

diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
index 8449e563bd33..359b97346eba 100644
--- a/pkgs/by-name/st/styluslabs-write/package.nix
+++ b/pkgs/by-name/st/styluslabs-write/package.nix
@@ -14,25 +14,29 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "styluslabs-write";
-  version = "2024-10-12";
+  version = "2025-01-10";
 
   src = fetchFromGitHub {
     owner = "styluslabs";
     repo = "Write";
-    rev = "b13572e2dd6a87af35cd3edde92c9144a6dd8a2b";
-    hash = "sha256-cL6jU54LTkYu0mLNOgSDgChkDdg7eQaM00hTMas6cTg=";
+    rev = "0924f8fb7b9b211b7309b8324e1aef2950df1c6a";
+    hash = "sha256-aSgBcNRFGSoZlKCAX/uHvByPIkiXYKmBGR4j0k+eabs=";
     fetchSubmodules = true;
-    leaveDotGit = true;
-    # Delete .git folder for better reproducibility
-    # TODO: fix GITCOUNT is always 1 but is not used in Linux Build anyway
+    deepClone = true;
     postFetch = ''
-      cd $out
-      git rev-parse --short HEAD > $out/GITREV
-      git rev-list --count HEAD > $out/GITCOUNT
+      git --git-dir=$out/.git rev-parse --short HEAD > $out/GITREV
+      git --git-dir=$out/.git rev-list --count HEAD > $out/GITCOUNT
       rm -rf $out/.git
     '';
   };
 
+  __structuredAttrs = true;
+
+  postPatch = ''
+    # Fix GCC 14 build due to missing <cstdint> include.
+    sed -e '3i #include <cstdint>' -i usvg/svgnode.h
+  '';
+
   hardeningDisable = [ "format" ];
   makeFlags = [
     "DEBUG=0"
@@ -45,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     )
     pushd syncscribble
   '';
-
   postBuild = ''
     popd
   '';
@@ -53,8 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   nativeBuildInputs = [
-    imagemagick # magick
     pkg-config
+    imagemagick
   ];
 
   buildInputs = [
@@ -67,27 +70,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/{bin,opt}
-    install -m555 -D syncscribble/Release/Write $out/opt/
-    install -m444 -D scribbleres/Intro.svg $out/opt/
-    install -m444 -D scribbleres/fonts/DroidSansFallback.ttf $out/opt/
-    ln -s ${roboto}/share/fonts/truetype/Roboto-Regular.ttf $out/opt/Roboto-Regular.ttf
+    mkdir -p $out/{bin,opt/Write}
+    install -Dm555 syncscribble/Release/Write -t $out/opt/Write
+    install -Dm444 scribbleres/Intro.svg -t $out/opt/Write
+    install -Dm444 scribbleres/fonts/DroidSansFallback.ttf -t $out/opt/Write
+    install -Dm444 ${roboto}/share/fonts/truetype/Roboto-Regular.ttf -t $out/opt/Write
 
-    ln -s ../opt/Write $out/bin/Write
+    ln -s ../opt/Write/Write $out/bin/Write
 
-    for i in 16 24 48 64 96 128 256 512; do
-      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps
-      magick scribbleres/write_512.png -resize ''${i}x''${i} $out/share/icons/hicolor/''${i}x''${i}/apps/styluslabs-write.png
+    for width in 16 32 64 128 256 512; do
+      mkdir -p $out/share/icons/hicolor/''${width}x$width/apps
+      magick scribbleres/write_512.png -resize ''${width}x$width $out/share/icons/hicolor/''${width}x$width/apps/styluslabs-write.png
     done
 
     install -Dm444 scribbleres/linux/Write.desktop -t $out/share/applications
     substituteInPlace $out/share/applications/Write.desktop \
-        --replace-fail 'Exec=/opt/Write/Write' 'Exec=Write' \
-        --replace-fail 'Icon=Write144x144' 'Icon=styluslabs-write'
+      --replace-fail 'Exec=/opt/Write/Write' 'Exec=Write' \
+      --replace-fail 'Icon=Write144x144' 'Icon=styluslabs-write'
   '';
 
   enableParallelBuilding = true;
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     homepage = "https://styluslabs.com/";
     description = "Cross-platform (Windows, Mac, Linux, iOS, Android) application for handwritten notes";
diff --git a/pkgs/by-name/st/styluslabs-write/update.sh b/pkgs/by-name/st/styluslabs-write/update.sh
new file mode 100755
index 000000000000..ad148be66193
--- /dev/null
+++ b/pkgs/by-name/st/styluslabs-write/update.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+PACKAGE=styluslabs-write
+GITHUB_API=https://api.github.com
+
+log() { echo >&2 "$@"; }
+
+package_attr() {
+  nix-instantiate --eval --json --attr "$PACKAGE.$1" | jq -r .
+}
+
+github_api() {
+  local path=$1
+  local token_header=()
+  if [[ -n "${GITHUB_TOKEN:-}" ]]; then
+    token_header=(-H "Authorization: Bearer $GITHUB_TOKEN")
+  fi
+  curl -sSf "${token_header[@]}" "$GITHUB_API$path"
+}
+
+owner=$(package_attr src.owner)
+repo=$(package_attr src.repo)
+old_version=$(package_attr version)
+old_rev=$(package_attr src.rev)
+log "Current version: $old_version ($old_rev)"
+
+latest_release_json=$(github_api "/repos/$owner/$repo/releases/latest")
+tag=$(jq -r '.tag_name' <<<"$latest_release_json")
+if [[ -z "$tag" || "$tag" == "null" ]]; then
+  log "Error: could not find tag_name in GitHub release response."
+  exit 1
+fi
+
+commit_json=$(github_api "/repos/$owner/$repo/commits/$tag")
+new_rev=$(jq -r '.sha' <<<"$commit_json")
+date=$(jq -r '.commit.committer.date' <<<"$commit_json")
+new_version=$(date -u -d "$date" +%Y-%m-%d)
+if [[ "$old_version" == "$new_version" ]]; then
+  log "No update needed (still at $new_version)"
+  exit 0
+fi
+log "Updating to version $new_version ($new_rev)"
+
+update-source-version "$PACKAGE" "$new_version" --rev="$new_rev"
