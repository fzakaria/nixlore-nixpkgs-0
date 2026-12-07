From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nebius: init at 0.12.316
Date: Mon, 07 Dec 2026 15:12:24 +0000
Message-ID: <598798.patch.41373a9cee09@nixpkgs.nixlore.dev>
In-Reply-To: <598798@nixpkgs.nixlore.dev>
References: <598798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598798/commits/41373a9cee097405ba91ed4dbd9df8878986e597
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jennifer Zhou <jennifer@jezh.me>
Assisted-by: Antigravity (Gemini 4)
---
 pkgs/by-name/ne/nebius/package.nix | 87 ++++++++++++++++++++++++++++++
 pkgs/by-name/ne/nebius/update.sh   | 28 ++++++++++
 2 files changed, 115 insertions(+)
 create mode 100644 pkgs/by-name/ne/nebius/package.nix
 create mode 100755 pkgs/by-name/ne/nebius/update.sh

diff --git a/pkgs/by-name/ne/nebius/package.nix b/pkgs/by-name/ne/nebius/package.nix
new file mode 100644
index 000000000000..725cdc6ba79d
--- /dev/null
+++ b/pkgs/by-name/ne/nebius/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installShellFiles,
+  buildPackages,
+  withShellCompletions ? stdenvNoCC.hostPlatform.emulatorAvailable buildPackages,
+  # tests
+  testers,
+}:
+let
+  version = "0.12.316";
+
+  sources = {
+    x86_64-linux = {
+      url = "https://artifacts.nebius.cloud/cli/release/${version}/linux/x86_64/nebius";
+      hash = "sha256-R3heKW+EUb0S+3rZvqknNLwsk9+F+iAaDTQG8z93iGc=";
+    };
+    aarch64-linux = {
+      url = "https://artifacts.nebius.cloud/cli/release/${version}/linux/arm64/nebius";
+      hash = "sha256-Rn53CoHlpBR5HxT0mWjcvmR2/CF+fAHJYOUYxjX6gzQ=";
+    };
+    aarch64-darwin = {
+      url = "https://artifacts.nebius.cloud/cli/release/${version}/darwin/arm64/nebius";
+      hash = "sha256-RPJ1/ZwuXr15dgB5E6P/hluCqWLy8w8+qLC+TeSsvcw=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "nebius";
+  inherit version;
+
+  src = fetchurl (
+    sources.${stdenvNoCC.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}")
+  );
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  emulator = lib.optionalString (
+    withShellCompletions && !stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform
+  ) (stdenvNoCC.hostPlatform.emulator buildPackages);
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -- "$src" "$out/bin/nebius"
+  ''
+  + lib.optionalString withShellCompletions ''
+    for shell in bash zsh fish; do
+      ''${emulator:+"$emulator"} "$out/bin/nebius" completion "$shell" > "nebius.$shell"
+      installShellCompletion "nebius.$shell"
+    done
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = ./update.sh;
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      command = "nebius version";
+    };
+  };
+
+  meta = {
+    description = "Command line interface for Nebius cloud platform";
+    homepage = "https://docs.nebius.com/cli";
+    changelog = "https://docs.nebius.com/cli/release-notes";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.taranarmo ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "nebius";
+  };
+})
diff --git a/pkgs/by-name/ne/nebius/update.sh b/pkgs/by-name/ne/nebius/update.sh
new file mode 100755
index 000000000000..cc724f70c6b3
--- /dev/null
+++ b/pkgs/by-name/ne/nebius/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash curl nix common-updater-scripts
+
+set -euo pipefail
+
+export NIXPKGS_ALLOW_UNFREE=1
+
+base_url="https://artifacts.nebius.cloud/cli/release"
+latest_version="$(curl -fsSL "${base_url}/stable")"
+current_version="${UPDATE_NIX_OLD_VERSION:-$(nix --extra-experimental-features nix-command eval --raw -f . nebius.version)}"
+
+if [[ "$latest_version" == "$current_version" ]]; then
+  echo "nebius is up-to-date: $current_version"
+  exit 0
+fi
+
+declare -A platforms=(
+  ["x86_64-linux"]="linux/x86_64"
+  ["aarch64-linux"]="linux/arm64"
+  ["aarch64-darwin"]="darwin/arm64"
+)
+
+for system in "${!platforms[@]}"; do
+  url="${base_url}/${latest_version}/${platforms[$system]}/nebius"
+  prefetch="$(nix-prefetch-url --type sha256 "$url")"
+  hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$prefetch")"
+  update-source-version nebius "$latest_version" "$hash" --system="$system" --ignore-same-version --ignore-same-hash
+done
