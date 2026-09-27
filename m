From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bailian-cli: init at 2.1.0
Date: Sun, 27 Sep 2026 13:49:49 +0000
Message-ID: <567502.patch.8e207f1e925f@nixpkgs.nixlore.dev>
In-Reply-To: <567502@nixpkgs.nixlore.dev>
References: <567502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567502/commits/8e207f1e925fa23283a632ff00d287393f057d02
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bailian-cli/manifest.json | 34 ++++++++++++
 pkgs/by-name/ba/bailian-cli/package.nix   | 63 +++++++++++++++++++++++
 pkgs/by-name/ba/bailian-cli/update.sh     | 10 ++++
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/ba/bailian-cli/manifest.json
 create mode 100644 pkgs/by-name/ba/bailian-cli/package.nix
 create mode 100755 pkgs/by-name/ba/bailian-cli/update.sh

diff --git a/pkgs/by-name/ba/bailian-cli/manifest.json b/pkgs/by-name/ba/bailian-cli/manifest.json
new file mode 100644
index 000000000000..f5f91e56ff06
--- /dev/null
+++ b/pkgs/by-name/ba/bailian-cli/manifest.json
@@ -0,0 +1,34 @@
+{
+  "name": "bailian-cli",
+  "channel": "latest",
+  "version": "2.1.0",
+  "releasedAt": "2026-09-28T05:32:28.289Z",
+  "assets": {
+    "darwin-arm64": {
+      "file": "bl-2.1.0-darwin-arm64.zip",
+      "sha256": "f36ad86e868cd25afa4f94fe92eb8bcdf1f23885104d076a3fcc5626ea969dec",
+      "inner": "bl-2.1.0-darwin-arm64",
+      "tar": "bl-2.1.0-darwin-arm64.tar.gz",
+      "tarSha256": "bbbec0afe0315c2f924f26c0e1e1bb31bc0784544790d7e43d6c5b92af1922d7"
+    },
+    "darwin-x64": {
+      "file": "bl-2.1.0-darwin-x64.zip",
+      "sha256": "c6ec74e7914b61067cb88fbb4a936d39ca47c7b57d8d659a048f533f06d6f809",
+      "inner": "bl-2.1.0-darwin-x64",
+      "tar": "bl-2.1.0-darwin-x64.tar.gz",
+      "tarSha256": "074fe9f9dca49724f8f052fceb9af409e21c30b5634c3d4d9936603ccdc89243"
+    },
+    "linux-x64": {
+      "file": "bl-2.1.0-linux-x64.zip",
+      "sha256": "1c9d79471bb9f6c7bc787bc3092c0257a7900c10ac8426a4686bd3f0e8886688",
+      "inner": "bl-2.1.0-linux-x64",
+      "tar": "bl-2.1.0-linux-x64.tar.gz",
+      "tarSha256": "37439b6e850c901dbb5eb1349383ad0e525af7bec42ec0dbaaf295cc92f98a82"
+    },
+    "windows-x64": {
+      "file": "bl-2.1.0-windows-x64.zip",
+      "sha256": "8787a67592466a17a52ba4147fc79db6b813390bdeb9add2d20559b9c0e6d8d7",
+      "inner": "bl-2.1.0-windows-x64.exe"
+    }
+  }
+}
diff --git a/pkgs/by-name/ba/bailian-cli/package.nix b/pkgs/by-name/ba/bailian-cli/package.nix
new file mode 100644
index 000000000000..07e30a3da54e
--- /dev/null
+++ b/pkgs/by-name/ba/bailian-cli/package.nix
@@ -0,0 +1,63 @@
+# NOTE: Use the following command to update the package
+# ```sh
+# nix-shell maintainers/scripts/update.nix --arg commit true --arg predicate '(path: pkg: builtins.elem path [["bailian-cli"]])'
+# ```
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  manifest ? lib.importJSON ./manifest.json,
+}:
+let
+  baseUrl = "https://bailian-wiki.oss-cn-hangzhou.aliyuncs.com/release";
+
+  assetKey =
+    {
+      x86_64-linux = "linux-x64";
+      aarch64-darwin = "darwin-arm64";
+      x86_64-darwin = "darwin-x64";
+    }
+    .${stdenvNoCC.hostPlatform.system};
+
+  asset = manifest.assets.${assetKey};
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bailian-cli";
+  inherit (manifest) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "${baseUrl}/v${finalAttrs.version}/${asset.file}";
+    inherit (asset) sha256;
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D ${asset.inner} $out/bin/bl
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://help.aliyun.com/zh/model-studio/developer-reference/getting-started";
+    description = "Alibaba Cloud Bailian CLI - Command-line tool for Alibaba Cloud Model Studio";
+    license = licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+    ];
+    mainProgram = "bl";
+    maintainers = with lib.maintainers; [ Freed-Wu ];
+  };
+})
diff --git a/pkgs/by-name/ba/bailian-cli/update.sh b/pkgs/by-name/ba/bailian-cli/update.sh
new file mode 100755
index 000000000000..eb25c4fbe77d
--- /dev/null
+++ b/pkgs/by-name/ba/bailian-cli/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix
+#!nix shell --ignore-environment .#cacert .#coreutils .#curl .#bash --command bash
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+# The release manifest lists every published asset together with its checksum,
+# which is what package.nix reads.
+curl -fsSL "https://bailian-wiki.oss-cn-hangzhou.aliyuncs.com/release/manifest.json" --output manifest.json
