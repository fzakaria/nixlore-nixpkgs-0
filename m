From: "kkimdev" <503414+kkimdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/44] opencode-desktop: fix desktop file name and StartupWMClass to match app_id
Date: Sat, 07 Nov 2026 05:36:36 +0000
Message-ID: <584289.patch.c87c054b6380@nixpkgs.nixlore.dev>
In-Reply-To: <584289@nixpkgs.nixlore.dev>
References: <584289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584289/commits/c87c054b6380d4aa7c6e557b582f9bba317d784e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Electron app sets its application ID to 'ai.opencode.desktop' via
app.setAppUserModelId(), but the nixpkgs desktop file used
name='opencode-desktop' with StartupWMClass='OpenCode'.

This mismatch caused desktop environments (especially ChromeOS
Crostini/sommelier-rs) to fail associating the running window with the
launcher icon.

Fix both values to match the app_id set by the upstream Electron app,
aligning with the electron-builder config which already generates the
desktop file as 'ai.opencode.desktop.desktop' with the correct
StartupWMClass.

Assisted-by: opencode <model-gateway/opencode/deepseek-v4-flash-free>
(cherry picked from commit 99f3e057bb3ea44ad2f5ba6fe78ef6413a6cfc03)
---
 pkgs/by-name/op/opencode-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 231b57004859..abda343527ab 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -124,11 +124,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   desktopItems = lib.optional stdenvNoCC.hostPlatform.isLinux (makeDesktopItem {
-    name = "opencode-desktop";
+    name = "ai.opencode.desktop";
     desktopName = "OpenCode";
     exec = "opencode-desktop %U";
     icon = "opencode-desktop";
-    startupWMClass = "OpenCode";
+    startupWMClass = "ai.opencode.desktop";
     categories = [ "Development" ];
     mimeTypes = [ "x-scheme-handler/opencode" ];
   });
