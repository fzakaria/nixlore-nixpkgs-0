From: "unreasonable0ne" <unreasonable0ne@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grok-build: init at 0.1.210
Date: Sat, 27 Jun 2026 18:14:13 +0000
Message-ID: <536087.patch.a7279f9f3041@nixpkgs.nixlore.dev>
In-Reply-To: <536087@nixpkgs.nixlore.dev>
References: <536087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536087/commits/a7279f9f304187d1399e4fc02313344d376f04fb
X-GitHub-Login: unreasonable0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude (Anthropic, claude-opus-4-8)
---
 pkgs/by-name/gr/grok-build/package.nix | 73 ++++++++++++++++++++++++++
 pkgs/by-name/gr/grok-build/update.sh   |  7 +++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/gr/grok-build/package.nix
 create mode 100755 pkgs/by-name/gr/grok-build/update.sh

diff --git a/pkgs/by-name/gr/grok-build/package.nix b/pkgs/by-name/gr/grok-build/package.nix
new file mode 100644
index 000000000000..b166802010e2
--- /dev/null
+++ b/pkgs/by-name/gr/grok-build/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+let
+  version = "0.1.210"; # = contents of .../cli/stable
+  base = "https://storage.googleapis.com/grok-build-public-artifacts/cli";
+
+  # upstream publishes no x86_64-darwin artifact
+  sources = {
+    x86_64-linux = {
+      url = "${base}/grok-${version}-linux-x86_64";
+      hash = "sha256-IowYyhIcRXfB1G/qne1DiCAs0B2MKz0zG1E3RPoGx5k=";
+    };
+    aarch64-linux = {
+      url = "${base}/grok-${version}-linux-aarch64";
+      hash = "sha256-zskTsNseNf8XGV4u6MVhPhUITkj4bdK6Jxn23sb2+8I=";
+    };
+    aarch64-darwin = {
+      url = "${base}/grok-${version}-macos-aarch64";
+      hash = "sha256-uQZgdxkLqdZfWGf+LOzVy2pH4toDVVroQb+iMqhWiUQ=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "grok-build: unsupported platform ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "grok-build";
+  inherit version;
+
+  src = fetchurl { inherit (source) url hash; };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 $src $out/bin/grok
+    ln -s grok $out/bin/agent
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "xAI's agentic coding CLI (Grok Build)";
+    homepage = "https://x.ai/cli";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "grok";
+    maintainers = with lib.maintainers; [ unreasonable0ne ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/gr/grok-build/update.sh b/pkgs/by-name/gr/grok-build/update.sh
new file mode 100755
index 000000000000..1c54894a81e0
--- /dev/null
+++ b/pkgs/by-name/gr/grok-build/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+set -euo pipefail
+latest=$(curl -fsSL "https://storage.googleapis.com/grok-build-public-artifacts/cli/stable")
+update-source-version grok-build "$latest" \
+  --source-key=src \
+  --ignore-same-version
