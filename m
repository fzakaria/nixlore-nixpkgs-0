From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarqube-cli: init at 0.11.0.1439
Date: Fri, 08 May 2026 14:24:47 +0000
Message-ID: <518079.patch.1bd4dc423c88@nixpkgs.nixlore.dev>
In-Reply-To: <518079@nixpkgs.nixlore.dev>
References: <518079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518079/commits/1bd4dc423c881005473eff50f06d0fdea16a2d2d
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Add the SonarQube CLI binary package under pkgs/by-name/so/sonarqube-cli.
- Fetch upstream .exe-suffixed native release artifacts with extensionless local source names and install them as the sonar executable for Linux x86_64, Linux aarch64, and macOS aarch64.
- Enable strictDeps and structured attributes for new-package nixpkgs policy compliance.
- Add an install check, binary source provenance metadata, and a release update script.
---
 pkgs/by-name/so/sonarqube-cli/package.nix | 112 ++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/so/sonarqube-cli/package.nix

diff --git a/pkgs/by-name/so/sonarqube-cli/package.nix b/pkgs/by-name/so/sonarqube-cli/package.nix
new file mode 100644
index 000000000000..02614a9e9726
--- /dev/null
+++ b/pkgs/by-name/so/sonarqube-cli/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  common-updater-scripts,
+  curl,
+  jq,
+  writeShellScript,
+}:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  sources = {
+    "aarch64-darwin" = {
+      os = "macos";
+      platform = "macos-arm64";
+      hash = "sha256-mBwRzk8rvD6X2kJHFp8CJs7Ga/TouU9gKXUsRMIOeFA=";
+    };
+    "aarch64-linux" = {
+      os = "linux";
+      platform = "linux-arm64";
+      hash = "sha256-oU0lLDLyOMhb/odCgSfnrt7OyBrtzyEHztjqG2eUEco=";
+    };
+    "x86_64-linux" = {
+      os = "linux";
+      platform = "linux-x86-64";
+      hash = "sha256-x8EiYc9+X0ZeS/MXCoSgmh4si9zbHST7RvKkrVrYYVs=";
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sonarqube-cli";
+  version = "0.11.0.1439";
+
+  src = finalAttrs.passthru.sources.${system} or (throw "Unsupported platform ${system}");
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ stdenv.cc.cc.lib ];
+
+  dontUnpack = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/sonar
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    export HOME=$TMPDIR
+    export SONARQUBE_CLI_DISABLE_SENTRY=1
+    $out/bin/sonar --help > /dev/null
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    sources = lib.mapAttrs (
+      _: source:
+      fetchurl {
+        name = "sonarqube-cli-${finalAttrs.version}-${source.platform}";
+        # SonarSource publishes native platform binaries with a .exe suffix for all platforms.
+        url = "https://binaries.sonarsource.com/Distribution/sonarqube-cli/${finalAttrs.version}/${source.os}/sonarqube-cli-${finalAttrs.version}-${source.platform}.exe";
+        inherit (source) hash;
+      }
+    ) sources;
+
+    updateScript = writeShellScript "update-sonarqube-cli" ''
+      set -o errexit
+
+      export PATH="${
+        lib.makeBinPath [
+          common-updater-scripts
+          curl
+          jq
+        ]
+      }"
+
+      NEW_VERSION=$(curl --silent https://api.github.com/repos/SonarSource/sonarqube-cli/releases/latest | jq --raw-output '.tag_name')
+      if [[ "${finalAttrs.version}" = "$NEW_VERSION" ]]; then
+        echo "The new version is the same as the old version."
+        exit 0
+      fi
+
+      for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
+        update-source-version sonarqube-cli "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+      done
+    '';
+  };
+
+  meta = {
+    description = "SonarQube CLI binary distribution";
+    homepage = "https://github.com/SonarSource/sonarqube-cli";
+    changelog = "https://github.com/SonarSource/sonarqube-cli/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ steveej ];
+    mainProgram = "sonar";
+    platforms = builtins.attrNames finalAttrs.passthru.sources;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
