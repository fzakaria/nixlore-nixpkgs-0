From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coderabbit-cli: init at 0.9.6
Date: Tue, 20 Oct 2026 20:41:01 +0000
Message-ID: <576538.patch.4f80536832de@nixpkgs.nixlore.dev>
In-Reply-To: <576538@nixpkgs.nixlore.dev>
References: <576538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576538/commits/4f80536832de12500d5559ac0699666344299905
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coderabbit-cli/package.nix | 104 +++++++++++++++++++++
 pkgs/by-name/co/coderabbit-cli/update.sh   |  28 ++++++
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/co/coderabbit-cli/package.nix
 create mode 100755 pkgs/by-name/co/coderabbit-cli/update.sh

diff --git a/pkgs/by-name/co/coderabbit-cli/package.nix b/pkgs/by-name/co/coderabbit-cli/package.nix
new file mode 100644
index 000000000000..5e9a825c8545
--- /dev/null
+++ b/pkgs/by-name/co/coderabbit-cli/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  autoPatchelfHook,
+  installShellFiles,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+let
+  stdenv = stdenvNoCC;
+
+  sources = {
+    aarch64-darwin = {
+      platform = "darwin-arm64";
+      hash = "sha256-XmRgk7iWhTI0G+SRjjRGdbT6deAbojAsx9rSJS7tGOA=";
+    };
+    x86_64-darwin = {
+      platform = "darwin-x64";
+      hash = "sha256-3UuCMgFFvtOhul+E/zJ2fK0zxWUisex7YjjFfkAGBs0=";
+    };
+    aarch64-linux = {
+      platform = "linux-arm64";
+      hash = "sha256-OeelKnuIeYBRwIMwGcnP5I4DemXNu+mcW3paqpEqFE4=";
+    };
+    x86_64-linux = {
+      platform = "linux-x64";
+      hash = "sha256-7BVPV19XzW3TAJk4B3Im87gyoGBq1OdOJKgVJ2LWQko=";
+    };
+  };
+
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "coderabbit-cli: unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coderabbit-cli";
+  version = "0.9.6";
+
+  src = fetchurl {
+    url = "https://cli.coderabbit.ai/releases/${finalAttrs.version}/coderabbit-${source.platform}.zip";
+    inherit (source) hash;
+  };
+
+  # The archive holds a lone binary rather than a directory
+  unpackCmd = "unzip $curSrc -d source";
+
+  dontBuild = true;
+  # Stripping removes the embedded application and leaves only the Bun runtime
+  dontStrip = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    unzip
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 coderabbit $out/bin/coderabbit
+    ln -s coderabbit $out/bin/cr
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # The binary must be patched before it can generate completions, but autoPatchelfHook only
+    # runs during the fixup phase
+    ${lib.optionalString stdenv.hostPlatform.isElf "autoPatchelf $out"}
+
+    export HOME=$(mktemp -d)
+    installShellCompletion --cmd coderabbit \
+      --bash <($out/bin/coderabbit completion bash) \
+      --fish <($out/bin/coderabbit completion fish) \
+      --zsh <($out/bin/coderabbit completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "CodeRabbit CLI for AI code reviews of local changes";
+    homepage = "https://www.coderabbit.ai/cli";
+    downloadPage = "https://docs.coderabbit.ai/cli";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = builtins.attrNames sources;
+    maintainers = with lib.maintainers; [ lucperkins ];
+    mainProgram = "coderabbit";
+  };
+})
diff --git a/pkgs/by-name/co/coderabbit-cli/update.sh b/pkgs/by-name/co/coderabbit-cli/update.sh
new file mode 100755
index 000000000000..c8605f977d64
--- /dev/null
+++ b/pkgs/by-name/co/coderabbit-cli/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gawk gnused nix
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+baseUrl="https://cli.coderabbit.ai/releases"
+platforms=(darwin-arm64 darwin-x64 linux-arm64 linux-x64)
+
+version=$(curl -fsSL "$baseUrl/latest/VERSION")
+checksums=$(curl -fsSL "$baseUrl/$version/SHA256SUMS")
+
+# Resolve every hash before touching package.nix so a partial release can't leave it half-updated
+declare -A hashes
+for platform in "${platforms[@]}"; do
+  hex=$(awk -v name="./coderabbit-$platform.zip" '$2 == name { print $1 }' <<<"$checksums")
+  if [[ ! "$hex" =~ ^[0-9a-f]{64}$ ]]; then
+    echo "error: no valid SHA-256 for coderabbit-$platform.zip in $version SHA256SUMS" >&2
+    exit 1
+  fi
+  hashes[$platform]=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hex")
+done
+
+sed -i "s|version = \".*\";|version = \"$version\";|" package.nix
+for platform in "${platforms[@]}"; do
+  sed -i "/platform = \"$platform\";/{n;s|hash = \".*\";|hash = \"${hashes[$platform]}\";|}" package.nix
+done
