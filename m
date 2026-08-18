From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discordchatexporter-desktop: fix build and support darwin app bundle
Date: Tue, 18 Aug 2026 01:58:36 +0000
Message-ID: <553777.patch.692bec9edf33@nixpkgs.nixlore.dev>
In-Reply-To: <553777@nixpkgs.nixlore.dev>
References: <553777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553777/commits/692bec9edf331a32d5911da5431b30f6afcdd499
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

discordchatexporter-desktop: migrate to gitUpdater

discordchatexporter-desktop: sub in place instead of patch
---
 .../discordchatexporter-desktop/package.nix   | 86 +++++++++++++++++--
 .../settings-path.patch                       | 19 ----
 .../di/discordchatexporter-desktop/updater.sh | 15 ----
 3 files changed, 78 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/di/discordchatexporter-desktop/settings-path.patch
 delete mode 100755 pkgs/by-name/di/discordchatexporter-desktop/updater.sh

diff --git a/pkgs/by-name/di/discordchatexporter-desktop/package.nix b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
index 4317f866be48..1d1f82b39b31 100644
--- a/pkgs/by-name/di/discordchatexporter-desktop/package.nix
+++ b/pkgs/by-name/di/discordchatexporter-desktop/package.nix
@@ -1,8 +1,23 @@
 {
   lib,
+  stdenv,
   buildDotnetModule,
   dotnetCorePackages,
   fetchFromGitHub,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  makeDesktopItem,
+  makeBinaryWrapper,
+  gitUpdater,
+  _experimental-update-script-combinators,
+  libGL,
+  libx11,
+  libxcursor,
+  libxext,
+  libxi,
+  libxrandr,
+  libice,
+  libsm,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -23,13 +38,71 @@ buildDotnetModule (finalAttrs: {
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
   dotnet-runtime = dotnetCorePackages.runtime_10_0;
 
-  patches = [ ./settings-path.patch ];
+  dotnetBuildFlags = [
+    "-p:CSharpier_Bypass=true"
+    "-p:FirstTargetFrameworks=workaround-for-csharpier-pr-1696"
+  ];
 
-  postFixup = ''
-    ln -s $out/bin/DiscordChatExporter $out/bin/discordchatexporter
+  executables = [ "DiscordChatExporter" ];
+
+  postPatch = ''
+    substituteInPlace DiscordChatExporter.Gui/StartOptions.cs \
+      --replace-fail 'AppContext.BaseDirectory' 'Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "discordchatexporter")'
+  '';
+
+  nativeBuildInputs = [
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+    makeBinaryWrapper
+  ];
+
+  runtimeDeps = lib.optionals stdenv.hostPlatform.isLinux [
+    libGL
+    libx11
+    libxcursor
+    libxext
+    libxi
+    libxrandr
+    libice
+    libsm
+  ];
+
+  postInstall = ''
+    install -Dm444 $src/favicon.png \
+      $out/share/icons/hicolor/256x256/apps/discordchatexporter.png
   '';
 
-  passthru.updateScript = ./updater.sh;
+  postFixup =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      ln -sf $out/bin/DiscordChatExporter $out/bin/discordchatexporter
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      rm $out/Applications/DiscordChatExporter.app/Contents/MacOS/DiscordChatExporter
+      makeBinaryWrapper $out/bin/DiscordChatExporter $out/Applications/DiscordChatExporter.app/Contents/MacOS/DiscordChatExporter
+    '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "discordchatexporter";
+      desktopName = "DiscordChatExporter";
+      comment = finalAttrs.meta.description;
+      exec = "DiscordChatExporter";
+      icon = "discordchatexporter";
+      categories = [
+        "Network"
+        "Chat"
+      ];
+    })
+  ];
+
+  passthru = {
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { }).command
+      (finalAttrs.passthru.fetch-deps)
+    ];
+  };
 
   meta = {
     changelog = "https://github.com/Tyrrrz/DiscordChatExporter/releases/tag/${finalAttrs.version}";
@@ -42,9 +115,6 @@ buildDotnetModule (finalAttrs: {
       willow
       philocalyst
     ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/di/discordchatexporter-desktop/settings-path.patch b/pkgs/by-name/di/discordchatexporter-desktop/settings-path.patch
deleted file mode 100644
index bbe872b25137..000000000000
--- a/pkgs/by-name/di/discordchatexporter-desktop/settings-path.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/DiscordChatExporter.Gui/StartOptions.cs b/DiscordChatExporter.Gui/StartOptions.cs
-index d17752a..8df18c8 100644
---- a/DiscordChatExporter.Gui/StartOptions.cs
-+++ b/DiscordChatExporter.Gui/StartOptions.cs
-@@ -21,7 +21,13 @@ public partial class StartOptions
-                     ? Path.EndsInDirectorySeparator(path) || Directory.Exists(path)
-                         ? Path.Combine(path, "Settings.dat")
-                         : path
--                    : Path.Combine(AppContext.BaseDirectory, "Settings.dat"),
-+                    : Path.Combine(
-+                        System.IO.Path.Combine(
-+                            Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData),
-+                            "discordchatexporter"
-+                        ),
-+                        "Settings.dat"
-+                    ),
-             IsAutoUpdateAllowed = !(
-                 Environment.GetEnvironmentVariable("DISCORDCHATEXPORTER_ALLOW_AUTO_UPDATE")
-                     is { } env
diff --git a/pkgs/by-name/di/discordchatexporter-desktop/updater.sh b/pkgs/by-name/di/discordchatexporter-desktop/updater.sh
deleted file mode 100755
index 327db92945ad..000000000000
--- a/pkgs/by-name/di/discordchatexporter-desktop/updater.sh
+++ /dev/null
@@ -1,15 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq common-updater-scripts
-set -eo pipefail
-cd "$(dirname "${BASH_SOURCE[0]}")"
-
-new_version="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/tyrrrz/DiscordChatExporter/releases?per_page=1" | jq -r '.[0].name')"
-old_version="$(sed -nE 's/\s*version = "(.*)".*/\1/p' ./package.nix)"
-if [[ "$new_version" == "$old_version" ]]; then
-  echo "Up to date"
-  exit 0
-fi
-
-cd ../../../..
-update-source-version discordchatexporter-desktop "$new_version" --file=./pkgs/by-name/di/discordchatexporter-desktop/package.nix
-$(nix-build -A discordchatexporter-desktop.fetch-deps --no-out-link)
