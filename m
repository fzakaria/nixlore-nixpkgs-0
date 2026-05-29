From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codexbar-cli: init at 0.31.0
Date: Fri, 29 May 2026 19:44:33 +0000
Message-ID: <525686.patch.f6e7c4a35695@nixpkgs.nixlore.dev>
In-Reply-To: <525686@nixpkgs.nixlore.dev>
References: <525686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525686/commits/f6e7c4a3569596bd22123238de211abefca8529e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Show usage stats for OpenAI Codex and Claude Code from the command line.
Packages the upstream prebuilt CLI (Swift) via autoPatchelfHook.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/by-name/co/codexbar-cli/package.nix | 92 ++++++++++++++++++++++++
 pkgs/by-name/co/codexbar-cli/update.sh   | 22 ++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/by-name/co/codexbar-cli/package.nix
 create mode 100755 pkgs/by-name/co/codexbar-cli/update.sh

diff --git a/pkgs/by-name/co/codexbar-cli/package.nix b/pkgs/by-name/co/codexbar-cli/package.nix
new file mode 100644
index 000000000000..c177ef80bfb9
--- /dev/null
+++ b/pkgs/by-name/co/codexbar-cli/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  versionCheckHook,
+  curl,
+  sqlite,
+}:
+
+let
+  platforms = {
+    x86_64-linux = "linux-x86_64";
+    aarch64-linux = "linux-aarch64";
+    x86_64-darwin = "macos-x86_64";
+    aarch64-darwin = "macos-arm64";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "codexbar-cli";
+  version = "0.31.0";
+
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "codexbar-cli: unsupported platform ${stdenvNoCC.hostPlatform.system}");
+
+  # Tarball has no top-level directory.
+  sourceRoot = ".";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  # Swift runtime is statically linked; these are the only dynamic deps.
+  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
+    curl
+    sqlite
+    (lib.getLib stdenv.cc.cc) # libstdc++.so.6, libgcc_s.so.1
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # The binary locates VERSION relative to argv[0], so it must keep VERSION
+    # alongside it and be invoked by absolute path. makeWrapper's default exec
+    # sets argv[0] to the target's absolute path, satisfying both.
+    install -Dm755 CodexBarCLI $out/libexec/codexbar-cli/codexbar
+    install -Dm644 VERSION $out/libexec/codexbar-cli/VERSION
+
+    makeWrapper $out/libexec/codexbar-cli/codexbar $out/bin/codexbar
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru = {
+    sources = lib.mapAttrs (
+      system: suffix:
+      fetchurl {
+        url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBarCLI-v${finalAttrs.version}-${suffix}.tar.gz";
+        hash =
+          {
+            x86_64-linux = "sha256-caaM9r6eE9tGsOv5dkR3XX9hzotOu65cH7lBUPDHTyY=";
+            aarch64-linux = "sha256-mVeN+84CD26FAD37fFJuoKWNiYQ99W8J7ZdmgldLceg=";
+            x86_64-darwin = "sha256-otzbCE8upcsgCzZ3rhC5ZmMRbtcl6AM3C/ZbBtNS0NQ=";
+            aarch64-darwin = "sha256-SveEqwP1k0tEHS4CPFkGqbip+ul+jfADZiFFMx6lMqA=";
+          }
+          .${system};
+      }
+    ) platforms;
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Show usage stats for OpenAI Codex and Claude Code from the command line";
+    homepage = "https://github.com/steipete/CodexBar";
+    changelog = "https://github.com/steipete/CodexBar/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "codexbar";
+    maintainers = with lib.maintainers; [ qweered ];
+    platforms = builtins.attrNames platforms;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/co/codexbar-cli/update.sh b/pkgs/by-name/co/codexbar-cli/update.sh
new file mode 100755
index 000000000000..a49fe7011027
--- /dev/null
+++ b/pkgs/by-name/co/codexbar-cli/update.sh
@@ -0,0 +1,22 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -euo pipefail
+
+# releases/latest skips the -beta prereleases that upstream also publishes.
+version=$(curl -fsSL https://api.github.com/repos/steipete/CodexBar/releases/latest \
+  | jq -r '.tag_name | ltrimstr("v")')
+
+cd "$(dirname "${BASH_SOURCE[0]}")/../../../.."
+
+for system in \
+  x86_64-linux \
+  aarch64-linux \
+  x86_64-darwin \
+  aarch64-darwin
+do
+  update-source-version codexbar-cli "$version" \
+    --source-key="sources.$system" \
+    --ignore-same-version \
+    --ignore-same-hash
+done
