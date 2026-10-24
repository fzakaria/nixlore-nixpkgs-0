From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workerd: init at 1.20261022.1
Date: Sat, 24 Oct 2026 18:31:29 +0000
Message-ID: <578422.patch.e876577a12dd@nixpkgs.nixlore.dev>
In-Reply-To: <578422@nixpkgs.nixlore.dev>
References: <578422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578422/commits/e876577a12dd00ec712131621f37be2236a94919
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/wo/workerd/package.nix | 77 +++++++++++++++++++++++++++++
 pkgs/by-name/wo/workerd/update.sh   | 27 ++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/wo/workerd/package.nix
 create mode 100755 pkgs/by-name/wo/workerd/update.sh

diff --git a/pkgs/by-name/wo/workerd/package.nix b/pkgs/by-name/wo/workerd/package.nix
new file mode 100644
index 000000000000..d5739b76ccba
--- /dev/null
+++ b/pkgs/by-name/wo/workerd/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  versionCheckHook,
+}:
+
+let
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  npmPlatform = selectSystem {
+    x86_64-linux = "linux-64";
+    aarch64-linux = "linux-arm64";
+    aarch64-darwin = "darwin-arm64";
+  };
+  compatibilityDateOf =
+    version:
+    let
+      date = lib.elemAt (lib.splitVersion version) 1;
+    in
+    "${lib.substring 0 4 date}-${lib.substring 4 2 date}-${lib.substring 6 2 date}";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "workerd";
+  version = "1.20261022.1";
+
+  # Prebuilt npm binaries avoid the Bazel build (ref nixpkgs#355460)
+  src = fetchurl {
+    url = "https://registry.npmjs.org/@cloudflare/workerd-${npmPlatform}/-/workerd-${npmPlatform}-${finalAttrs.version}.tgz";
+    hash = selectSystem {
+      x86_64-linux = "sha256-jUpBbY7TqlBqzN8KgjkL2j+lTF2s7wXdSGF72jsNb/k=";
+      aarch64-linux = "sha256-33xS2VSvHCwzZNF2tTSyfnS+YVb9PUcDTYmAfCc09ws=";
+      aarch64-darwin = "sha256-rSx0pN8jB4jIM66InWKRH0y4LMhsmHuUpStR7Ch2bX0=";
+    };
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/workerd $out/bin/workerd
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  preVersionCheck = ''
+    # `workerd --version` prints the compatibility date, not the npm version
+    version=${compatibilityDateOf finalAttrs.version}
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "JavaScript and WebAssembly runtime that powers Cloudflare Workers";
+    homepage = "https://github.com/cloudflare/workerd";
+    changelog = "https://github.com/cloudflare/workerd/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://www.npmjs.com/package/workerd";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ _81reap ];
+    mainProgram = "workerd";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/wo/workerd/update.sh b/pkgs/by-name/wo/workerd/update.sh
new file mode 100755
index 000000000000..ecf6ee3e637e
--- /dev/null
+++ b/pkgs/by-name/wo/workerd/update.sh
@@ -0,0 +1,27 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash -p gnused nix nodejs
+
+set -euo pipefail
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+version=$(npm view workerd version)
+
+if [[ "${UPDATE_NIX_OLD_VERSION:-}" == "$version" ]]; then
+    echo "Already up to date!"
+    exit 0
+fi
+
+declare -A npmPlatformOf=(
+    [x86_64-linux]=linux-64
+    [aarch64-linux]=linux-arm64
+    [aarch64-darwin]=darwin-arm64
+)
+
+sed -i 's#version = "[^"]*"#version = "'"$version"'"#' package.nix
+
+for system in "${!npmPlatformOf[@]}"; do
+    npmPlatform=${npmPlatformOf[$system]}
+    url="https://registry.npmjs.org/@cloudflare/workerd-${npmPlatform}/-/workerd-${npmPlatform}-${version}.tgz"
+    hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --quiet "$url")")
+    sed -i "/${system} = \"sha256-/s#\"sha256-[^\"]*\"#\"${hash}\"#" package.nix
+done
