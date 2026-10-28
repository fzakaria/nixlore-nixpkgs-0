From: "Peter Bittner" <peter@painless.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recordly: fix missing wallpaper thumbnails
Date: Wed, 28 Oct 2026 21:44:37 +0000
Message-ID: <580246.patch.b948a5cd0a05@nixpkgs.nixlore.dev>
In-Reply-To: <580246@nixpkgs.nixlore.dev>
References: <580246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580246/commits/b948a5cd0a05dfbebeb4cdfd9784b92fd574409b
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the built-in wallpapers in the editor's sidebar, which showed up
as broken images. Recordly looks for its bundled wallpapers in the
right place only when it believes it runs as an installed app. Started
through the Electron shared by nixpkgs, it assumes it runs from a
development checkout instead and looks in the wrong folder. The
package now points it to the folder where the wallpapers are
installed.
---
 pkgs/by-name/re/recordly/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/re/recordly/package.nix b/pkgs/by-name/re/recordly/package.nix
index 2d5854f66939..9d9e1c22b8d7 100644
--- a/pkgs/by-name/re/recordly/package.nix
+++ b/pkgs/by-name/re/recordly/package.nix
@@ -32,6 +32,16 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-GvW+VOaRyWVd2MMu9VRVQIktswGgeFJFpQVM5U+2PCw=";
 
+  # Running the asar through nixpkgs' electron leaves app.isPackaged false, so
+  # point the asset lookups at the wallpapers electron-builder places next to it.
+  postPatch = ''
+    substituteInPlace electron/ipc/project/manager.ts \
+      --replace-fail 'path.join(app.getAppPath(), "public")' \
+                     'path.join(path.dirname(app.getAppPath()), "assets")'
+    substituteInPlace electron/ipc/register/assets.ts \
+      --replace-fail '!app.isPackaged' '!app.getAppPath().endsWith(".asar")'
+  '';
+
   # uiohook-napi ships N-API prebuilts that autoPatchelfHook fixes up, and the
   # remaining install scripts only fetch sources for platforms we do not build.
   npmRebuildFlags = [ "--ignore-scripts" ];
