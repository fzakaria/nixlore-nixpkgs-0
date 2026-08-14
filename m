From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] calamares-nixos-extensions: remove redundant GNOME autologin workaround
Date: Fri, 14 Aug 2026 14:42:23 +0000
Message-ID: <552667.patch.bd4e5f4f6373@nixpkgs.nixlore.dev>
In-Reply-To: <552667@nixpkgs.nixlore.dev>
References: <552667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552667/commits/bd4e5f4f63733f430afc47bd6b171cdece75eb2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #428972.

(cherry picked from commit 0ced3bccbb95aef3ff3cfd153540fc0ad6b85765)
---
 .../calamares-nixos-extensions/src/modules/nixos/main.py  | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index 56d200bb6979..e568ea7a4940 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -263,12 +263,6 @@ cfgautologin = """  # Enable automatic login for the user.
 
 """
 
-cfgautologingdm = """  # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
-  systemd.services."getty@tty1".enable = false;
-  systemd.services."autovt@tty1".enable = false;
-
-"""
-
 cfgautologintty = """  # Enable automatic login for the user.
   services.getty.autologinUser = "@@username@@";
 
@@ -876,8 +870,6 @@ def run():
             and gs.value("packagechooser_packagechooser") != ""
         ):
             cfg += cfgautologin
-            if gs.value("packagechooser_packagechooser") == "gnome":
-                cfg += cfgautologingdm
         elif gs.value("autoLoginUser") is not None:
             cfg += cfgautologintty
 
