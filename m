From: "Andy Zhang" <zh4ng@noreply.codeberg.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beeper: harden update disabling
Date: Mon, 10 Aug 2026 00:22:09 +0000
Message-ID: <550954.patch.705635d59349@nixpkgs.nixlore.dev>
In-Reply-To: <550954@nixpkgs.nixlore.dev>
References: <550954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550954/commits/705635d59349f157414f0051c870899210ca83a6
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Block user-triggered checks at Beeper's updater entry point instead of
patching electron-updater's download implementation. Make the minified
source rewrites fail loudly and remove the stale About CSS and unused
--no-update flag.

Assisted-by: OpenAI Codex (GPT-5.6 Sol)
---
 pkgs/by-name/be/beeper/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 0678725f2fe9..749a0f6bc859 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -50,14 +50,16 @@ let
       linuxConfigFilename=$appRoot/build/main/linux-*.mjs
       echo "export function registerLinuxConfig() {}" > $linuxConfigFilename
 
-      # disable auto update
-      sed -i 's/c=d??{},p=c.hw_acceleration??!0/c={...(d??{}),auto_update_disabled:true},p=c.hw_acceleration??!0/g' $appRoot/build/main/index-*.mjs
-
-      # prevent updates
-      sed -i -E 's/executeDownload\([^)]+\)\{/executeDownload(){return;/g' $appRoot/build/main/main-entry-*.mjs
-
-      # hide version status element on about page otherwise an error message is shown
-      sed -i '$ a\.subview-prefs-about > div:nth-child(2) {display: none;}' $appRoot/build-browser/*.css
+      # Disable scheduled update checks.
+      autoUpdateConfigFilename=$(
+        grep -lF 'c=d??{},p=c.hw_acceleration??!0' $appRoot/build/main/index-*.mjs
+      )
+      substituteInPlace "$autoUpdateConfigFilename" \
+        --replace-fail 'c=d??{},p=c.hw_acceleration??!0' 'c={...(d??{}),auto_update_disabled:true},p=c.hw_acceleration??!0'
+
+      # Disable user-triggered update checks, which ignore auto_update_disabled.
+      substituteInPlace $appRoot/build/main/main-entry-*.mjs \
+        --replace-fail 'async checkForUpdates(r=!1){' 'async checkForUpdates(r=!1){return;'
     '';
   };
 in
@@ -75,7 +77,7 @@ appimageTools.wrapAppImage {
 
     . ${makeWrapper}/nix-support/setup-hook
     wrapProgram $out/bin/beeper \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set APPIMAGE beeper \
       --run 'exec >/dev/null' # as recommended in #486164
   '';
