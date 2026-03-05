From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remmina: remove Plasma 5 kwallet
Date: Thu, 05 Mar 2026 23:39:23 +0000
Message-ID: <497021.patch.835012cf970a@nixpkgs.nixlore.dev>
In-Reply-To: <497021@nixpkgs.nixlore.dev>
References: <497021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497021/commits/835012cf970a17877f2c14137bc4205becf89ed5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Plasma 6 uses secret service anyhow.
---
 pkgs/by-name/re/remmina/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index e11909347633..3784eaf68e9e 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -40,8 +40,6 @@
   wayland,
   # The themes here are soft dependencies; only icons are missing without them.
   adwaita-icon-theme,
-  withKf5Wallet ? stdenv.hostPlatform.isLinux,
-  libsForQt5,
   withLibsecret ? stdenv.hostPlatform.isLinux,
   withWebkitGtk ? false,
   webkitgtk_4_1,
@@ -104,7 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
   ]
   ++ lib.optionals withLibsecret [ libsecret ]
-  ++ lib.optionals withKf5Wallet [ libsForQt5.kwallet ]
   ++ lib.optionals withWebkitGtk [ webkitgtk_4_1 ]
   ++ lib.optionals withVte [ vte ];
 
@@ -115,7 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DWITH_VTE=${if withVte then "ON" else "OFF"}"
     "-DWITH_TELEPATHY=OFF"
     "-DWITH_AVAHI=OFF"
-    "-DWITH_KF5WALLET=${if withKf5Wallet then "ON" else "OFF"}"
     "-DWITH_LIBSECRET=${if withLibsecret then "ON" else "OFF"}"
     "-DWITH_WEBKIT2GTK=${if withWebkitGtk then "ON" else "OFF"}"
   ]
