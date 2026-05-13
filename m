From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mesa-demos: split out essential utilities as mesa-utils
Date: Wed, 13 May 2026 22:59:51 +0000
Message-ID: <519946.patch.46eab8fa7c24@nixpkgs.nixlore.dev>
In-Reply-To: <519946@nixpkgs.nixlore.dev>
References: <519946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519946/commits/46eab8fa7c249810790ca129b2532b85602db7b2
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A single mesa-demos build now produces two outputs (`out` and `utils`),
and a new top-level `mesa-utils` package re-exposes the `utils` output
via `symlinkJoin` with its own pname, description, and
`mainProgram = "glxinfo"`.

The `utils` output contains the 16 binaries Arch ships in mesa-utils
(glxinfo, glxgears, eglinfo, vkgears, and the egl*, es2*, xegl* family),
moved out of `$out/bin/` in postInstall via `moveToOutput`. Each moved
binary is symlinked back into `$out/bin/` for backwards compatibility,
so existing consumers of `mesa-demos` keep working unchanged.

The postInstall loop guards each move on the source binary's existence,
so platform-disabled binaries (e.g. no vkgears on Darwin, no wayland
binaries without wayland) don't break the build.

The `glxinfo` alias throw is updated to redirect to mesa-utils.

Assisted-by: claude-code with claude-opus-4-7[1m]-xhigh
---
 pkgs/by-name/me/mesa-demos/package.nix | 22 ++++++++++++++++++++++
 pkgs/by-name/me/mesa-utils/package.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/aliases.nix             |  2 +-
 3 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/me/mesa-utils/package.nix

diff --git a/pkgs/by-name/me/mesa-demos/package.nix b/pkgs/by-name/me/mesa-demos/package.nix
index 82079c20c6a9..0cd53c9b4274 100644
--- a/pkgs/by-name/me/mesa-demos/package.nix
+++ b/pkgs/by-name/me/mesa-demos/package.nix
@@ -31,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-MEaj0mp7BRr3690lel8jv+sWDK1u2VIynN/x6fHtSWs=";
   };
 
+  outputs = [
+    "out"
+    "utils"
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
@@ -65,6 +70,23 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "wayland" (lib.meta.availableOn stdenv.hostPlatform wayland))
   ];
 
+  # Split the essential utilities into a `utils` output (re-exposed top-level
+  # as `mesa-utils`). For backwards compatibility, symlink them back into
+  # `$out/bin/` so existing consumers of `mesa-demos` keep working unchanged.
+  postInstall = ''
+    for bin in \
+      eglinfo eglgears_wayland eglgears_x11 eglkms \
+      egltri_wayland egltri_x11 peglgears xeglgears xeglthreads \
+      es2_info es2gears_wayland es2gears_x11 es2tri \
+      glxinfo glxgears \
+      vkgears; do
+      if [ -e "$out/bin/$bin" ]; then
+        moveToOutput "bin/$bin" "$utils"
+        ln -s "$utils/bin/$bin" "$out/bin/$bin"
+      fi
+    done
+  '';
+
   meta = {
     inherit (mesa.meta) homepage platforms;
     description = "Collection of demos and test programs for OpenGL and Mesa";
diff --git a/pkgs/by-name/me/mesa-utils/package.nix b/pkgs/by-name/me/mesa-utils/package.nix
new file mode 100644
index 000000000000..45edf8484aad
--- /dev/null
+++ b/pkgs/by-name/me/mesa-utils/package.nix
@@ -0,0 +1,23 @@
+{
+  mesa-demos,
+  symlinkJoin,
+}:
+
+# Top-level package exposing the essential Mesa utility binaries (glxinfo,
+# glxgears, eglinfo, vkgears, etc.) from the `utils` output of mesa-demos.
+# Provided as a separate attribute so consumers that only need the utilities
+# can avoid the full mesa-demos closure.
+symlinkJoin {
+  pname = "mesa-utils";
+  inherit (mesa-demos) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  paths = [ mesa-demos.utils ];
+
+  meta = mesa-demos.meta // {
+    description = "Essential Mesa utilities (glxinfo, glxgears, eglinfo, vkgears, etc.)";
+    mainProgram = "glxinfo";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1150da98a4da..11a8d4b9192c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1016,7 +1016,7 @@ mapAliases {
   glfw-wayland-minecraft = throw "'glfw-wayland-minecraft' has been renamed to/replaced by 'glfw3-minecraft'"; # Converted to throw 2025-10-27
   globalprotect-openconnect = throw "'globalprotect-openconnect' was removed because it was unmaintained in Nixpkgs and needed upgrading to the Tauri rewrite, as the old version depends on the removed Qt 5 WebEngine"; # Added 2026-04-26
   glom = throw "'glom' has been removed as it was archived upstream and depended on libsoup 2.4"; # Added 2026-06-07
-  glxinfo = throw "'glxinfo' has been renamed to/replaced by 'mesa-demos'"; # Converted to throw 2025-10-27
+  glxinfo = throw "'glxinfo' has been renamed to/replaced by 'mesa-utils'"; # Converted to throw 2025-10-27
   gmnisrv = throw "'gmnisrv' has been removed due to lack of maintenance upstream"; # Added 2025-06-07
   gmu = throw "'gmu' has been removed as it was broken and unmaintained in Nixpkgs"; # Added 2026-04-04
   gnat11 = throw "gnat11 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2025-08-08
