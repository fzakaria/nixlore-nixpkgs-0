From: "aaravrav" <37036762+aaravrav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiautomator2: init at 3.7.0
Date: Tue, 29 Sep 2026 10:24:54 +0000
Message-ID: <568206.patch.bc8b1807bc5a@nixpkgs.nixlore.dev>
In-Reply-To: <568206@nixpkgs.nixlore.dev>
References: <568206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568206/commits/bc8b1807bc5ab061b0ab69639f1d4182d0e7f515
X-GitHub-Login: aaravrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/uiautomator2/default.nix   | 113 ++++++++++++++++++
 .../python-modules/uiautomator2/sources.json  |  12 ++
 .../python-modules/uiautomator2/update.sh     |  43 +++++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 170 insertions(+)
 create mode 100644 pkgs/development/python-modules/uiautomator2/default.nix
 create mode 100644 pkgs/development/python-modules/uiautomator2/sources.json
 create mode 100644 pkgs/development/python-modules/uiautomator2/update.sh

diff --git a/pkgs/development/python-modules/uiautomator2/default.nix b/pkgs/development/python-modules/uiautomator2/default.nix
new file mode 100644
index 000000000000..41ef97877f06
--- /dev/null
+++ b/pkgs/development/python-modules/uiautomator2/default.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchurl,
+  poetry-core,
+  poetry-dynamic-versioning,
+  adbutils,
+  click,
+  lxml,
+  pillow,
+  requests,
+  retry2,
+  pytestCheckHook,
+  writeShellApplication,
+  curl,
+  buildPackages,
+  nix,
+  coreutils,
+  gnused,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+in
+buildPythonPackage (finalAttrs: {
+  pname = "uiautomator2";
+  inherit (sources) version;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "openatx";
+    repo = "uiautomator2";
+    tag = finalAttrs.version;
+    hash = sources.sourceHash;
+  };
+
+  # uiautomator2 installs these helpers on the phone
+  serverJar = fetchurl {
+    url = "https://github.com/openatx/android-uiautomator-server-jar/releases/download/${sources.serverJar.version}/u2.jar";
+    hash = sources.serverJar.hash;
+  };
+  serverApk = fetchurl {
+    url = "https://github.com/openatx/android-uiautomator-server/releases/download/${sources.serverApk.version}/app-uiautomator.apk";
+    hash = sources.serverApk.hash;
+  };
+
+  postPatch = ''
+    # verify that the jar and apk versions match
+    grep -Fx 'JAR_VERSION="${sources.serverJar.version}"' uiautomator2/assets/sync.sh
+    grep -Fx "__apk_version__ = '${sources.serverApk.version}'" uiautomator2/version.py
+    cp "$serverJar" uiautomator2/assets/u2.jar
+    cp "$serverApk" uiautomator2/assets/app-uiautomator.apk
+  '';
+
+  build-system = [
+    poetry-core
+    poetry-dynamic-versioning
+  ];
+
+  env.POETRY_DYNAMIC_VERSIONING_BYPASS = finalAttrs.version;
+
+  dependencies = [
+    adbutils
+    click
+    lxml
+    pillow
+    requests
+    retry2
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # skip mobile_tests and demo_tests because they require a connected android device
+  enabledTestPaths = [ "tests" ];
+
+  disabledTests = [
+    # this test expects exit 0 when no command is given, but the packaged
+    # version of Click returns exit 2
+    "test_missing_command_shows_help"
+  ];
+
+  pythonImportsCheck = [ "uiautomator2" ];
+
+  passthru.updateScript = [
+    (lib.getExe (writeShellApplication {
+      name = "update-uiautomator2";
+      runtimeInputs = [
+        curl
+        buildPackages.jq
+        nix
+        coreutils
+        gnused
+      ];
+      text = builtins.readFile ./update.sh;
+    }))
+    (toString ./sources.json)
+  ];
+
+  meta = {
+    description = "Uiautomator for android device";
+    homepage = "https://github.com/openatx/uiautomator2";
+    changelog = "https://github.com/openatx/uiautomator2/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+    maintainers = with lib.maintainers; [ aaravrav ];
+    mainProgram = "uiautomator2";
+  };
+})
diff --git a/pkgs/development/python-modules/uiautomator2/sources.json b/pkgs/development/python-modules/uiautomator2/sources.json
new file mode 100644
index 000000000000..1b5b34bf6780
--- /dev/null
+++ b/pkgs/development/python-modules/uiautomator2/sources.json
@@ -0,0 +1,12 @@
+{
+  "version": "3.7.0",
+  "sourceHash": "sha256-K9sOcVBMDwdF6aO5MkziLshDW+/Pm03ykzvDMDUsKkk=",
+  "serverJar": {
+    "version": "0.4.0",
+    "hash": "sha256-C3ToPFX0Q1Oan3b1zgI6UUZrdksRAOQJeolwU/38DrY="
+  },
+  "serverApk": {
+    "version": "2.4.0",
+    "hash": "sha256-b4VZRwCtlt6J0BKzdnBJwsaYhRC2izG0Od0qbdk6MMk="
+  }
+}
diff --git a/pkgs/development/python-modules/uiautomator2/update.sh b/pkgs/development/python-modules/uiautomator2/update.sh
new file mode 100644
index 000000000000..6de3395c9573
--- /dev/null
+++ b/pkgs/development/python-modules/uiautomator2/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env bash
+set -euo pipefail
+
+sourcesFile=$1
+version=${2:-$(curl --disable --fail --silent --show-error --retry 3 \
+  https://api.github.com/repos/openatx/uiautomator2/releases/latest | jq -er .tag_name)}
+
+checkVersion() {
+  if [[ ! $1 =~ ^[0-9]+(\.[0-9]+)+$ ]]; then
+    echo "Unexpected or missing upstream version: $1" >&2
+    exit 1
+  fi
+}
+
+toSri() {
+  nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$1"
+}
+
+checkVersion "$version"
+sourceInfo=$(nix-prefetch-url --unpack --print-path \
+  "https://github.com/openatx/uiautomator2/archive/refs/tags/$version.tar.gz")
+sourceHash=$(toSri "$(head -n1 <<< "$sourceInfo")")
+sourcePath=$(tail -n1 <<< "$sourceInfo")
+
+jarVersion=$(sed -nE 's/^JAR_VERSION="([0-9.]+)"$/\1/p' "$sourcePath/uiautomator2/assets/sync.sh")
+apkVersion=$(sed -nE "s/^__apk_version__ = ['\"]([0-9.]+)['\"]$/\\1/p" "$sourcePath/uiautomator2/version.py")
+checkVersion "$jarVersion"
+checkVersion "$apkVersion"
+jarHash=$(nix-prefetch-url "https://github.com/openatx/android-uiautomator-server-jar/releases/download/$jarVersion/u2.jar")
+apkHash=$(nix-prefetch-url "https://github.com/openatx/android-uiautomator-server/releases/download/$apkVersion/app-uiautomator.apk")
+jarHash=$(toSri "$jarHash")
+apkHash=$(toSri "$apkHash")
+
+temporary=$(mktemp "${sourcesFile}.XXXXXX")
+trap 'rm -f "$temporary"' EXIT
+jq -n --arg version "$version" --arg sourceHash "$sourceHash" \
+  --arg jarVersion "$jarVersion" --arg jarHash "$jarHash" \
+  --arg apkVersion "$apkVersion" --arg apkHash "$apkHash" \
+  '{version: $version, sourceHash: $sourceHash,
+    serverJar: {version: $jarVersion, hash: $jarHash},
+    serverApk: {version: $apkVersion, hash: $apkHash}}' > "$temporary"
+chmod --reference="$sourcesFile" "$temporary"
+mv "$temporary" "$sourcesFile"
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 29960a47fe05..0810f4fc558e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21852,6 +21852,8 @@ self: super: with self; {
 
   uhooapi = callPackage ../development/python-modules/uhooapi { };
 
+  uiautomator2 = callPackage ../development/python-modules/uiautomator2 { };
+
   uiprotect = callPackage ../development/python-modules/uiprotect { };
 
   ujson = callPackage ../development/python-modules/ujson { };
