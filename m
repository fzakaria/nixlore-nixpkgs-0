From: "yjymosheng" <yjymosheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trae-cn: init at 2.3.19582
Date: Sat, 11 Apr 2026 19:40:08 +0000
Message-ID: <509065.patch.c5611c0ed777@nixpkgs.nixlore.dev>
In-Reply-To: <509065@nixpkgs.nixlore.dev>
References: <509065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509065/commits/c5611c0ed77730894d25bac40ff62bf699a0d5d8
X-GitHub-Login: yjymosheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trae-cn/package.nix  | 104 +++++++++++++++++++++++++++
 pkgs/by-name/tr/trae-cn/sources.json |  22 ++++++
 pkgs/by-name/tr/trae-cn/update.sh    |  98 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |   5 ++
 4 files changed, 229 insertions(+)
 create mode 100644 pkgs/by-name/tr/trae-cn/package.nix
 create mode 100644 pkgs/by-name/tr/trae-cn/sources.json
 create mode 100755 pkgs/by-name/tr/trae-cn/update.sh

diff --git a/pkgs/by-name/tr/trae-cn/package.nix b/pkgs/by-name/tr/trae-cn/package.nix
new file mode 100644
index 000000000000..b83b813a316a
--- /dev/null
+++ b/pkgs/by-name/tr/trae-cn/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  stdenv,
+  buildVscode,
+  fetchurl,
+  dpkg,
+  curl,
+  openssl,
+  undmg,
+  commandLineArgs ? "",
+  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
+}:
+
+let
+  inherit (stdenv) hostPlatform;
+
+  sourcesJson = lib.importJSON ./sources.json;
+  sources = lib.mapAttrs (
+    _: info:
+    fetchurl {
+      inherit (info) url hash;
+    }
+  ) sourcesJson.sources;
+
+  source = sources.${hostPlatform.system};
+in
+(buildVscode rec {
+  inherit commandLineArgs useVSCodeRipgrep;
+  inherit (sourcesJson) version vscodeVersion;
+
+  pname = "trae-cn";
+
+  executableName = "trae-cn";
+  longName = "Trae CN";
+  shortName = "trae-cn";
+  libraryName = "trae-cn";
+  iconName = "trae-cn";
+
+  src =
+    if hostPlatform.isLinux then
+      stdenv.mkDerivation {
+        name = "${pname}-source-${version}";
+        src = source;
+        nativeBuildInputs = [ dpkg ];
+        unpackPhase = ''
+          dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
+        '';
+        installPhase = "mkdir -p $out && cp -r usr/share/trae-cn/* $out";
+      }
+    else
+      source;
+
+  extraNativeBuildInputs = lib.optionals hostPlatform.isDarwin [ undmg ];
+
+  sourceExecutableName = "trae-cn";
+  sourceRoot = if hostPlatform.isLinux then "${pname}-source-${version}" else "Trae CN.app";
+
+  dontFixup = hostPlatform.isDarwin;
+
+  tests = { };
+  updateScript = ./update.sh;
+
+  meta = {
+    description = "AI-powered IDE by ByteDance, The Real AI Engine";
+    longDescription = ''
+      Trae CN is an AI-powered integrated development environment by ByteDance
+      that provides intelligent code completion, code generation, and AI-assisted
+      development features. Built on Electron/Chromium (based on VS Code ${vscodeVersion}),
+      it offers a modern development experience with advanced AI capabilities tailored
+      for the Chinese market.
+    '';
+    homepage = "https://www.trae.ai/";
+    changelog = "https://www.trae.ai/changelog";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ yjymosheng ];
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    mainProgram = "trae-cn";
+  };
+}).overrideAttrs
+  (oldAttrs: {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    buildInputs = (oldAttrs.buildInputs or [ ]) ++ [
+      curl
+      openssl
+    ];
+
+    autoPatchelfIgnoreMissingDeps = (oldAttrs.autoPatchelfIgnoreMissingDeps or [ ]) ++ [
+      "libc.musl-x86_64.so.1"
+      "libsoup-3.0.so.0"
+    ];
+
+    preFixup = (oldAttrs.preFixup or "") + ''
+      find $out -name "*.musl.node" -delete
+      find $out -name "*musl*" -type d -exec rm -rf {} +
+    '';
+  })
diff --git a/pkgs/by-name/tr/trae-cn/sources.json b/pkgs/by-name/tr/trae-cn/sources.json
new file mode 100644
index 000000000000..49709c92130f
--- /dev/null
+++ b/pkgs/by-name/tr/trae-cn/sources.json
@@ -0,0 +1,22 @@
+{
+  "version": "2.3.19582",
+  "vscodeVersion": "1.107.1",
+  "sources": {
+    "x86_64-linux": {
+      "url": "https://lf-cdn.trae.com.cn/obj/trae-com-cn/pkg/app/releases/stable/2.3.19582/linux/Trae%20CN-linux-x64.deb",
+      "hash": "sha256-9V7U3+1auOHahAPd3rPRoYjSebGyYyWSgpDMuR1pPA0="
+    },
+    "aarch64-linux": {
+      "url": "https://lf-cdn.trae.com.cn/obj/trae-com-cn/pkg/app/releases/stable/2.3.19582/linux/Trae%20CN-linux-arm64.deb",
+      "hash": "sha256-g1dbGyS1ik0dsJ8sBKfy7P4rMLv3iD4lSoXKTRyPCuU="
+    },
+    "x86_64-darwin": {
+      "url": "https://lf-cdn.trae.com.cn/obj/trae-com-cn/pkg/app/releases/stable/2.3.19582/darwin/Trae%20CN-darwin-x64.dmg",
+      "hash": "sha256-wkypRSX6ZX4pNt/5H2MEHKqL94XSR1h6O1BzTakX2oc="
+    },
+    "aarch64-darwin": {
+      "url": "https://lf-cdn.trae.com.cn/obj/trae-com-cn/pkg/app/releases/stable/2.3.19582/darwin/Trae%20CN-darwin-arm64.dmg",
+      "hash": "sha256-tChdooePGJ5TVHBYnbQCnD42ZQp0W4mEXDWKtz6y8wk="
+    }
+  }
+}
diff --git a/pkgs/by-name/tr/trae-cn/update.sh b/pkgs/by-name/tr/trae-cn/update.sh
new file mode 100755
index 000000000000..89ab7682c265
--- /dev/null
+++ b/pkgs/by-name/tr/trae-cn/update.sh
@@ -0,0 +1,98 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix dpkg
+# shellcheck shell=bash
+set -euo pipefail
+
+cd -- "$(dirname "${BASH_SOURCE[0]}")"
+
+CURRENT_VERSION=$(jq -r '.version' sources.json)
+
+API_RESPONSE=$(curl -fsSL "https://api.trae.ai/icube/api/v1/native/version/trae/cn/latest" 2>/dev/null || true)
+
+if [[ -z "$API_RESPONSE" ]]; then
+  echo "Error: Could not fetch version info from API"
+  exit 1
+fi
+
+LATEST_VERSION=$(echo "$API_RESPONSE" | jq -r '.data.manifest.linux.version' 2>/dev/null || true)
+
+if [[ -z "$LATEST_VERSION" || "$LATEST_VERSION" == "null" ]]; then
+  echo "Error: Could not determine latest version from API response"
+  exit 1
+fi
+
+if [[ "$LATEST_VERSION" == "$CURRENT_VERSION" ]]; then
+  echo "Already up to date ($LATEST_VERSION)"
+  exit 0
+fi
+
+echo "Updating trae-cn: $CURRENT_VERSION -> $LATEST_VERSION"
+
+SOURCES="{}"
+VSCODE_VERSION=""
+
+CN_LINUX_DOWNLOADS=$(echo "$API_RESPONSE" | jq -r '.data.manifest.linux.download[] | select(.region == "cn")')
+CN_DARWIN_DOWNLOADS=$(echo "$API_RESPONSE" | jq -r '.data.manifest.darwin.download[] | select(.region == "cn")')
+
+declare -A PLATFORM_URLS
+PLATFORM_URLS[x86_64-linux]=$(echo "$CN_LINUX_DOWNLOADS" | jq -r '."x64.deb"')
+PLATFORM_URLS[aarch64-linux]=$(echo "$CN_LINUX_DOWNLOADS" | jq -r '."arm64.deb"')
+PLATFORM_URLS[x86_64-darwin]=$(echo "$CN_DARWIN_DOWNLOADS" | jq -r '."intel"')
+PLATFORM_URLS[aarch64-darwin]=$(echo "$CN_DARWIN_DOWNLOADS" | jq -r '."apple"')
+
+for sys in x86_64-linux aarch64-linux x86_64-darwin aarch64-darwin; do
+  url="${PLATFORM_URLS[$sys]}"
+
+  if [[ -z "$url" || "$url" == "null" ]]; then
+    echo "Warning: No URL for $sys, skipping"
+    continue
+  fi
+
+  echo "Fetching hash for $sys..."
+  http_code=$(curl -fsSL -o /dev/null -w "%{http_code}" "$url" 2>/dev/null || true)
+  if [[ "$http_code" != "200" ]]; then
+    echo "Warning: URL for $sys returned HTTP $http_code, skipping"
+    continue
+  fi
+
+  if [[ "$url" == *"%20"* ]]; then
+    ext="deb"
+    arch="x64"
+    case "$sys" in
+      aarch64-linux) arch="arm64"; ext="deb" ;;
+      x86_64-darwin) arch="x64"; ext="dmg" ;;
+      aarch64-darwin) arch="arm64"; ext="dmg" ;;
+    esac
+    name="trae-cn-linux-${arch}.${ext}"
+    hash=$(nix-prefetch-url --type sha256 --name "$name" "$url" 2>/dev/null)
+  else
+    hash=$(nix-prefetch-url --type sha256 "$url" 2>/dev/null)
+  fi
+
+  sri=$(nix-hash --type sha256 --to-sri "$hash")
+
+  SOURCES=$(jq -n --argjson src "$SOURCES" --arg sys "$sys" --arg url "$url" --arg hash "$sri" \
+    '$src + {($sys): {url: $url, hash: $hash}}')
+
+  if [[ "$sys" == "x86_64-linux" ]]; then
+    tmpdir=$(mktemp -d)
+    trap 'rm -rf "$tmpdir"' EXIT
+    deb_path=$(nix-prefetch-url --print-path --name "trae-cn-latest.deb" "$url" 2>/dev/null | tail -1)
+    if command -v dpkg-deb &>/dev/null; then
+      dpkg-deb --fsys-tarfile "$deb_path" 2>/dev/null | tar -x -C "$tmpdir" --no-same-permissions --no-same-owner "usr/share/trae-cn/resources/app/product.json" 2>/dev/null || true
+      if [[ -f "$tmpdir/usr/share/trae-cn/resources/app/product.json" ]]; then
+        VSCODE_VERSION=$(jq -r '.version' "$tmpdir/usr/share/trae-cn/resources/app/product.json" 2>/dev/null || echo "")
+      fi
+    fi
+  fi
+done
+
+if [[ -z "$VSCODE_VERSION" ]]; then
+  echo "Warning: Could not determine vscodeVersion, keeping current value"
+  VSCODE_VERSION=$(jq -r '.vscodeVersion' sources.json)
+fi
+
+jq -n --arg v "$LATEST_VERSION" --arg vs "$VSCODE_VERSION" --argjson s "$SOURCES" \
+  '{version: $v, vscodeVersion: $vs, sources: $s}' > sources.json
+
+echo "Updated to $LATEST_VERSION (VS Code $VSCODE_VERSION)"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61a2b39ac2b4..25956a9a243b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10582,6 +10582,11 @@ with pkgs;
   code-cursor-fhsWithPackages = code-cursor.fhsWithPackages;
   kiro-fhs = kiro.fhs;
   kiro-fhsWithPackages = kiro.fhsWithPackages;
+  trae-cn-fhs = trae-cn.fhs.overrideAttrs (_: {
+    strictDeps = true;
+    __structuredAttrs = true;
+  });
+  trae-cn-fhsWithPackages = trae-cn.fhsWithPackages;
 
   whispers = with python3Packages; toPythonApplication whispers;
 
