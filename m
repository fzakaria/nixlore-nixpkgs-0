From: "Wu, Zhenyu" <wuzhenyu@ustc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codebuddy: init at 2.160.0
Date: Sun, 27 Sep 2026 14:01:23 +0000
Message-ID: <567506.patch.a1c91021f402@nixpkgs.nixlore.dev>
In-Reply-To: <567506@nixpkgs.nixlore.dev>
References: <567506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567506/commits/a1c91021f4025f38563018d29dd840f3d8e13f8b
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codebuddy/manifest.json | 21 +++++++++
 pkgs/by-name/co/codebuddy/package.nix   | 63 +++++++++++++++++++++++++
 pkgs/by-name/co/codebuddy/update.sh     | 28 +++++++++++
 3 files changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/co/codebuddy/manifest.json
 create mode 100644 pkgs/by-name/co/codebuddy/package.nix
 create mode 100755 pkgs/by-name/co/codebuddy/update.sh

diff --git a/pkgs/by-name/co/codebuddy/manifest.json b/pkgs/by-name/co/codebuddy/manifest.json
new file mode 100644
index 000000000000..2df34c3b2433
--- /dev/null
+++ b/pkgs/by-name/co/codebuddy/manifest.json
@@ -0,0 +1,21 @@
+{
+  "version": "2.160.0",
+  "assets": {
+    "Linux_x86_64": {
+      "file": "codebuddy-code_Linux_x86_64.tar.gz",
+      "sha256": "cf3df55bba3fe330d51d1ddabe74def01e373237891c0877e65328a884d2b3cf"
+    },
+    "Linux_arm64": {
+      "file": "codebuddy-code_Linux_arm64.tar.gz",
+      "sha256": "bd3bf92d428b86767dce6a7bb81c42d19b8530b96b0ce18dff3c32c159f57e05"
+    },
+    "Darwin_x86_64": {
+      "file": "codebuddy-code_Darwin_x86_64.tar.gz",
+      "sha256": "0afe7cfbd94c04d44b3b0c71102808b2bb315f46daa905dc2753946ac6710c55"
+    },
+    "Darwin_arm64": {
+      "file": "codebuddy-code_Darwin_arm64.tar.gz",
+      "sha256": "864e32b7f7ac40e316d4bfd49efeffc6ace8900f59db6c914441a466c9e05765"
+    }
+  }
+}
diff --git a/pkgs/by-name/co/codebuddy/package.nix b/pkgs/by-name/co/codebuddy/package.nix
new file mode 100644
index 000000000000..73597d88d4f4
--- /dev/null
+++ b/pkgs/by-name/co/codebuddy/package.nix
@@ -0,0 +1,63 @@
+# NOTE: Use the following command to update the package
+# ```sh
+# nix-shell maintainers/scripts/update.nix --arg commit true --arg predicate '(path: pkg: builtins.elem path [["codebuddy"]])'
+# ```
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  manifest ? lib.importJSON ./manifest.json,
+}:
+let
+  baseUrl = "https://acc-1258344699.cos.accelerate.myqcloud.com/@tencent-ai/codebuddy-code/releases/download";
+
+  # Upstream names its archives after the os/arch pairs it builds for.
+  target =
+    {
+      x86_64-linux = "Linux_x86_64";
+      aarch64-linux = "Linux_arm64";
+      x86_64-darwin = "Darwin_x86_64";
+      aarch64-darwin = "Darwin_arm64";
+    }
+    .${stdenvNoCC.hostPlatform.system};
+
+  asset = manifest.assets.${target};
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "codebuddy";
+  inherit (manifest) version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "${baseUrl}/${finalAttrs.version}/${asset.file}";
+    inherit (asset) sha256;
+  };
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D codebuddy -t $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://www.codebuddy.cn";
+    description = "CodeBuddy Code - Intelligent Code Assistant";
+    license = licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+    mainProgram = "codebuddy";
+    maintainers = with lib.maintainers; [ Freed-Wu ];
+  };
+})
diff --git a/pkgs/by-name/co/codebuddy/update.sh b/pkgs/by-name/co/codebuddy/update.sh
new file mode 100755
index 000000000000..ebfeb2e30e0e
--- /dev/null
+++ b/pkgs/by-name/co/codebuddy/update.sh
@@ -0,0 +1,28 @@
+#!/usr/bin/env nix
+#!nix shell --ignore-environment .#bash .#cacert .#coreutils .#curl .#gnugrep .#jq --command bash
+
+set -euo pipefail
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+BASE_URL="https://acc-1258344699.cos.accelerate.myqcloud.com/@tencent-ai/codebuddy-code/releases"
+
+# Upstream publishes a plain-text `latest` version and a sha256sums file listing
+# every asset, so we record the assets package.nix consumes as a manifest.
+version=$(curl -fsSL "$BASE_URL/latest" | tr -d '[:space:]')
+checksums=$(curl -fsSL "$BASE_URL/download/$version/checksums.txt")
+
+manifest=$(jq -n --arg version "$version" '{version: $version, assets: {}}')
+
+for target in Linux_x86_64 Linux_arm64 Darwin_x86_64 Darwin_arm64; do
+  file="codebuddy-code_${target}.tar.gz"
+  sha256=$(grep " $file\$" <<<"$checksums" | cut -d' ' -f1)
+  [[ -n $sha256 ]] || {
+    echo "error: no checksum for $file in $version" >&2
+    exit 1
+  }
+  manifest=$(jq --arg target "$target" --arg file "$file" --arg sha256 "$sha256" \
+    '.assets[$target] = {file: $file, sha256: $sha256}' <<<"$manifest")
+done
+
+printf '%s\n' "$manifest" >manifest.json
