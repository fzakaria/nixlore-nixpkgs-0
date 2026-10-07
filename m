From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whisparr: rename to whisparr_2
Date: Wed, 07 Oct 2026 14:30:05 +0000
Message-ID: <571342.patch.8c1c0aafd7a8@nixpkgs.nixlore.dev>
In-Reply-To: <571342@nixpkgs.nixlore.dev>
References: <571342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571342/commits/8c1c0aafd7a8829870889036f1a620a9a11a6568
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 832b0990f63a345b0bf4641449489e6a0df8fe75)
---
 nixos/tests/all-tests.nix              |  4 +-
 pkgs/by-name/wh/whisparr/package.nix   | 96 -------------------------
 pkgs/by-name/wh/whisparr/update.sh     | 55 --------------
 pkgs/by-name/wh/whisparr_2/package.nix | 99 ++++++++++++++++++++++++++
 pkgs/by-name/wh/whisparr_2/update.sh   | 55 ++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 +
 6 files changed, 158 insertions(+), 153 deletions(-)
 delete mode 100644 pkgs/by-name/wh/whisparr/package.nix
 delete mode 100755 pkgs/by-name/wh/whisparr/update.sh
 create mode 100644 pkgs/by-name/wh/whisparr_2/package.nix
 create mode 100755 pkgs/by-name/wh/whisparr_2/update.sh

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 28885070c414..3cd423c9c663 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1824,9 +1824,9 @@ in
   webhook = runTest ./webhook.nix;
   weblate = runTest ./web-apps/weblate.nix;
   wg-access-server = runTest ./wg-access-server.nix;
