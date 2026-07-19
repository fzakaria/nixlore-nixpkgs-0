From: "Alex Spaulding" <aspauldingcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: rename to cursor
Date: Sun, 19 Jul 2026 21:13:41 +0000
Message-ID: <543625.patch.6efb376069ce@nixpkgs.nixlore.dev>
In-Reply-To: <543625@nixpkgs.nixlore.dev>
References: <543625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543625/commits/6efb376069ce39e8e4901c020e79255def817578
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Match the Nixpkgs attribute to upstream branding and pname.
Keep warnAlias compatibility for code-cursor and FHS variants.
Set strictDeps on the new cursor-fhs attrs for nixpkgs-vet (NPV-164).

Assisted-by: Cursor Agent (Cursor Grok 4.5)
---
 .../manual/release-notes/rl-2611.section.md   |   3 +
 .../editors/vscode/with-extensions.nix        |   2 +-
 pkgs/by-name/co/code-cursor/package.nix       | 109 ------------------
 pkgs/by-name/co/code-cursor/sources.json      |  18 ---
 pkgs/by-name/co/code-cursor/update.sh         |  43 -------
 pkgs/by-name/cu/cursor/package.nix            | 109 ++++++++++++++++++
 pkgs/by-name/cu/cursor/sources.json           |  18 +++
 pkgs/by-name/cu/cursor/update.sh              |  43 +++++++
 pkgs/by-name/t3/t3code/package.nix            |   4 +-
 pkgs/top-level/aliases.nix                    |   3 +
 pkgs/top-level/all-packages.nix               |  10 +-
 11 files changed, 187 insertions(+), 175 deletions(-)
 delete mode 100644 pkgs/by-name/co/code-cursor/package.nix
 delete mode 100644 pkgs/by-name/co/code-cursor/sources.json
 delete mode 100755 pkgs/by-name/co/code-cursor/update.sh
 create mode 100644 pkgs/by-name/cu/cursor/package.nix
 create mode 100644 pkgs/by-name/cu/cursor/sources.json
 create mode 100755 pkgs/by-name/cu/cursor/update.sh

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 15365b49c57e..620c3f82a6f5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -62,6 +62,9 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The `code-cursor` package attribute has been renamed to `cursor` to match upstream branding and `pname`.
+  Compatibility aliases `code-cursor`, `code-cursor-fhs`, and `code-cursor-fhsWithPackages` remain with warnings.
+
 - `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
 
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
diff --git a/pkgs/applications/editors/vscode/with-extensions.nix b/pkgs/applications/editors/vscode/with-extensions.nix
index e64f0beea2df..a045937127a0 100644
--- a/pkgs/applications/editors/vscode/with-extensions.nix
+++ b/pkgs/applications/editors/vscode/with-extensions.nix
@@ -52,7 +52,7 @@
 
 let
   inherit (vscode) executableName longName;
-  # The wrapped editor may override `iconName` (e.g. code-cursor, windsurf,
+  # The wrapped editor may override `iconName` (e.g. cursor, windsurf,
   # kiro and antigravity-ide all set it to a name without the `vs` prefix). Read
   # the real value from the package, falling back to the generic.nix default for
   # editors built before `iconName` was exposed via passthru.
diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
deleted file mode 100644
index 419426e61a34..000000000000
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildVscode,
-  fetchurl,
-  appimageTools,
-  undmg,
-  commandLineArgs ? "",
-  useVSCodeRipgrep ? stdenv.hostPlatform.isDarwin,
-}:
-
-let
-  inherit (stdenv) hostPlatform;
-
-  sourcesJson = lib.importJSON ./sources.json;
-  sources = lib.mapAttrs (
-    _: info:
-    fetchurl {
-      inherit (info) url hash;
-    }
-  ) sourcesJson.sources;
-
-  source = sources.${hostPlatform.system};
-in
-(buildVscode rec {
-  inherit commandLineArgs useVSCodeRipgrep;
-  inherit (sourcesJson) version;
-  # Cursor reports vscode >= 1.122 but still ships @vscode/ripgrep.
-  # Capping the build-time vscodeVersion avoids modifying the notarized app bundle on Darwin.
-  vscodeVersion =
-    if lib.versionAtLeast sourcesJson.vscodeVersion "1.122.0" then
-      "1.121.0"
-    else
-      sourcesJson.vscodeVersion;
-
-  pname = "cursor";
-
-  executableName = "cursor";
-  longName = "Cursor";
-  shortName = "cursor";
-  libraryName = "cursor";
-  iconName = "cursor";
-
-  src =
-    if hostPlatform.isLinux then
-      appimageTools.extract {
-        inherit pname version;
-        src = source;
-      }
-    else
-      source;
-
-  # for unpacking the DMG
-  extraNativeBuildInputs = lib.optionals hostPlatform.isDarwin [ undmg ];
-
-  sourceRoot =
-    if hostPlatform.isLinux then "${pname}-${version}-extracted/usr/share/cursor" else "Cursor.app";
-
-  tests = { };
-
-  updateScript = ./update.sh;
-
-  # Editing the `cursor` binary within the app bundle causes the bundle's signature
-  # to be invalidated, which prevents launching starting with macOS Ventura, because Cursor is notarized.
-  # See https://eclecticlight.co/2022/06/17/app-security-changes-coming-in-ventura/ for more information.
-  dontFixup = stdenv.hostPlatform.isDarwin;
-
-  # Cursor ships a launcher script that resolves its own VSCODE_PATH.
-  patchVSCodePath = false;
-
-  meta = {
-    description = "AI-powered code editor built on vscode";
-    homepage = "https://cursor.com";
-    changelog = "https://cursor.com/changelog";
-    license = lib.licenses.unfree;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      aspauldingcode
-      prince213
-      qweered
-    ];
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-    ]
-    ++ lib.platforms.darwin;
-    mainProgram = "cursor";
-  };
-}).overrideAttrs
-  (oldAttrs: {
-    autoPatchelfIgnoreMissingDeps =
-      (oldAttrs.autoPatchelfIgnoreMissingDeps or [ ])
-      ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl) [
-        "libc.musl-*.so.*" # musl-based node modules are not used on glibc systems
-      ];
-
-    preFixup =
-      (oldAttrs.preFixup or "")
-      + lib.optionalString hostPlatform.isLinux ''
-        sed -i '/^Keywords=/a MimeType=application/x-cursor-workspace;' \
-          $out/share/applications/cursor.desktop
-      '';
-    postInstall =
-      (oldAttrs.postInstall or "")
-      + lib.optionalString hostPlatform.isLinux ''
-        install -Dm644 ../mime/packages/cursor-workspace.xml -t $out/share/mime/packages
-        rm -f $out/lib/cursor/resources/appimageupdatetool.AppImage
-      '';
-  })
diff --git a/pkgs/by-name/co/code-cursor/sources.json b/pkgs/by-name/co/code-cursor/sources.json
deleted file mode 100644
index a77ef572e61e..000000000000
--- a/pkgs/by-name/co/code-cursor/sources.json
+++ /dev/null
@@ -1,18 +0,0 @@
-{
-  "version": "3.12.17",
-  "vscodeVersion": "1.128.0",
-  "sources": {
-    "x86_64-linux": {
-      "url": "https://downloads.cursor.com/production/0fb762053c34788bb7760d5673f8a6d4c8589d52/linux/x64/Cursor-3.12.17-x86_64.AppImage",
-      "hash": "sha256-Fu00p0vaLNOl9wbGgtseLwhseXxmIQMyyhlNF7VZ+qM="
-    },
-    "aarch64-linux": {
-      "url": "https://downloads.cursor.com/production/0fb762053c34788bb7760d5673f8a6d4c8589d52/linux/arm64/Cursor-3.12.17-aarch64.AppImage",
-      "hash": "sha256-/r6lFrSq7aSefGvOWqLw/YmyUy3VocaWRyOUHoHuSeM="
-    },
-    "aarch64-darwin": {
-      "url": "https://downloads.cursor.com/production/0fb762053c34788bb7760d5673f8a6d4c8589d52/darwin/arm64/Cursor-darwin-arm64.dmg",
-      "hash": "sha256-WaUBglq+Jqa1Cn0sx62ccbBSKhYiBz1u1PjdHxcfQKE="
-    }
-  }
-}
diff --git a/pkgs/by-name/co/code-cursor/update.sh b/pkgs/by-name/co/code-cursor/update.sh
deleted file mode 100755
index da907c7aa003..000000000000
--- a/pkgs/by-name/co/code-cursor/update.sh
+++ /dev/null
@@ -1,43 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq coreutils nix _7zz
-# shellcheck shell=bash
-set -euo pipefail
-
-cd -- "$(dirname "${BASH_SOURCE[0]}")"
-
-META=$(curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/linux-x64/cursor")
-VERSION=$(jq -r '.version' <<< "$META")
-CURRENT=$(jq -r '.version' sources.json)
-
-[[ "$VERSION" == "$CURRENT" ]] && { echo "Already up to date ($VERSION)"; exit 0; }
-
-SOURCES="{}"
-VSCODE=""
-
-for pair in \
-  x86_64-linux:linux-x64 \
-  aarch64-linux:linux-arm64 \
-  aarch64-darwin:darwin-arm64
-do
-  IFS=: read -r sys platform <<< "$pair"
-  meta=$(curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/$platform/cursor")
-  version=$(jq -r '.version' <<< "$meta")
-
-  [[ "$version" != "$VERSION" ]] && { echo "Version mismatch: $sys has $version, expected $VERSION"; exit 1; }
-
-  url=$(jq -r '.downloadUrl' <<< "$meta")
-
-  { read -r hash; read -r path; } < <(nix-prefetch-url --print-path "$url")
-
-  sri=$(nix-hash --type sha256 --to-sri "$hash")
-
-  if [[ "$sys" == "x86_64-linux" ]]; then
-    VSCODE=$(7zz x -so "$path" "usr/share/cursor/resources/app/product.json" 2>/dev/null | jq -r '.vscodeVersion')
-  fi
-
-  SOURCES=$(jq -n --argjson src "$SOURCES" --arg sys "$sys" --arg url "$url" --arg hash "$sri" \
-    '$src + {($sys): {url: $url, hash: $hash}}')
-done
-
-jq -n --arg v "$VERSION" --arg vs "$VSCODE" --argjson s "$SOURCES" \
-  '{version: $v, vscodeVersion: $vs, sources: $s}' > sources.json
diff --git a/pkgs/by-name/cu/cursor/package.nix b/pkgs/by-name/cu/cursor/package.nix
new file mode 100644
index 000000000000..419426e61a34
--- /dev/null
+++ b/pkgs/by-name/cu/cursor/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  buildVscode,
+  fetchurl,
+  appimageTools,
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
+  inherit (sourcesJson) version;
+  # Cursor reports vscode >= 1.122 but still ships @vscode/ripgrep.
+  # Capping the build-time vscodeVersion avoids modifying the notarized app bundle on Darwin.
+  vscodeVersion =
+    if lib.versionAtLeast sourcesJson.vscodeVersion "1.122.0" then
+      "1.121.0"
+    else
+      sourcesJson.vscodeVersion;
+
+  pname = "cursor";
+
+  executableName = "cursor";
+  longName = "Cursor";
+  shortName = "cursor";
+  libraryName = "cursor";
+  iconName = "cursor";
+
+  src =
+    if hostPlatform.isLinux then
+      appimageTools.extract {
+        inherit pname version;
+        src = source;
+      }
+    else
+      source;
+
+  # for unpacking the DMG
+  extraNativeBuildInputs = lib.optionals hostPlatform.isDarwin [ undmg ];
+
+  sourceRoot =
+    if hostPlatform.isLinux then "${pname}-${version}-extracted/usr/share/cursor" else "Cursor.app";
+
+  tests = { };
+
+  updateScript = ./update.sh;
+
+  # Editing the `cursor` binary within the app bundle causes the bundle's signature
+  # to be invalidated, which prevents launching starting with macOS Ventura, because Cursor is notarized.
+  # See https://eclecticlight.co/2022/06/17/app-security-changes-coming-in-ventura/ for more information.
+  dontFixup = stdenv.hostPlatform.isDarwin;
+
+  # Cursor ships a launcher script that resolves its own VSCODE_PATH.
+  patchVSCodePath = false;
+
+  meta = {
+    description = "AI-powered code editor built on vscode";
+    homepage = "https://cursor.com";
+    changelog = "https://cursor.com/changelog";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      aspauldingcode
+      prince213
+      qweered
+    ];
+    platforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ]
+    ++ lib.platforms.darwin;
+    mainProgram = "cursor";
+  };
+}).overrideAttrs
+  (oldAttrs: {
+    autoPatchelfIgnoreMissingDeps =
+      (oldAttrs.autoPatchelfIgnoreMissingDeps or [ ])
+      ++ lib.optionals (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl) [
+        "libc.musl-*.so.*" # musl-based node modules are not used on glibc systems
+      ];
+
+    preFixup =
+      (oldAttrs.preFixup or "")
+      + lib.optionalString hostPlatform.isLinux ''
+        sed -i '/^Keywords=/a MimeType=application/x-cursor-workspace;' \
+          $out/share/applications/cursor.desktop
+      '';
+    postInstall =
+      (oldAttrs.postInstall or "")
+      + lib.optionalString hostPlatform.isLinux ''
+        install -Dm644 ../mime/packages/cursor-workspace.xml -t $out/share/mime/packages
+        rm -f $out/lib/cursor/resources/appimageupdatetool.AppImage
+      '';
+  })
diff --git a/pkgs/by-name/cu/cursor/sources.json b/pkgs/by-name/cu/cursor/sources.json
new file mode 100644
index 000000000000..a77ef572e61e
--- /dev/null
+++ b/pkgs/by-name/cu/cursor/sources.json
@@ -0,0 +1,18 @@
+{
+  "version": "3.12.17",
+  "vscodeVersion": "1.128.0",
+  "sources": {
+    "x86_64-linux": {
+      "url": "https://downloads.cursor.com/production/0fb762053c34788bb7760d5673f8a6d4c8589d52/linux/x64/Cursor-3.12.17-x86_64.AppImage",
+      "hash": "sha256-Fu00p0vaLNOl9wbGgtseLwhseXxmIQMyyhlNF7VZ+qM="
+    },
+    "aarch64-linux": {
+      "url": "https://downloads.cursor.com/production/0fb762053c34788bb7760d5673f8a6d4c8589d52/linux/arm64/Cursor-3.12.17-aarch64.AppImage",
+      "hash": "sha256-/r6lFrSq7aSefGvOWqLw/YmyUy3VocaWRyOUHoHuSeM="
+    },
+    "aarch64-darwin": {
+      "url": "https://downloads.cursor.com/production/0fb762053c34788bb7760d5673f8a6d4c8589d52/darwin/arm64/Cursor-darwin-arm64.dmg",
+      "hash": "sha256-WaUBglq+Jqa1Cn0sx62ccbBSKhYiBz1u1PjdHxcfQKE="
+    }
+  }
+}
diff --git a/pkgs/by-name/cu/cursor/update.sh b/pkgs/by-name/cu/cursor/update.sh
new file mode 100755
index 000000000000..da907c7aa003
--- /dev/null
+++ b/pkgs/by-name/cu/cursor/update.sh
@@ -0,0 +1,43 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq coreutils nix _7zz
+# shellcheck shell=bash
+set -euo pipefail
+
+cd -- "$(dirname "${BASH_SOURCE[0]}")"
+
+META=$(curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/linux-x64/cursor")
+VERSION=$(jq -r '.version' <<< "$META")
+CURRENT=$(jq -r '.version' sources.json)
+
+[[ "$VERSION" == "$CURRENT" ]] && { echo "Already up to date ($VERSION)"; exit 0; }
+
+SOURCES="{}"
+VSCODE=""
+
+for pair in \
+  x86_64-linux:linux-x64 \
+  aarch64-linux:linux-arm64 \
+  aarch64-darwin:darwin-arm64
+do
+  IFS=: read -r sys platform <<< "$pair"
+  meta=$(curl -fsSL "https://api2.cursor.sh/updates/api/download/stable/$platform/cursor")
+  version=$(jq -r '.version' <<< "$meta")
+
+  [[ "$version" != "$VERSION" ]] && { echo "Version mismatch: $sys has $version, expected $VERSION"; exit 1; }
+
+  url=$(jq -r '.downloadUrl' <<< "$meta")
+
+  { read -r hash; read -r path; } < <(nix-prefetch-url --print-path "$url")
+
+  sri=$(nix-hash --type sha256 --to-sri "$hash")
+
+  if [[ "$sys" == "x86_64-linux" ]]; then
+    VSCODE=$(7zz x -so "$path" "usr/share/cursor/resources/app/product.json" 2>/dev/null | jq -r '.vscodeVersion')
+  fi
+
+  SOURCES=$(jq -n --argjson src "$SOURCES" --arg sys "$sys" --arg url "$url" --arg hash "$sri" \
+    '$src + {($sys): {url: $url, hash: $hash}}')
+done
+
+jq -n --arg v "$VERSION" --arg vs "$VSCODE" --argjson s "$SOURCES" \
+  '{version: $v, vscodeVersion: $vs, sources: $s}' > sources.json
diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 6352c9047ff7..372314e0668d 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -13,7 +13,7 @@
   enableCodex ? true,
   codex,
   enableCursor ? false,
-  code-cursor,
+  cursor,
   enableCursorCli ? false,
   cursor-cli,
   enableGitHub ? true,
@@ -37,7 +37,7 @@ let
     ++ lib.optionals enableBitbucket [ bitbucket-cli ]
     ++ lib.optionals enableClaude [ claude-code ]
     ++ lib.optionals enableCodex [ codex ]
-    ++ lib.optionals enableCursor [ code-cursor ]
+    ++ lib.optionals enableCursor [ cursor ]
     ++ lib.optionals enableCursorCli [ cursor-cli ]
     ++ lib.optionals enableGitHub [ gh ]
     ++ lib.optionals enableGit [ git ]
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 92910ed3e139..a341b1354148 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -556,6 +556,9 @@ mapAliases {
   code-browser-gtk2 = throw "'code-browser-gtk2' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-gtk = throw "'code-browser-gtk' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   code-browser-qt = throw "'code-browser-qt' has been removed, as it was broken since 22.11"; # Added 2025-08-22
+  code-cursor = warnAlias "'code-cursor' has been renamed to 'cursor'" cursor; # Added 2026-07-19
+  code-cursor-fhs = warnAlias "'code-cursor-fhs' has been renamed to 'cursor-fhs'" cursor-fhs; # Added 2026-07-19
+  code-cursor-fhsWithPackages = warnAlias "'code-cursor-fhsWithPackages' has been renamed to 'cursor-fhsWithPackages'" cursor-fhsWithPackages; # Added 2026-07-19
   CoinMP = throw "'CoinMP' has been renamed to/replaced by 'coinmp'"; # Converted to throw 2025-10-27
   collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Addd 2025-08-08
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cdb5c6198cf..7767fd9f9129 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9645,8 +9645,14 @@ with pkgs;
   antigravity-fhs = antigravity.fhs;
   antigravity-fhsWithPackages = antigravity.fhsWithPackages;
 
-  code-cursor-fhs = code-cursor.fhs;
-  code-cursor-fhsWithPackages = code-cursor.fhsWithPackages;
+  cursor-fhs = cursor.fhs.overrideAttrs {
+    strictDeps = true;
+  };
+  cursor-fhsWithPackages =
+    f:
+    (cursor.fhsWithPackages f).overrideAttrs {
+      strictDeps = true;
+    };
   kiro-fhs = kiro.fhs;
   kiro-fhsWithPackages = kiro.fhsWithPackages;
 
