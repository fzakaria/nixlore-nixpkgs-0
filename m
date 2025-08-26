From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] styluslabs-write-bin: 300 -> 2025-01-10; add update script; refactor
Date: Tue, 26 Aug 2025 22:50:35 +0000
Message-ID: <437318.patch.c474db56e980@nixpkgs.nixlore.dev>
In-Reply-To: <437318@nixpkgs.nixlore.dev>
References: <437318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437318/commits/c474db56e9804ad1fd19c3f17d71c57f4159d07d
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 .../st/styluslabs-write-bin/package.nix       | 96 ++++++++-----------
 .../by-name/st/styluslabs-write-bin/update.sh | 62 ++++++++++++
 2 files changed, 104 insertions(+), 54 deletions(-)
 create mode 100755 pkgs/by-name/st/styluslabs-write-bin/update.sh

diff --git a/pkgs/by-name/st/styluslabs-write-bin/package.nix b/pkgs/by-name/st/styluslabs-write-bin/package.nix
index 5b40a117356d..886bfc61948a 100644
--- a/pkgs/by-name/st/styluslabs-write-bin/package.nix
+++ b/pkgs/by-name/st/styluslabs-write-bin/package.nix
@@ -1,87 +1,75 @@
 {
   stdenv,
   lib,
+  qt5,
   libsForQt5,
-  libglvnd,
+  libGL,
   libx11,
   libxi,
-  fetchurl,
-  makeDesktopItem,
-  copyDesktopItems,
+  fetchzip,
+  autoPatchelfHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation {
   pname = "styluslabs-write-bin";
-  version = "300";
+  version = "2025-01-10";
 
-  src = fetchurl {
-    url = "http://www.styluslabs.com/write/write${finalAttrs.version}.tar.gz";
-    sha256 = "0h1wf3af7jzp3f3l8mlnshi83d7a4v4y8nfqfai4lmskyicqlz7c";
+  src = fetchzip {
+    url = "https://github.com/styluslabs/Write/releases/download/jan-2025/write-latest.tar.gz";
+    hash = "sha256-aaScsqNLjGWm6XRifTey7x3dyYpRCkkjJyU7eHXN5Z4=";
   };
 
-  sourceRoot = ".";
+  strictDeps = true;
+  __structuredAttrs = true;
 
-  dontBuild = true;
-
-  nativeBuildInputs = [ copyDesktopItems ];
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtsvg
+    libGL
+    libx11
+    libxi
+  ];
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "Write";
-      exec = "Write";
-      comment = "A word processor for handwriting";
-      icon = "write_stylus";
-      desktopName = "Write";
-      genericName = "Write";
-      categories = [
-        "Office"
-        "Graphics"
-      ];
-    })
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    autoPatchelfHook
   ];
 
+  # The bundled SDL loads libGL dynamically.
+  runtimeDependencies = [ (lib.getLib libGL) ];
+
+  dontBuild = true;
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp -R Write $out/
-    # symlink the binary to bin/
-    ln -s $out/Write/Write $out/bin/Write
+    mkdir -p $out/{bin,opt/Write}
+    cp * $out/opt/Write
+    ln -s $out/opt/Write/Write -t $out/bin
 
-    mkdir -p $out/share/icons
-    ln -s $out/Write/Write144x144.png $out/share/icons/write_stylus.png
+    mkdir -p $out/share/{applications,pixmaps}
+    ln -s $out/opt/Write/Write.desktop -t $out/share/applications
+    ln -s $out/opt/Write/Write144x144.png $out/share/pixmaps/styluslabs-write.png
+    substituteInPlace $out/opt/Write/Write.desktop \
+      --replace-fail 'Exec=/opt/Write/Write' 'Exec=Write' \
+      --replace-fail 'Icon=Write144x144' 'Icon=styluslabs-write'
 
     runHook postInstall
   '';
 
-  preFixup =
-    let
-      libPath = lib.makeLibraryPath [
-        libsForQt5.qtbase # libQt5PrintSupport.so.5
-        libsForQt5.qtsvg # libQt5Svg.so.5
-        (lib.getLib stdenv.cc.cc) # libstdc++.so.6
-        libglvnd # libGL.so.1
-        libx11 # libX11.so.6
-        libxi # libXi.so.6
-      ];
-    in
-    ''
-      patchelf \
-        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-        --set-rpath "${libPath}" \
-        $out/Write/Write
-    '';
+  passthru.updateScript = ./update.sh;
 
   meta = {
-    homepage = "http://www.styluslabs.com/";
-    description = "Write is a word processor for handwriting";
+    homepage = "https://www.styluslabs.com/";
+    description = "Word processor for handwriting";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       oyren
       lukts30
       atemu
     ];
+    mainProgram = "Write";
   };
-})
+}
diff --git a/pkgs/by-name/st/styluslabs-write-bin/update.sh b/pkgs/by-name/st/styluslabs-write-bin/update.sh
new file mode 100755
index 000000000000..d8ca25c648a6
--- /dev/null
+++ b/pkgs/by-name/st/styluslabs-write-bin/update.sh
@@ -0,0 +1,62 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+PACKAGE=styluslabs-write-bin
+GITHUB_REPO=styluslabs/Write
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
+old_version=$(package_attr version)
+log "Current version: $old_version"
+
+latest_release_json=$(github_api "/repos/$GITHUB_REPO/releases/latest")
+tag=$(jq -r '.tag_name' <<<"$latest_release_json")
+if [[ -z "$tag" || "$tag" == "null" ]]; then
+  log "Error: could not find tag_name in GitHub release response."
+  exit 1
+fi
+
+rev=$(github_api "/repos/$GITHUB_REPO/git/ref/tags/$tag" | jq -r '.object.sha')
+if [[ -z "$rev" || "$rev" == "null" ]]; then
+  log "Error: could not find object.sha for tag $tag."
+  exit 1
+fi
+
+commit_json=$(github_api "/repos/$GITHUB_REPO/git/commits/$rev")
+date=$(jq -r '.commit.author.date // .author.date' <<<"$commit_json")
+if [[ -z "$date" || "$date" == "null" ]]; then
+  log "Error: could not find commit date."
+  exit 1
+fi
+new_version=$(date -u -d "$date" +%Y-%m-%d)
+if [[ "$old_version" == "$new_version" ]]; then
+  log "No update needed (still at $new_version)"
+  exit 0
+fi
+
+new_url=$(jq -r '.assets[]?.browser_download_url | select(endswith(".tar.gz"))' <<<"$latest_release_json" | head -n1)
+if [[ -z "$new_url" || "$new_url" == "null" ]]; then
+  log "Error: no .tar.gz asset found in release $tag"
+  exit 1
+fi
+
+log "Latest version: $new_version (tag $tag)"
+log "Source URL: $new_url"
+
+update-source-version "$PACKAGE" "$new_version" "" "$new_url"
