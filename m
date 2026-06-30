From: "Jayadeep Kinavoor Madam" <jayadeep.kinavoormadam@sonarsource.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sonarqube-cli: init at 1.2.0.3278
Date: Tue, 30 Jun 2026 09:20:09 +0000
Message-ID: <536967.patch.b5c58cfdb67f@nixpkgs.nixlore.dev>
In-Reply-To: <536967@nixpkgs.nixlore.dev>
References: <536967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536967/commits/b5c58cfdb67f62ab2d036e35c4eb813829c9fbbb
X-GitHub-Login: jayadeep-km-sonarsource
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/so/sonarqube-cli/package.nix | 95 +++++++++++++++++++++++
 pkgs/by-name/so/sonarqube-cli/update.sh   | 36 +++++++++
 2 files changed, 131 insertions(+)
 create mode 100644 pkgs/by-name/so/sonarqube-cli/package.nix
 create mode 100755 pkgs/by-name/so/sonarqube-cli/update.sh

diff --git a/pkgs/by-name/so/sonarqube-cli/package.nix b/pkgs/by-name/so/sonarqube-cli/package.nix
new file mode 100644
index 000000000000..1674a013300f
--- /dev/null
+++ b/pkgs/by-name/so/sonarqube-cli/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
+  pname = "sonarqube-cli";
+  version = "1.2.0.3278";
+
+  src =
+    let
+      baseUrl = "https://binaries.sonarsource.com/Distribution/sonarqube-cli/${finalAttrs.version}";
+    in
+    {
+      x86_64-linux = fetchurl {
+        url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-x86-64.bin";
+        hash = "sha256-UIdR1ldHKTV7pBWjZxVxMLH7T15ZWdbL0WFw042l+Vc=";
+      };
+      aarch64-linux = fetchurl {
+        url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-arm64.bin";
+        hash = "sha256-w0NbqtRMJ5UGF6plslKCTsATBxP1RAc8SxwnFbi3CFE=";
+      };
+      aarch64-darwin = fetchurl {
+        url = "${baseUrl}/macos/sonarqube-cli-${finalAttrs.version}-macos-arm64.bin";
+        hash = "sha256-ehrq6hMONdZXDj9MjzLenvyb2hhwEIuhGJQCt7p/Ju0=";
+      };
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  strictDeps = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    autoPatchelfHook
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+  ];
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  # The distributed binary is a Bun standalone executable: the application is
+  # appended to the runtime as trailing data that Bun locates from the end of
+  # the file. Stripping rewrites the ELF and discards that payload, leaving the
+  # bare Bun runtime, so stripping must be disabled.
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 $src $out/bin/sonar
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    export HOME=$(mktemp -d)
+    $out/bin/sonar --help 2>&1 | grep -qF "SonarQube CLI"
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Command-line companion for SonarQube Cloud and SonarQube Server";
+    longDescription = ''
+      The SonarQube CLI (sonar) is a command-line companion for SonarQube Cloud
+      and SonarQube Server. It lets you scan for secrets, analyze local changes,
+      query projects and issues, and wire SonarQube into AI coding assistants,
+      all from your terminal.
+    '';
+    homepage = "https://www.sonarsource.com/sonarqube/cli";
+    # The public source is LGPL-3.0-or-later, but the distributed binary bundles
+    # proprietary commercial components (sonar-secrets, sca-scanner-cli), so the
+    # artifact as a whole is unfree.
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      kmjayadeep
+      jayadeep-km-sonarsource
+    ];
+    mainProgram = "sonar";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/so/sonarqube-cli/update.sh b/pkgs/by-name/so/sonarqube-cli/update.sh
new file mode 100755
index 000000000000..06e07c9fdf67
--- /dev/null
+++ b/pkgs/by-name/so/sonarqube-cli/update.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=./. -i bash -p curl coreutils common-updater-scripts nix
+BASEDIR="$(dirname "$0")/../../../.."
+
+set -euo pipefail
+
+# The package is unfree, so evaluating it (to read the current version and the
+# per-system sources) requires unfree to be allowed.
+export NIXPKGS_ALLOW_UNFREE=1
+
+baseUrl="https://binaries.sonarsource.com/Distribution/sonarqube-cli"
+
+latestVersion=$(curl -fsSL "$baseUrl/stable.version" | tr -d '[:space:]')
+currentVersion=$(nix-instantiate --eval -E "with import ${BASEDIR} {}; lib.getVersion sonarqube-cli" | tr -d '"')
+
+echo "latest  version: $latestVersion"
+echo "current version: $currentVersion"
+
+if [[ "$latestVersion" == "$currentVersion" ]]; then
+    echo "package is up-to-date"
+    exit 0
+fi
+
+# "<nix-system> <os-path-segment> <artifact-platform>"
+for i in \
+    "x86_64-linux linux linux-x86-64" \
+    "aarch64-linux linux linux-arm64" \
+    "aarch64-darwin macos macos-arm64"
+do
+    # shellcheck disable=SC2086 # $i is intentionally split into positional args
+    set -- $i
+    prefetch=$(nix-prefetch-url "$baseUrl/$latestVersion/$2/sonarqube-cli-$latestVersion-$3.bin")
+    hash=$(nix-hash --type sha256 --to-sri "$prefetch")
+
+    (cd "$BASEDIR" && update-source-version sonarqube-cli "$latestVersion" "$hash" --system="$1" --ignore-same-version)
+done
