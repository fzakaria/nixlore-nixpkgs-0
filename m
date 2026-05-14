From: "CodeCorrupt" <tylerhoyt93@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chainctl: init at 0.2.416
Date: Thu, 14 May 2026 02:32:04 +0000
Message-ID: <519985.patch.ed87ed140692@nixpkgs.nixlore.dev>
In-Reply-To: <519985@nixpkgs.nixlore.dev>
References: <519985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519985/commits/ed87ed1406929da3b69d6df4e43c50cb79f22a83
X-GitHub-Login: CodeCorrupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chainctl/package.nix | 89 ++++++++++++++++++++++++++++
 pkgs/by-name/ch/chainctl/update.sh   | 23 +++++++
 2 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/ch/chainctl/package.nix
 create mode 100755 pkgs/by-name/ch/chainctl/update.sh

diff --git a/pkgs/by-name/ch/chainctl/package.nix b/pkgs/by-name/ch/chainctl/package.nix
new file mode 100644
index 000000000000..c48304a46bf4
--- /dev/null
+++ b/pkgs/by-name/ch/chainctl/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installShellFiles,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "chainctl";
+  version = "0.2.416";
+
+  # Upstream installer: https://edu.chainguard.dev/chainguard/chainctl-usage/how-to-install-chainctl/
+  src =
+    finalAttrs.passthru.sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "chainctl: no binary available for ${stdenvNoCC.hostPlatform.system}");
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0755 "$src" "$out/bin/chainctl"
+
+    # chainctl inspects argv[0] and acts as a Docker credential helper when
+    # invoked as "docker-credential-cgr".
+    ln -s chainctl "$out/bin/docker-credential-cgr"
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd chainctl \
+      --bash <($out/bin/chainctl completion bash) \
+      --fish <($out/bin/chainctl completion fish) \
+      --zsh  <($out/bin/chainctl completion zsh)
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgramArg = "version";
+
+  passthru = {
+    sources =
+      let
+        base = "https://dl.enforce.dev/chainctl/${finalAttrs.version}";
+      in
+      {
+        x86_64-linux = fetchurl {
+          url = "${base}/chainctl_linux_x86_64";
+          hash = "sha256-ZrudD1Zw4ca+Vs/Arsnx0N3sgOGkR4Cm9ZSu48eCSnY=";
+        };
+        aarch64-linux = fetchurl {
+          url = "${base}/chainctl_linux_arm64";
+          hash = "sha256-kc9V+5SPt2VYOyePS4Rmpqir7FklYBlTRRI71HW3BjQ=";
+        };
+        x86_64-darwin = fetchurl {
+          url = "${base}/chainctl_darwin_x86_64";
+          hash = "sha256-xbqx84JM6RC1Iae65oiiU4FycbCyNVrBDvDalNeyC7E=";
+        };
+        aarch64-darwin = fetchurl {
+          url = "${base}/chainctl_darwin_arm64";
+          hash = "sha256-9quHYv8WFuvONOG19BusaPIHZuhXREe1jDB7BSBTZ4c=";
+        };
+      };
+
+    updateScript = ./update.sh;
+  };
+
+  meta = {
+    description = "Command-line interface for the Chainguard platform";
+    homepage = "https://www.chainguard.dev/docs/platform/chainctl";
+    downloadPage = "https://www.chainguard.dev/docs/platform/chainctl-usage/how-to-install-chainctl";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ CodeCorrupt ];
+    mainProgram = "chainctl";
+    platforms = lib.attrNames finalAttrs.passthru.sources;
+  };
+})
diff --git a/pkgs/by-name/ch/chainctl/update.sh b/pkgs/by-name/ch/chainctl/update.sh
new file mode 100755
index 000000000000..323844c77e93
--- /dev/null
+++ b/pkgs/by-name/ch/chainctl/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+# shellcheck shell=bash
+
+set -euo pipefail
+
+VERSION="$(curl -fsSL https://dl.enforce.dev/chainctl/latest/metadata.json | jq -r .version)"
+echo "chainctl: latest upstream version is $VERSION"
+
+# --ignore-same-version: after the first iteration the version is already
+# current; subsequent calls only need to refresh the per-platform hash.
+for platform in \
+  x86_64-linux \
+  aarch64-linux \
+  x86_64-darwin \
+  aarch64-darwin; do
+  echo "chainctl: updating $platform"
+  update-source-version chainctl "$VERSION" \
+    --source-key="sources.${platform}" \
+    --ignore-same-version
+done
+
+echo "chainctl: done"
