From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] zpix-pixel-font: 3.1.8 -> 3.3.0
Date: Sat, 14 Nov 2026 01:42:40 +0000
Message-ID: <587931.patch.8fa6f825dfd8@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/8fa6f825dfd885041fc86a6cf1329c5cc119ad3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (deepseek-v4.1-flash)
---
 pkgs/by-name/zp/zpix-pixel-font/package.nix | 24 +++++++++--------
 pkgs/by-name/zp/zpix-pixel-font/update.sh   | 29 +++++++++++++++++++++
 2 files changed, 42 insertions(+), 11 deletions(-)
 create mode 100755 pkgs/by-name/zp/zpix-pixel-font/update.sh

diff --git a/pkgs/by-name/zp/zpix-pixel-font/package.nix b/pkgs/by-name/zp/zpix-pixel-font/package.nix
index ae84e3fe2bd9..f3b3966dcf95 100644
--- a/pkgs/by-name/zp/zpix-pixel-font/package.nix
+++ b/pkgs/by-name/zp/zpix-pixel-font/package.nix
@@ -5,31 +5,33 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "zpix-pixel-font";
-  version = "3.1.8";
+  version = "3.3.0";
 
-  srcs = [
-    (fetchurl {
+  srcs = {
+    bdf = fetchurl {
       name = "zpix-pixel-font.bdf";
       url = "https://github.com/SolidZORO/zpix-pixel-font/releases/download/v${version}/zpix.bdf";
-      hash = "sha256-qE6YPKuk1FRRrTvmy4YIDuxRfslma264piUDj1FWtk4=";
-    })
-    (fetchurl {
+      hash = "sha256-CImzIUESOnxZnOy6nsAh/PCcvZubO7GK1fRtKID/qzY=";
+    };
+    ttf = fetchurl {
       name = "zpix-pixel-font.ttf";
       url = "https://github.com/SolidZORO/zpix-pixel-font/releases/download/v${version}/zpix.ttf";
-      hash = "sha256-UIgLGsVTbyhYMKfTYiA+MZmV4dFT9HX3sxTdrcc4vE0=";
-    })
-  ];
+      hash = "sha256-pnkX2Uu1l6y987/hz5cEfMPhzdODnSHaGI41zAc36Cg=";
+    };
+  };
 
   dontUnpack = true;
   __structuredAttrs = true;
 
   installPhase = ''
     runHook preInstall
-    install -Dm444 ''${srcs[0]} $out/share/fonts/misc/zpix.bdf
-    install -Dm444 ''${srcs[1]} $out/share/fonts/truetype/zpix.ttf
+    install -Dm444 ''${srcs[bdf]} $out/share/fonts/misc/zpix.bdf
+    install -Dm444 ''${srcs[ttf]} $out/share/fonts/truetype/zpix.ttf
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Pixel font supporting multiple languages like English, Chinese and Japanese";
     homepage = "https://github.com/SolidZORO/zpix-pixel-font/";
diff --git a/pkgs/by-name/zp/zpix-pixel-font/update.sh b/pkgs/by-name/zp/zpix-pixel-font/update.sh
new file mode 100755
index 000000000000..f583b3640c4f
--- /dev/null
+++ b/pkgs/by-name/zp/zpix-pixel-font/update.sh
@@ -0,0 +1,29 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq nix coreutils gnused
+#shellcheck shell=bash
+
+set -euo pipefail
+cd "$(dirname "$0")/../../../.."
+
+package="zpix-pixel-font"
+
+current_version=$(nix-instantiate --eval --expr "with import ./. {}; ${package}.version" --raw)
+
+curl_args=(--silent --fail --location)
+if [ -n "${GITHUB_TOKEN:-}" ]; then
+  curl_args+=(--user ":${GITHUB_TOKEN}")
+fi
+
+latest_version=$(curl "${curl_args[@]}" \
+    "https://api.github.com/repos/SolidZORO/zpix-pixel-font/releases/latest" |
+  jq --raw-output '.tag_name' | sed 's/^v//')
+
+if [ "${current_version}" = "${latest_version}" ]; then
+  echo "${package} is up to date: ${current_version}"
+  exit 0
+fi
+
+echo "Updating ${package} from ${current_version} to ${latest_version}..."
+
+update-source-version "${package}" "${latest_version}" --source-key=srcs.bdf
+update-source-version "${package}" "${latest_version}" --ignore-same-version --source-key=srcs.ttf
