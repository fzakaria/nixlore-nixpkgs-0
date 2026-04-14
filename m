From: "Nikolaos Karaolidis" <nick@karaolidis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oracle-instantclient: add update script
Date: Tue, 14 Apr 2026 09:22:19 +0000
Message-ID: <509869.patch.ce46be1da40c@nixpkgs.nixlore.dev>
In-Reply-To: <509869@nixpkgs.nixlore.dev>
References: <509869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509869/commits/ce46be1da40c0f2a9bbd932942403be76b994c1f
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the per-platform versions and hashes into sources.json and add an
update script that scrapes Oracle's download pages for the latest
release on each platform.

Signed-off-by: Nikolaos Karaolidis <nick@karaolidis.com>
---
 .../or/oracle-instantclient/package.nix       | 54 +++------------
 .../or/oracle-instantclient/sources.json      | 35 ++++++++++
 .../by-name/or/oracle-instantclient/update.sh | 65 +++++++++++++++++++
 3 files changed, 108 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/or/oracle-instantclient/sources.json
 create mode 100755 pkgs/by-name/or/oracle-instantclient/update.sh

diff --git a/pkgs/by-name/or/oracle-instantclient/package.nix b/pkgs/by-name/or/oracle-instantclient/package.nix
index 8e3416f0520e..15500b514e62 100644
--- a/pkgs/by-name/or/oracle-instantclient/package.nix
+++ b/pkgs/by-name/or/oracle-instantclient/package.nix
@@ -17,8 +17,6 @@ assert odbcSupport -> unixodbc != null;
 let
   inherit (lib) optional optionalString;
 
-  throwSystem = "unsupported";
-
   # assemble list of components
   components = [
     "basic"
@@ -28,49 +26,11 @@ let
   ]
   ++ optional odbcSupport "odbc";
 
-  # determine the version number, there might be different ones per architecture
-  version =
-    {
-      x86_64-linux = "23.26.3.0.0";
-      aarch64-linux = "23.26.3.0.0";
-      aarch64-darwin = "23.26.2.0.0";
-    }
-    .${stdenv.hostPlatform.system} or throwSystem;
+  sources =
+    (lib.importJSON ./sources.json).${stdenv.hostPlatform.system}
+      or (throw "Unsupported platform: ${stdenv.hostPlatform.system}");
 
-  directory =
-    {
-      x86_64-linux = "2326300";
-      aarch64-linux = "2326300";
-      aarch64-darwin = "2326200";
-    }
-    .${stdenv.hostPlatform.system} or throwSystem;
-
-  # hashes per component and architecture
-  hashes =
-    {
-      x86_64-linux = {
-        basic = "sha256-/OSFNhMykn+DKOpLaNmJaMaw6hJOYkcN6MnQzviAEw4=";
-        sdk = "sha256-esE1h7qKc0rnzAbPQnU7v9vmmDna+HvVk1pJyD3szP0=";
-        sqlplus = "sha256-ZXDXk5hWdnzbtUm1HhQj1qX1MUPFfDDAFWaXBvZaYyo=";
-        tools = "sha256-aAtubzt64Tly1MOVmz3E870HWgvtUeXVshkV1VNfNQs=";
-        odbc = "sha256-Jjz8d7uruWSEcg7fF+g6+5bJF9lvBTrnYhhvCrzm9Aw=";
-      };
-      aarch64-linux = {
-        basic = "sha256-dLB0TXvxvij2DD2QoTXl2arKGUa6sK3MDI21+8LMl1g=";
-        sdk = "sha256-X7A7RhXYbKemRTpBozT8J9ysbYOd1+VBF3MiqvOe4xg=";
-        sqlplus = "sha256-w8Dvwac0ZV5ITHHzFkYEGKBrpapa8AxV0e2h2racbak=";
-        tools = "sha256-0lzr6PX96IYT7PKcvI99OpMB8SxHPAseFvzTFlLLrME=";
-        odbc = "sha256-YlsMBi3tSjyGdjb5QRsny58aGJmWvxDKCxbw4UIEbEQ=";
-      };
-      aarch64-darwin = {
-        basic = "sha256-w8T843pVcZIyJxfBqEIv4Jj8gppB84L1eiiLJK1roR4=";
-        sdk = "sha256-XuDf/n/wrFXuoZjvaWgcxyn8f98XzJCJ+L/V2TxRQT4=";
-        sqlplus = "sha256-w7EFNxlKUmej7RjQn92uH4ZBkeDeJa14BClAu4JJYpQ=";
-        tools = "sha256-cEHZFl/jcMxM51mF2xzxT+0heotePiz+nM4GljUns40=";
-        odbc = "sha256-N3IFU346SndwqjhdSLpOZ7BJUMV7I76IdYdfd+qiyYQ=";
-      };
-    }
-    .${stdenv.hostPlatform.system} or throwSystem;
+  inherit (sources) version directory hashes;
 
   # convert platform to oracle architecture names
   arch =
