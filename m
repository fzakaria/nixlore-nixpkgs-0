From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] ibusMinimal: fix cross compilation
Date: Thu, 16 Oct 2025 02:23:20 +0000
Message-ID: <452455.patch.8d1d40fbfeec@nixpkgs.nixlore.dev>
In-Reply-To: <452455@nixpkgs.nixlore.dev>
References: <452455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452455/commits/8d1d40fbfeec78ed009c4eaae9b716a0d7e0a298
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3f4f3452b406c616c442bccb3a7aeea3ffd28ce)
---
 pkgs/tools/inputmethods/ibus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index be026ce2ee19..5ac1c41c3ebc 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
     isocodes
     json-glib
     libX11
+    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
   ]
   ++ lib.optionals (!libOnly) [
     gtk3
@@ -185,7 +186,6 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     libdbusmenu-gtk3
     libnotify
-    vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
   ]
   ++ lib.optionals withWayland [
     libxkbcommon
