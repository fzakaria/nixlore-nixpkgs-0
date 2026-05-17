From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yourkit-java: 2025.9-b175 -> 2025.9.175; refactor; simplify updateScript
Date: Sun, 17 May 2026 11:46:36 +0000
Message-ID: <521230.patch.6bb6d92e9325@nixpkgs.nixlore.dev>
In-Reply-To: <521230@nixpkgs.nixlore.dev>
References: <521230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521230/commits/6bb6d92e932591de3d59828dc2beb70e24570967
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the old version was not available anymore so this also fixes the build
---
 pkgs/by-name/yo/yourkit-java/package.nix | 65 ++++++++++++++----------
 pkgs/by-name/yo/yourkit-java/update.sh   | 54 --------------------
 2 files changed, 37 insertions(+), 82 deletions(-)
 delete mode 100755 pkgs/by-name/yo/yourkit-java/update.sh

diff --git a/pkgs/by-name/yo/yourkit-java/package.nix b/pkgs/by-name/yo/yourkit-java/package.nix
index cfd70a83d272..b4b1fe5561e7 100644
--- a/pkgs/by-name/yo/yourkit-java/package.nix
+++ b/pkgs/by-name/yo/yourkit-java/package.nix
@@ -6,14 +6,11 @@
   imagemagick,
   makeDesktopItem,
   jdk21,
+  writeScript,
 }:
 let
   jre = jdk21;
 
-  vPath = v: lib.elemAt (lib.splitString "-" v) 0;
-
-  version = "2025.9-b175";
-
   arches = {
     aarch64-linux = "arm64";
     x86_64-linux = "x64";
@@ -22,32 +19,16 @@ let
   arch = arches.${stdenvNoCC.targetPlatform.system} or (throw "Unsupported system");
 
   hashes = {
-    arm64 = "sha256-pVgXlyKb3E6twBGnQJeMDR/7RxX7iyxeVaTAbbWtb7c=";
-    x64 = "sha256-srNckPBzl8GjFIlvDwZb6VBhqnVHF+oMnsZcV9Rh76Q=";
-  };
-
-  desktopItem = makeDesktopItem {
-    name = "YourKit Java Profiler";
-    desktopName = "YourKit Java Profiler " + version;
-    type = "Application";
-    exec = "yourkit-java-profiler %f";
-    icon = "yourkit-java-profiler";
-    categories = [
-      "Development"
-      "Java"
-      "Profiling"
-    ];
-    terminal = false;
-    startupWMClass = "YourKit Java Profiler";
+    arm64 = "sha256-pc+Z7dMEhinNtqssTTumn3IKZEolbKlKtckMp4KkX+g=";
+    x64 = "sha256-pc+Z7dMEhinNtqssTTumn3IKZEolbKlKtckMp4KkX+g=";
   };
 in
-stdenvNoCC.mkDerivation {
-  inherit version;
-
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "yourkit-java";
+  version = "2026.3.157";
 
   src = fetchzip {
-    url = "https://download.yourkit.com/yjp/${vPath version}/YourKit-JavaProfiler-${version}-${arch}.zip";
+    url = "https://download.yourkit.com/yjp/${finalAttrs.version}/YourKit-Java-Profiler-${finalAttrs.version}-${arch}.zip";
     hash = hashes.${arch};
   };
 
@@ -58,7 +39,22 @@ stdenvNoCC.mkDerivation {
 
   buildInputs = [ jre ];
 
-  desktopItems = [ desktopItem ];
+  desktopItems = [
+    (makeDesktopItem {
+      name = "YourKit Java Profiler";
+      desktopName = "YourKit Java Profiler " + finalAttrs.version;
+      type = "Application";
+      exec = "yourkit-java-profiler %f";
+      icon = "yourkit-java-profiler";
+      categories = [
+        "Development"
+        "Java"
+        "Profiling"
+      ];
+      terminal = false;
+      startupWMClass = "YourKit Java Profiler";
+    })
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -89,7 +85,20 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = ./update.sh;
+  passthru.updateScript = writeScript "update-${finalAttrs.pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p coreutils curl gnugrep common-updater-scripts nix
+    version="$(curl https://www.yourkit.com/java/profiler/download/ 2>/dev/null |
+      grep -Eo '(Version|Build): ([a-z0-9#.-])+' |
+      cut -d' ' -f2 | tr -d '\n' | tr \# .)"
+
+    update-source-version yourkit-java "$version"
+
+    for system in $(nix-instantiate --eval . -A yourkit-java.meta.platforms --json | jq -r '.[]'); do
+      hash=$(nix-hash --to-sri --type sha256 $(nix-prefetch-url $(nix-instantiate --eval . --system "$system"-A yourkit-java.src.url --raw)))
+      update-source-version yourkit-java $version $hash --system=$system --ignore-same-version
+    done
+  '';
 
   meta = {
     description = "Award winning, fully featured low overhead profiler for Java EE and Java SE platforms";
@@ -101,4 +110,4 @@ stdenvNoCC.mkDerivation {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [ herberteuler ];
   };
-}
+})
diff --git a/pkgs/by-name/yo/yourkit-java/update.sh b/pkgs/by-name/yo/yourkit-java/update.sh
deleted file mode 100755
index 0b95732f6b74..000000000000
--- a/pkgs/by-name/yo/yourkit-java/update.sh
+++ /dev/null
@@ -1,54 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils curl gawk gnused nix-prefetch
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-DRV_BASE=package.nix
-NIX_DRV="$ROOT/$DRV_BASE"
-if [[ ! -f "$NIX_DRV" ]]; then
-  echo "ERROR: cannot find $DRV_BASE in $ROOT"
-  exit 1
-fi
-
-function retrieve_latest_version () {
-    curl https://www.yourkit.com/java/profiler/download/ \
-        | grep -Eo '(Version|Build): ([a-z0-9#.-])+' \
-        | awk '{ print $2 }' \
-        | tr -d '\n' \
-        | sed 's/#/-b/'
-}
-
-function calc_hash () {
-    local version=$1
-    local url=$2
-    nix-prefetch --option extra-experimental-features flakes \
-                 "{ stdenv, fetchzip }:
-stdenv.mkDerivation {
-  pname = \"yourkit-java-binary\";
-  version = \"$version\";
-  src = fetchzip {
-    url = \"$url\";
-  };
-}"
-}
-
-function update_hash () {
-    local arch=$1
-    local version=$2
-    local date=$(echo $version | sed 's/-.*//')
-    local url=https://download.yourkit.com/yjp/$date/YourKit-JavaProfiler-$version-$arch.zip
-    local hash=$(calc_hash $version $url)
-    sed -i -e "s|^.*$arch.*=.*\"sha256-.*$|    $arch = \"$hash\";|" $NIX_DRV
-}
-
-version=$(retrieve_latest_version)
-sed -i -e "s|^.*version.*=.*\".*$|  version = \"$version\";|" $NIX_DRV
-for arch in arm64 x64; do
-    update_hash $arch $version
-done
-
-# Local variables:
-# mode: shell-script
-# eval: (sh-set-shell "bash")
-# End:
