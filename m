From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ibusMinimal: don't supply vala deps on minimal build
Date: Sun, 01 Nov 2026 13:15:09 +0000
Message-ID: <581752.patch.2d0da1d7ff20@nixpkgs.nixlore.dev>
In-Reply-To: <581752@nixpkgs.nixlore.dev>
References: <581752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581752/commits/2d0da1d7ff20c53d85b0ec6981317e5e98d1bccc
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 97f2cb2b2188..d4ad3af55b68 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -189,11 +189,9 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     systemd
     dconf
-    python3.pkgs.pygobject3 # for pygobject overrides
     isocodes
     json-glib
     libx11
-    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
   ]
   ++ lib.optionals (!libOnly) [
     gtk3
@@ -201,6 +199,8 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     libdbusmenu-gtk3
     libnotify
+    python3.pkgs.pygobject3 # for pygobject overrides
+    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
   ]
   ++ lib.optionals withWayland [
     libxkbcommon
