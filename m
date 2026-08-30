From: "Holiu618" <165534185+Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ytdownloader: 3.19.3 -> 3.22.0
Date: Sun, 30 Aug 2026 13:35:54 +0000
Message-ID: <558029.patch.05504d1be9b1@nixpkgs.nixlore.dev>
In-Reply-To: <558029@nixpkgs.nixlore.dev>
References: <558029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558029/commits/05504d1be9b1c71e031b2c807c402ab4dcf5f6e8
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8a795e5cf8c654a1a38e9ed46667068c98f9c59)
---
 pkgs/by-name/yt/ytdownloader/config-dir.patch | 12 +++++-----
 pkgs/by-name/yt/ytdownloader/package.nix      | 22 ++++++++++---------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/yt/ytdownloader/config-dir.patch b/pkgs/by-name/yt/ytdownloader/config-dir.patch
index eb3684a24887..13b6a71a435d 100644
--- a/pkgs/by-name/yt/ytdownloader/config-dir.patch
+++ b/pkgs/by-name/yt/ytdownloader/config-dir.patch
@@ -1,10 +1,9 @@
 --- a/main.js
 +++ b/main.js
-@@ -13,6 +13,15 @@
- const fs = require("fs");
- const path = require("path");
+@@ -19,6 +19,14 @@ const { platform } = require("os");
+ process.env.ELECTRON_DISABLE_SECURITY_WARNINGS = "true";
  autoUpdater.autoDownload = false;
-+
+ 
 +// Set the config directory to XDG_CONFIG_HOME/ytdownloader
 +const xdgConfigHome = process.env.XDG_CONFIG_HOME;
 +let configDir = app.getPath('home') + "/.config/ytdownloader";
@@ -13,6 +12,5 @@
 +}
 +app.setPath ('userData', configDir);
 +
- /**@type {BrowserWindow} */
- let win = null;
- let secondaryWindow = null;
+ const USER_DATA_PATH = app.getPath("userData");
+ const CONFIG_FILE_PATH = path.join(USER_DATA_PATH, "ytdownloader.json");
diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index da7a15d5380c..4b2745ee3307 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -14,16 +14,16 @@ let
 in
 buildNpmPackage rec {
   pname = "ytDownloader";
-  version = "3.19.3";
+  version = "3.22.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "ytDownloader";
     tag = "v${version}";
-    hash = "sha256-6HYVNtjGOQICiby4je3iYG9mPGMEXWTY+87HuUMaA2A=";
+    hash = "sha256-zAHDBLQJa0FFX2esz7jVRnIY6aBwnoGp6Kr2jWDX+lg=";
   };
 
-  npmDepsHash = "sha256-FiWtZBixg7iz/9YgqnhIIG6MYNql7ITOUXH7aBBv7Co=";
+  npmDepsHash = "sha256-J/3m6HN2/gndtTrxf4rwhZtBAQUv1oQYbo8HeNLV8Xw=";
   makeCacheWritable = true;
 
   nativeBuildInputs = [
@@ -55,22 +55,24 @@ buildNpmPackage rec {
   # Otherwise it stores config in ~/.config/Electron
   patches = [ ./config-dir.patch ];
 
-  # Replace hardcoded ffmpeg and ytdlp paths
-  # Also stop it from downloading ytdlp
   postPatch = ''
-    substituteInPlace src/renderer.js \
-      --replace-fail $\{__dirname}/../ffmpeg '${lib.getExe ffmpeg-headless}' \
-      --replace-fail 'path.join(os.homedir(), ".ytDownloader", "ytdlp")' '`${lib.getExe yt-dlp}`' \
-      --replace-fail 'let ytDlpIsPresent = false;' 'let ytDlpIsPresent = true;'
     # Disable auto-updates
     substituteInPlace src/preferences.js \
       --replace-warn 'const autoUpdateDisabled = getId("autoUpdateDisabled");' 'const autoUpdateDisabled = "true";'
   '';
 
   postInstall = ''
+    # Set paths to use system ffmpeg and yt-dlp to prevent downloading
     makeWrapper ${electron}/bin/electron $out/bin/ytdownloader \
         --add-flags $out/lib/node_modules/ytdownloader/main.js \
-        --prefix PATH : ${lib.makeBinPath [ ffmpeg-headless ]}
+        --set YTDOWNLOADER_FFMPEG_PATH "${lib.getExe ffmpeg-headless}" \
+        --set YTDOWNLOADER_YTDLP_PATH "${lib.getExe yt-dlp}" \
+        --prefix PATH : ${
+          lib.makeBinPath [
+            ffmpeg-headless
+            yt-dlp
+          ]
+        }
 
     install -Dm444 assets/images/icon.png $out/share/icons/hicolor/512x512/apps/ytdownloader.png
   '';
