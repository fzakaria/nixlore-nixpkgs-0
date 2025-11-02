From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xdg-desktop-portal-xapp: Fix missing xapp schema
Date: Sun, 02 Nov 2025 02:00:30 +0000
Message-ID: <457689.patch.a6632ca4018c@nixpkgs.nixlore.dev>
In-Reply-To: <457689@nixpkgs.nixlore.dev>
References: <457689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457689/commits/a6632ca4018c94b2c9bba5d54aafffb1a849b482
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is especially a problem on non-Cinnamon desktops (we have xapp
in cinnamon-gsettings-overrides packaging).

(cherry picked from commit 93c6bd84af86dbcffe20054bb226a04aa08522b7)
---
 pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
index 268752a2a98c..2cd8c1ea7aa7 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-xapp/package.nix
@@ -10,8 +10,8 @@
   glib,
   gsettings-desktop-schemas,
   mate,
-  xdg-desktop-portal,
   xapp,
+  xdg-desktop-portal,
 }:
 
 stdenv.mkDerivation rec {
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
     glib
     gsettings-desktop-schemas # org.gnome.system.location
     mate.mate-desktop # org.mate.background
+    xapp # org.x.apps.portal
     xdg-desktop-portal
   ];
 
