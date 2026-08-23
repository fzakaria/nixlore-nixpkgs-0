From: "Andrew Gazelka" <andrew.gazelka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ix: init at 0-unstable-2026-08-20
Date: Sun, 23 Aug 2026 07:02:06 +0000
Message-ID: <555649.patch.7483cac9e09a@nixpkgs.nixlore.dev>
In-Reply-To: <555649@nixpkgs.nixlore.dev>
References: <555649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555649/commits/7483cac9e09acee6c00bd560e0beb2548d502f1c
X-GitHub-Login: andrewgazelka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CLI for booting and managing ix.dev virtual machines. Upstream ships
self-contained binaries (static-pie on Linux) at content-addressed
URLs, so the package fetches the official binary: the sha256 digest is
both the URL path segment and the fetch hash, meaning a release can
never mutate an existing URL and pinned revisions stay fetchable.

Assisted-by: Claude Code 2.1.228 (Anthropic Claude Fable 5)
---
 pkgs/by-name/ix/ix/package.nix | 79 ++++++++++++++++++++++++++++++++++
 pkgs/by-name/ix/ix/update.sh   | 32 ++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 pkgs/by-name/ix/ix/package.nix
 create mode 100755 pkgs/by-name/ix/ix/update.sh

diff --git a/pkgs/by-name/ix/ix/package.nix b/pkgs/by-name/ix/ix/package.nix
new file mode 100644
index 000000000000..383962d011e7
--- /dev/null
+++ b/pkgs/by-name/ix/ix/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
+
+let
+  version = "0-unstable-2026-08-20";
+
+  throwSystem = throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}";
+
+  # ix.dev publishes the CLI as self-contained binaries (static-pie on
+  # Linux) at content-addressed URLs: the sha256 digest of the binary is
+  # the URL path segment, so a release can never mutate an existing URL
+  # and every pinned revision stays fetchable. Digests come from
+  # https://ix.dev/cli/manifest.json (see update.sh).
+  srcs = {
+    x86_64-linux = fetchurl {
+      url = "https://ix.dev/cli/linux-x86_64/sha256/5754ccfe1eb074c6984dfa503a40372c52fc7d787513898d2062538e79677d43/ix";
+      hash = "sha256-V1TM/h6wdMaYTfpQOkA3LFL8fXh1E4mNIGJTjnlnfUM=";
+    };
+
+    aarch64-linux = fetchurl {
+      url = "https://ix.dev/cli/linux-arm64/sha256/125a8bf7e21fef5d72c55f1e7859e5e75ea4fdeef5092c03da09bb87a2205d9c/ix";
+      hash = "sha256-ElqL9+If711yxV8eeFnl516k/e71CSwD2gm7h6IgXZw=";
+    };
+
+    aarch64-darwin = fetchurl {
+      url = "https://ix.dev/cli/darwin-arm64/sha256/fb1685a1a0dd5fb189cf5670a7d87e5e6dda30fe293da22cae82b58dd500d87c/ix";
+      hash = "sha256-+xaFoaDdX7GJz1Zwp9h+Xm3aMP4pPaIsroK1jdUA2Hw=";
+    };
+  };
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ix";
+  inherit version;
+
+  src = srcs.${stdenvNoCC.hostPlatform.system} or throwSystem;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 $src $out/bin/ix
+
+    runHook postInstall
+  '';
+
+  # Upstream versions builds by date, so versionCheckHook cannot match the
+  # full version string; check the build date instead.
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/ix --version | grep -F "${lib.removePrefix "0-unstable-" finalAttrs.version}"
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Boot and manage ix.dev virtual machines";
+    homepage = "https://ix.dev";
+    downloadPage = "https://ix.dev/cli/manifest.json";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.andrewgazelka ];
+    mainProgram = "ix";
+    platforms = builtins.attrNames srcs;
+  };
+})
diff --git a/pkgs/by-name/ix/ix/update.sh b/pkgs/by-name/ix/ix/update.sh
new file mode 100755
index 000000000000..b8c9663e3bd2
--- /dev/null
+++ b/pkgs/by-name/ix/ix/update.sh
@@ -0,0 +1,32 @@
+#!/usr/bin/env nix-shell
+# shellcheck shell=bash
+#!nix-shell -i bash -p bash curl gnused jq nix
+
+set -euo pipefail
+
+packageNix="$(dirname "$0")/package.nix"
+
+manifest=$(curl -fsSL https://ix.dev/cli/manifest.json)
+date=$(jq -r '."channel-version"' <<< "$manifest" | cut -d T -f 1)
+latestVersion="0-unstable-$date"
+
+currentVersion=$(nix-instantiate --eval --raw -E "with import ./. {}; ix.version")
+if [[ "$currentVersion" == "$latestVersion" ]]; then
+    echo "package is up-to-date: $currentVersion"
+    exit 0
+fi
+
+declare -A platforms=(
+    [x86_64-linux]=linux-x86_64
+    [aarch64-linux]=linux-arm64
+    [aarch64-darwin]=darwin-arm64
+)
+
+sed -i -E "s|(version = \")[^\"]+|\1$latestVersion|" "$packageNix"
+for system in "${!platforms[@]}"; do
+    platform=${platforms[$system]}
+    digest=$(jq -er ".\"$platform\"" <<< "$manifest")
+    sri=$(nix hash convert --hash-algo sha256 --to sri "$digest")
+    sed -i -E "s|(cli/$platform/sha256/)[0-9a-f]{64}|\1$digest|" "$packageNix"
+    sed -i -E "\|cli/$platform/|,\|hash = | s|(hash = \")[^\"]+|\1$sri|" "$packageNix"
+done
