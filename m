From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xjump-sdl: init at 3.0.7
Date: Mon, 23 Mar 2026 15:51:06 +0000
Message-ID: <502688.patch.87bd3583b538@nixpkgs.nixlore.dev>
In-Reply-To: <502688@nixpkgs.nixlore.dev>
References: <502688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502688/commits/87bd3583b53808e060eb8556dd5e5df4602c2b29
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/xj/xjump-sdl/package.nix | 46 +++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix            |  2 +-
 2 files changed, 47 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/xj/xjump-sdl/package.nix

diff --git a/pkgs/by-name/xj/xjump-sdl/package.nix b/pkgs/by-name/xj/xjump-sdl/package.nix
new file mode 100644
index 000000000000..078c5b998c0b
--- /dev/null
+++ b/pkgs/by-name/xj/xjump-sdl/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xjump-sdl";
+  version = "3.0.7";
+
+  src = fetchFromGitHub {
+    owner = "hugomg";
+    repo = "xjump-sdl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BX4i3try4Jv4G7qTHEYJ51deBBS4+CCXgRjOOub45Xo=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ SDL2 ];
+
+  meta = {
+    description = "Jumping game for modern graphical systems";
+    longDescription = ''
+      Xjump is a jumping game where you are in a Falling Tower.
+      The floor you are standing on is sinking with the rest of the building;
+      you will die once the floor gives way (disappears under the bottom of the display).
+      To survive, you have to jump onto the upper floors of the tower.
+      Because the entire tower is sinking, the upper floors will soon collapse too,
+      so you have to keep on jumping!
+
+      This version of Xjump is a re-implementation using SDL instead of Xlib.
+      It features smoother animations (60 FPS with smooth scrolling)
+      and is more compatible with modern graphical systems.
+    '';
+    homepage = "https://github.com/hugomg/xjump-sdl";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    mainProgram = "xjump";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 7a784c230559..689614681818 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -3034,7 +3034,7 @@ mapAliases {
   xhtml1 = throw "'xhtml1' has been removed because it was superseded in 2018"; # Added 2026-07-24
   xhyve = throw "'xhyve' has been removed because x86_64-darwin is no longer supported"; # Added 2026-10-26
   xinput_calibrator = xinput-calibrator; # Added 2025-08-28
-  xjump = throw "'xjump' has been removed as it is unmaintained"; # Added 2025-08-22
+  xjump = throw "'xjump' has been removed as it is unmaintained, consider using its reimplementation xjump-sdl"; # Added 2025-08-22
   xkeyboardconfig = xkeyboard-config; # Added 2026-02-04
   xkeyboardconfig_custom = xkeyboard-config_custom; # Added 2026-01-19
   xloadimage = throw "'xloadimage' has been removed as it was unmaintained upstream"; # Added 2026-05-05
