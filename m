From: "Alexander Nikolaev" <alexander.nikolaev@tii.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3: use yad instead of zenity to reduce closure size
Date: Wed, 11 Feb 2026 14:25:36 +0000
Message-ID: <489428.patch.4d99555f2643@nixpkgs.nixlore.dev>
In-Reply-To: <489428@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428/commits/4d99555f2643534ca8e9307b0258c4628af1756b
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander Nikolaev <alexander.nikolaev@tii.ae>
---
 pkgs/by-name/sd/sdl3/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index b61ee3d47ba2..55fdc23fd41c 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -38,7 +38,7 @@
   vulkan-loader,
   wayland,
   wayland-scanner,
-  zenity,
+  yad,
   # for passthru.tests
   SDL_compat,
   sdl2-compat,
@@ -92,11 +92,10 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace test/CMakeLists.txt \
         --replace-fail 'set(noninteractive_timeout 10)' 'set(noninteractive_timeout 30)'
     ''
+    # Use `yad` -- gtk3 fork of zenity, to not increase closure size unnecessarily with gtk4
     + lib.optionalString waylandSupport ''
-      substituteInPlace src/dialog/unix/SDL_zenitymessagebox.c \
-        --replace-fail '"zenity"' '"${lib.getExe zenity}"'
-      substituteInPlace src/dialog/unix/SDL_zenitydialog.c \
-        --replace-fail '"zenity"' '"${lib.getExe zenity}"'
+      substituteInPlace src/dialog/unix/{SDL_zenitydialog,SDL_zenitymessagebox}.c \
+        --replace-fail '"zenity"' '"${lib.getExe yad}"'
     ''
     # https://github.com/libsdl-org/SDL/issues/14805
     + lib.optionalString vulkanSupport ''