@@ -79,7 +39,7 @@ let
       aarch64-linux = "linux.arm64";
       aarch64-darwin = "macos.arm64";
     }
-    .${stdenv.hostPlatform.system} or throwSystem;
+    .${stdenv.hostPlatform.system};
 
   shortArch =
     {
@@ -87,7 +47,7 @@ let
       aarch64-linux = "linux";
       aarch64-darwin = "mac";
     }
-    .${stdenv.hostPlatform.system} or throwSystem;
+    .${stdenv.hostPlatform.system};
 
   suffix =
     {
@@ -157,6 +117,8 @@ stdenv.mkDerivation {
     ln -sfn $out/bin/sqlplus $out/bin/sqlplus64
   '';
 
+  passthru.updateScript = ./update.sh;
+
   postFixup = optionalString stdenv.hostPlatform.isDarwin ''
     for exe in "$out/bin/"* ; do
       if [ ! -L "$exe" ]; then
diff --git a/pkgs/by-name/or/oracle-instantclient/sources.json b/pkgs/by-name/or/oracle-instantclient/sources.json
new file mode 100644
index 000000000000..74d4655049ce
--- /dev/null
+++ b/pkgs/by-name/or/oracle-instantclient/sources.json
@@ -0,0 +1,35 @@
+{
+  "aarch64-darwin": {
+    "version": "23.26.2.0.0",
+    "directory": "2326200",
+    "hashes": {
+      "basic": "sha256-w8T843pVcZIyJxfBqEIv4Jj8gppB84L1eiiLJK1roR4=",
+      "sdk": "sha256-XuDf/n/wrFXuoZjvaWgcxyn8f98XzJCJ+L/V2TxRQT4=",
+      "sqlplus": "sha256-w7EFNxlKUmej7RjQn92uH4ZBkeDeJa14BClAu4JJYpQ=",
+      "tools": "sha256-cEHZFl/jcMxM51mF2xzxT+0heotePiz+nM4GljUns40=",
+      "odbc": "sha256-N3IFU346SndwqjhdSLpOZ7BJUMV7I76IdYdfd+qiyYQ="
+    }
+  },
+  "aarch64-linux": {
+    "version": "23.26.3.0.0",
+    "directory": "2326300",
+    "hashes": {
+      "basic": "sha256-dLB0TXvxvij2DD2QoTXl2arKGUa6sK3MDI21+8LMl1g=",
+      "sdk": "sha256-X7A7RhXYbKemRTpBozT8J9ysbYOd1+VBF3MiqvOe4xg=",
+      "sqlplus": "sha256-w8Dvwac0ZV5ITHHzFkYEGKBrpapa8AxV0e2h2racbak=",
+      "tools": "sha256-0lzr6PX96IYT7PKcvI99OpMB8SxHPAseFvzTFlLLrME=",
+      "odbc": "sha256-YlsMBi3tSjyGdjb5QRsny58aGJmWvxDKCxbw4UIEbEQ="
+    }
+  },
+  "x86_64-linux": {
+    "version": "23.26.3.0.0",
+    "directory": "2326300",
+    "hashes": {
+      "basic": "sha256-/OSFNhMykn+DKOpLaNmJaMaw6hJOYkcN6MnQzviAEw4=",
+      "sdk": "sha256-esE1h7qKc0rnzAbPQnU7v9vmmDna+HvVk1pJyD3szP0=",
+      "sqlplus": "sha256-ZXDXk5hWdnzbtUm1HhQj1qX1MUPFfDDAFWaXBvZaYyo=",
+      "tools": "sha256-aAtubzt64Tly1MOVmz3E870HWgvtUeXVshkV1VNfNQs=",
+      "odbc": "sha256-Jjz8d7uruWSEcg7fF+g6+5bJF9lvBTrnYhhvCrzm9Aw="
+    }
+  }
+}
diff --git a/pkgs/by-name/or/oracle-instantclient/update.sh b/pkgs/by-name/or/oracle-instantclient/update.sh
new file mode 100755
index 000000000000..92a471efc801
--- /dev/null
+++ b/pkgs/by-name/or/oracle-instantclient/update.sh
@@ -0,0 +1,65 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl gnugrep gnused coreutils jq nix git
+# shellcheck shell=bash
+
+# Scrapes the Oracle Instant Client download pages for the latest release on
+# each platform and regenerates sources.json.
+
+set -euo pipefail
+
+sources="$(git rev-parse --show-toplevel)/pkgs/by-name/or/oracle-instantclient/sources.json"
+
+components=(basic sdk sqlplus tools odbc)
+
+# platform -> "<download page> <oracle arch> <suffix>"
+declare -A platforms=(
+  [x86_64-linux]="linux-x86-64-downloads linux.x64 zip"
+  [aarch64-linux]="linux-arm-aarch64-downloads linux.arm64 zip"
+  [aarch64-darwin]="macos-arm64-downloads macos.arm64 dmg"
+)
+
+result="{}"
+
+for platform in $(printf '%s\n' "${!platforms[@]}" | sort); do
+  read -r page arch suffix <<<"${platforms[$platform]}"
+
+  html="$(curl -fsSL -A Mozilla/5.0 "https://www.oracle.com/database/technologies/instant-client/${page}.html")"
+
+  # Pick the newest plain release, skipping the dbru/el9 variants of older series.
+  # Sort on the version alone, as the directory names vary in length.
+  url="$(
+    { grep -oE "https://download\.oracle\.com/otn_software/[a-z]+/instantclient/[0-9]+/instantclient-basic-${arch//./\\.}-[0-9.]+\.${suffix}" <<<"$html" || true; } \
+      | sed -E "s|^.*-([0-9.]+)\.${suffix}\$|\1 &|" \
+      | sort -uV -k1,1 | tail -1 | cut -d' ' -f2
+  )"
+
+  if [[ -z "$url" ]]; then
+    echo "No release found for $platform" >&2
+    exit 1
+  fi
+
+  directory="$(basename "$(dirname "$url")")"
+  version="$(basename "$url" ".${suffix}")"
+  version="${version#"instantclient-basic-${arch}-"}"
+
+  echo "Updating $platform to $version"
+
+  hashes="{}"
+  for component in "${components[@]}"; do
+    componentUrl="$(dirname "$url")/instantclient-${component}-${arch}-${version}.${suffix}"
+    hash="$(nix-prefetch-url --type sha256 "$componentUrl")"
+    hash="$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$hash")"
+    hashes="$(jq --arg c "$component" --arg h "$hash" '. + {($c): $h}' <<<"$hashes")"
+  done
+
+  result="$(
+    jq \
+      --arg p "$platform" \
+      --arg v "$version" \
+      --arg d "$directory" \
+      --argjson h "$hashes" \
+      '. + {($p): {version: $v, directory: $d, hashes: $h}}' <<<"$result"
+  )"
+done
+
+echo "$result" >"$sources"
