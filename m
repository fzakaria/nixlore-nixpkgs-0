From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] nixos/cinnamon: Update list of pre-installed apps
Date: Sun, 15 Nov 2026 05:49:26 +0000
Message-ID: <588480.patch.22640a9f1ebc@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/22640a9f1ebc00bfab6408742839f57a8ae9698c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Mint's xapps when possible.
* Add clockenstein, unfold, velocitty.
* Remove gnome-calendar, file-roller, gnome-terminal, gnome-screenshot
(replaced by cinnamon-screenshot), libgnomekbd (package itself removed
from debian).
---
 .../services/x11/desktop-managers/cinnamon.nix       | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index a3e52a30deb5..e4ab8b96d228 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -203,7 +203,6 @@ in
             gnome-online-accounts-gtk
             cinnamon-control-center
             cinnamon-settings-daemon
-            libgnomekbd
 
             # theme
             adwaita-icon-theme
@@ -272,7 +271,10 @@ in
 
     (mkIf serviceCfg.apps.enable {
       programs.gnome-disks.enable = mkDefault (notExcluded pkgs.gnome-disk-utility);
-      programs.gnome-terminal.enable = mkDefault (notExcluded pkgs.gnome-terminal);
+
+      systemd.packages = utils.removePackagesByName [
+        pkgs.clockenstein
+      ] config.environment.cinnamon.excludePackages;
 
       environment.systemPackages =
         with pkgs;
@@ -282,20 +284,20 @@ in
           warpinator
 
           # cinnamon xapp
+          clockenstein
           xepub
           xviewer
           xreader
           xed-editor
           pix
           superlight
+          unfold
 
           # external apps shipped with linux-mint
           celluloid
           gnome-calculator
-          gnome-calendar
-          gnome-screenshot
-          file-roller
           gucharmap
+          velocitty
         ] config.environment.cinnamon.excludePackages;
     })
   ];