-  whisparr = runTest {
+  whisparr_2 = runTest {
     imports = [ ./whisparr.nix ];
-    _module.args.getPackage = pkgs: pkgs.whisparr;
+    _module.args.getPackage = pkgs: pkgs.whisparr_2;
   };
   whisparr_3 = runTest {
     imports = [ ./whisparr.nix ];
diff --git a/pkgs/by-name/wh/whisparr/package.nix b/pkgs/by-name/wh/whisparr/package.nix
deleted file mode 100644
index 5fcd3f16b94d..000000000000
--- a/pkgs/by-name/wh/whisparr/package.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-
-  curl,
-  dotnet-runtime,
-  fetchurl,
-  icu,
-  libmediainfo,
-  makeWrapper,
-  mono,
-  openssl,
-  sqlite,
-  zlib,
-
-  nixosTests,
-}:
-
-let
-  os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
-  system = stdenv.hostPlatform.system;
-  arch =
-    {
-      aarch64-darwin = "arm64";
-      aarch64-linux = "arm64";
-      x86_64-darwin = "x64";
-      x86_64-linux = "x64";
-    }
-    ."${system}" or (throw "Unsupported system: ${system}");
-  hash =
-    {
-      arm64-linux-hash = "sha256-hFZ27VAIBDW8c7oP+Nl0rj6T2CRbee8Qxf4CzZJmCL8=";
-      arm64-osx-hash = "sha256-oFqnQnbBGAD4x97FANbY091nJrzHRMewalASwgOul8s=";
-      x64-linux-hash = "sha256-ZRgCJf2GGV1B+QgmYh4OfX7nMfRBdN6pIg5pU6Q/KCQ=";
-      x64-osx-hash = "sha256-H5qLdiL4hEkg5g50zzrv1HdZMc6ji69O5GUrpHWkrdo=";
-    }
-    ."${arch}-${os}-hash";
-in
-stdenv.mkDerivation rec {
-  pname = "whisparr";
-  version = "2.0.0.2151";
-
-  src = fetchurl {
-    name = "${pname}-${arch}-${os}-${version}.tar.gz";
-    url = "https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}";
-    inherit hash;
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  runtimeLibs = lib.makeLibraryPath [
-    curl
-    icu
-    libmediainfo
-    mono
-    openssl
-    sqlite
-    zlib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    rm -rf "Whisparr.Update"
-
-    mkdir -p $out/{bin,share/${pname}-${version}}
-    cp -r * $out/share/${pname}-${version}/
-
-    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Whisparr \
-      --add-flags "$out/share/${pname}-${version}/Whisparr.dll" \
-      --prefix LD_LIBRARY_PATH : ${runtimeLibs}
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    updateScript = ./update.sh;
-    tests.smoke-test = nixosTests.whisparr;
-  };
-
-  meta = {
-    description = "Adult movie collection manager for Usenet and BitTorrent users";
-    homepage = "https://wiki.servarr.com/en/whisparr";
-    changelog = "https://whisparr.servarr.com/v1/update/nightly/changes";
-    license = lib.licenses.gpl3Only;
-    platforms = [
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "x86_64-linux"
-    ];
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    mainProgram = "Whisparr";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/wh/whisparr/update.sh b/pkgs/by-name/wh/whisparr/update.sh
deleted file mode 100755
index 0ef19ea4d8ad..000000000000
--- a/pkgs/by-name/wh/whisparr/update.sh
+++ /dev/null
@@ -1,55 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused jq nix-prefetch
-#shellcheck shell=bash
-
-set -e
-
-dirname="$(dirname "$0")"
-
-updateVersion() {
-  version=$1
-  echo "Updating the version..."
-  sed -i "s#version = \"[0-9.]*\"#version = \"$version\"#" "$dirname/package.nix"
-}
-
-updateHash()
-{
-  version=$1
-  arch=$2
-  os=$3
-
-  system="${arch}-${os}"
-  hashKey="${system}-hash"
-
-  echo "Updating the hash for the \`${system}\` system..."
-  url="https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}"
-  hash=$(nix-prefetch-url --type sha256 --name "whisparr-$system-$version.tar.gz" "$url")
-  sriHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")"
-
-  sed -i "s#$hashKey = \"[a-zA-Z0-9\/+-=]*\"#$hashKey = \"$sriHash\"#" "$dirname/package.nix"
-}
-
-echo "Checking for updates of Whisparr..."
-
-currentVersion=$(nix eval --raw -f "$dirname"/../../../.. whisparr.version)
-echo "Current version: \`$currentVersion\`."
-
-echo "Fetching the latest version..."
-latestVersion=$(
-  curl -s "https://whisparr.servarr.com/v1/update/nightly/changes?runtime=netcore&os=linux" |
-  jq -r .[0].version
-)
-
-if [[ "$currentVersion" == "$latestVersion" ]]; then
-  echo "Whisparr is up-to-date."
-  exit 0
-else
-  echo "New version is available: \`$latestVersion\`."
-fi
-
-updateHash "$latestVersion" arm64 linux
-updateHash "$latestVersion" arm64 osx
-updateHash "$latestVersion" x64 linux
-updateHash "$latestVersion" x64 osx
-
-updateVersion "$latestVersion"
diff --git a/pkgs/by-name/wh/whisparr_2/package.nix b/pkgs/by-name/wh/whisparr_2/package.nix
new file mode 100644
index 000000000000..4d8b17a9e65d
--- /dev/null
+++ b/pkgs/by-name/wh/whisparr_2/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+
+  curl,
+  dotnet-runtime,
+  fetchurl,
+  icu,
+  libmediainfo,
+  makeWrapper,
+  mono,
+  openssl,
+  sqlite,
+  zlib,
+
+  nixosTests,
+}:
+
+let
+  os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
+  system = stdenv.hostPlatform.system;
+  arch =
+    {
+      aarch64-darwin = "arm64";
+      aarch64-linux = "arm64";
+      x86_64-darwin = "x64";
+      x86_64-linux = "x64";
+    }
+    ."${system}" or (throw "Unsupported system: ${system}");
+  hash =
+    {
+      arm64-linux-hash = "sha256-hFZ27VAIBDW8c7oP+Nl0rj6T2CRbee8Qxf4CzZJmCL8=";
+      arm64-osx-hash = "sha256-oFqnQnbBGAD4x97FANbY091nJrzHRMewalASwgOul8s=";
+      x64-linux-hash = "sha256-ZRgCJf2GGV1B+QgmYh4OfX7nMfRBdN6pIg5pU6Q/KCQ=";
+      x64-osx-hash = "sha256-H5qLdiL4hEkg5g50zzrv1HdZMc6ji69O5GUrpHWkrdo=";
+    }
+    ."${arch}-${os}-hash";
+in
+stdenv.mkDerivation rec {
+  pname = "whisparr";
+  version = "2.0.0.2151";
+
+  src = fetchurl {
+    name = "${pname}-${arch}-${os}-${version}.tar.gz";
+    url = "https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}";
+    inherit hash;
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  runtimeLibs = lib.makeLibraryPath [
+    curl
+    icu
+    libmediainfo
+    mono
+    openssl
+    sqlite
+    zlib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    rm -rf "Whisparr.Update"
+
+    mkdir -p $out/{bin,share/${pname}-${version}}
+    cp -r * $out/share/${pname}-${version}/
+
+    makeWrapper "${dotnet-runtime}/bin/dotnet" $out/bin/Whisparr \
+      --add-flags "$out/share/${pname}-${version}/Whisparr.dll" \
+      --prefix LD_LIBRARY_PATH : ${runtimeLibs}
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests = { inherit (nixosTests) whisparr_2; };
+  };
+
+  meta = {
+    description = "Adult video collection manager for Usenet and BitTorrent users";
+    homepage = "https://wiki.servarr.com/en/whisparr";
+    changelog = "https://whisparr.servarr.com/v1/update/nightly/changes";
+    license = lib.licenses.gpl3Only;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "Whisparr";
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/wh/whisparr_2/update.sh b/pkgs/by-name/wh/whisparr_2/update.sh
new file mode 100755
index 000000000000..108e2a286178
--- /dev/null
+++ b/pkgs/by-name/wh/whisparr_2/update.sh
@@ -0,0 +1,55 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnused jq nix-prefetch
+#shellcheck shell=bash
+
+set -e
+
+dirname="$(dirname "$0")"
+
+updateVersion() {
+  version=$1
+  echo "Updating the version..."
+  sed -i "s#version = \"[0-9.]*\"#version = \"$version\"#" "$dirname/package.nix"
+}
+
+updateHash()
+{
+  version=$1
+  arch=$2
+  os=$3
+
+  system="${arch}-${os}"
+  hashKey="${system}-hash"
+
+  echo "Updating the hash for the \`${system}\` system..."
+  url="https://whisparr.servarr.com/v1/update/nightly/updatefile?runtime=netcore&version=${version}&arch=${arch}&os=${os}"
+  hash=$(nix-prefetch-url --type sha256 --name "whisparr-$system-$version.tar.gz" "$url")
+  sriHash="$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$hash")"
+
+  sed -i "s#$hashKey = \"[a-zA-Z0-9\/+-=]*\"#$hashKey = \"$sriHash\"#" "$dirname/package.nix"
+}
+
+echo "Checking for updates of Whisparr..."
+
+currentVersion=$(nix eval --raw -f "$dirname"/../../../.. whisparr_2.version)
+echo "Current version: \`$currentVersion\`."
+
+echo "Fetching the latest version..."
+latestVersion=$(
+  curl -s "https://whisparr.servarr.com/v1/update/nightly/changes?runtime=netcore&os=linux" |
+  jq -r .[0].version
+)
+
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+  echo "Whisparr is up-to-date."
+  exit 0
+else
+  echo "New version is available: \`$latestVersion\`."
+fi
+
+updateHash "$latestVersion" arm64 linux
+updateHash "$latestVersion" arm64 osx
+updateHash "$latestVersion" x64 linux
+updateHash "$latestVersion" x64 osx
+
+updateVersion "$latestVersion"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ee337364fc5..43b0feb2849e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8028,6 +8028,8 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
+  whisparr = whisparr_2;
+
   mkfontdir = mkfontscale;
   xcbproto = xcb-proto;
 
