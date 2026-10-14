From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf-bin: init at 3.11.0
Date: Wed, 14 Oct 2026 01:12:45 +0000
Message-ID: <573842.patch.594d22730f5e@nixpkgs.nixlore.dev>
In-Reply-To: <573842@nixpkgs.nixlore.dev>
References: <573842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573842/commits/594d22730f5e7b2bacc4ede213227079f86dae5c
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf-bin/package.nix | 83 ++++++++++++++++++++++++++++
 pkgs/by-name/we/werf-bin/update.sh   | 41 ++++++++++++++
 2 files changed, 124 insertions(+)
 create mode 100644 pkgs/by-name/we/werf-bin/package.nix
 create mode 100755 pkgs/by-name/we/werf-bin/update.sh

diff --git a/pkgs/by-name/we/werf-bin/package.nix b/pkgs/by-name/we/werf-bin/package.nix
new file mode 100644
index 000000000000..5bb6cbceb505
--- /dev/null
+++ b/pkgs/by-name/we/werf-bin/package.nix
@@ -0,0 +1,83 @@
+{
+  fetchurl,
+  installShellFiles,
+  lib,
+  stdenvNoCC,
+  versionCheckHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "werf-bin";
+  version = "3.11.0";
+  __structuredAttrs = true;
+
+  src =
+    let
+      inherit (stdenvNoCC.hostPlatform) system;
+      mkUrl = x: "https://tuf.werf.io/targets/releases/${finalAttrs.version}/${x}/bin/werf";
+    in
+    {
+      aarch64-darwin = fetchurl {
+        url = mkUrl "darwin-arm64";
+        hash = "sha256-/J5F4X2yYc/5yTnt5Q11gYuI1nd4aplNdAQpS0/FxiA=";
+      };
+      aarch64-linux = fetchurl {
+        url = mkUrl "linux-arm64";
+        hash = "sha256-srSS7d/9w68IGBR4XQ7ByY9AFktD+yT9h9O8dodWLCE=";
+      };
+      x86_64-linux = fetchurl {
+        url = mkUrl "linux-amd64";
+        hash = "sha256-wiyCR76ztRjE4dQXEtUt82x7XPrrrB+dlsez7D01j1o=";
+      };
+    }
+    .${system} or (throw "Unsupported system: ${system}");
+
+  dontUnpack = true;
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  strictDeps = true;
+  nativeBuildInputs = [ installShellFiles ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/werf
+
+    runHook postInstall
+  '';
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    for shell in bash fish zsh; do
+      installShellCompletion \
+        --cmd werf \
+        --$shell <($out/bin/werf completion --shell=$shell)
+    done
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "GitOps delivery tool";
+    longDescription = ''
+      werf is a CNCF Sandbox CLI tool to implement full-cycle CI/CD to
+      Kubernetes easily. werf integrates into your CI system and leverages
+      familiar and reliable technologies, such as Git, Dockerfile, Helm, and
+      Buildah.
+    '';
+    homepage = "https://werf.io";
+    changelog = "https://github.com/werf/werf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.azahi ];
+    mainProgram = "werf";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+  };
+})
diff --git a/pkgs/by-name/we/werf-bin/update.sh b/pkgs/by-name/we/werf-bin/update.sh
new file mode 100755
index 000000000000..952ddae245c6
--- /dev/null
+++ b/pkgs/by-name/we/werf-bin/update.sh
@@ -0,0 +1,41 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -I nixpkgs=./. -i bash -p common-updater-scripts curl gh
+
+set -xeuo pipefail
+
+basedir="$(dirname "$0")/../../../.."
+
+latest_version="$(
+  gh release --repo 'werf/werf' list \
+    --exclude-pre-releases \
+    --limit 1 \
+    --json tagName \
+    --jq '.[].tagName | ltrimstr("v")'
+)"
+current_version="$(
+  nix-instantiate \
+    --eval \
+    -E "with import ${basedir} {}; lib.getVersion werf-bin" |
+    tr -d '"'
+)"
+
+if [[ "$latest_version" == "$current_version" ]]; then
+  echo "Package is up-to-date"
+  exit 0
+fi
+
+declare -A platforms=(
+  ["aarch64-darwin"]="darwin-arm64"
+  ["aarch64-linux"]="linux-arm64"
+  ["x86_64-linux"]="linux-amd64"
+)
+for k in "${!platforms[@]}"; do
+  v="${platforms[$k]}"
+
+  file="$(nix-prefetch-url "https://tuf.werf.io/targets/releases/${latest_version}/${v}/bin/werf" 2>/dev/null)"
+  hash="$(nix-hash --type sha256 --to-sri "$file")"
+  cd "$basedir"
+  update-source-version werf-bin "$latest_version" "$hash" \
+    --system="$k" \
+    --ignore-same-version
+done
