From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xf86-input-wacom: set strictDeps and fix build
Date: Sat, 31 Jan 2026 10:13:39 +0000
Message-ID: <485588.patch.eb6f32e7a5e9@nixpkgs.nixlore.dev>
In-Reply-To: <485588@nixpkgs.nixlore.dev>
References: <485588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485588/commits/eb6f32e7a5e9af77b81d57b519744d89549bd8c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xf86-input-wacom/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index 306e44f8765c..3d50772f89dc 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
     pkg-config
     udevCheckHook
+    util-macros
   ];
 
   buildInputs = [
@@ -45,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxrender
     ncurses
     udev
-    util-macros
     pixman
     xorgproto
     xorg-server
@@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
   ];
 
+  strictDeps = true;
+
   meta = {
     maintainers = with lib.maintainers; [ moni ];
     description = "Wacom digitizer driver for X11";
