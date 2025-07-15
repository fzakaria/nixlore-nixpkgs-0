From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] ibusMinimal: fix cross compilation
Date: Tue, 15 Jul 2025 02:10:53 +0000
Message-ID: <425265.patch.b3211df74c71@nixpkgs.nixlore.dev>
In-Reply-To: <425265@nixpkgs.nixlore.dev>
References: <425265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425265/commits/b3211df74c7172e35ac0cd888884c90f79364240
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3f4f3452b406c616c442bccb3a7aeea3ffd28ce)
---
 pkgs/tools/inputmethods/ibus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 961031fd7380..52fdeb534c30 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -182,6 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
       isocodes
       json-glib
       libX11
+      vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
     ]
     ++ lib.optionals (!libOnly) [
       gtk3
@@ -189,7 +190,6 @@ stdenv.mkDerivation (finalAttrs: {
       gdk-pixbuf
       libdbusmenu-gtk3
       libnotify
-      vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
     ]
     ++ lib.optionals withWayland [
       libxkbcommon
