From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/systemd: include gpg in path for relevant units
Date: Sun, 12 Apr 2026 17:38:26 +0000
Message-ID: <509324.patch.74f9684a0a2f@nixpkgs.nixlore.dev>
In-Reply-To: <509324@nixpkgs.nixlore.dev>
References: <509324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509324/commits/74f9684a0a2f74257795a04190d95f9c64e1de01
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, this was patched directly into the systemd derivation. Now,
this is done via the module system. To make building systemd and
maintaining it simpler.
---
 nixos/modules/system/boot/systemd.nix           | 5 ++++-
 nixos/modules/system/boot/systemd/sysupdate.nix | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 711c75156920..53f002b9078d 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -804,7 +804,10 @@ in
     systemd.services.systemd-update-utmp.restartIfChanged = false;
     systemd.targets.local-fs.unitConfig.X-StopOnReconfiguration = true;
     systemd.targets.remote-fs.unitConfig.X-StopOnReconfiguration = true;
-    systemd.services.systemd-importd.environment = proxy_env;
+    systemd.services.systemd-importd = lib.mkIf cfg.package.withImportd {
+      environment = proxy_env;
+      path = [ pkgs.gnupg ];
+    };
     systemd.services.systemd-pstore.wantedBy = [ "sysinit.target" ]; # see #81138
 
     # NixOS has kernel modules in a different location, so override that here.
diff --git a/nixos/modules/system/boot/systemd/sysupdate.nix b/nixos/modules/system/boot/systemd/sysupdate.nix
index 0f8bc2dd966b..3fa8dc212ea2 100644
--- a/nixos/modules/system/boot/systemd/sysupdate.nix
+++ b/nixos/modules/system/boot/systemd/sysupdate.nix
@@ -136,7 +136,10 @@ in
       "systemd-sysupdated.service"
     ];
 
-    systemd.services.systemd-sysupdated.aliases = [ "dbus-org.freedesktop.sysupdate1.service" ];
+    systemd.services.systemd-sysupdated = {
+      aliases = [ "dbus-org.freedesktop.sysupdate1.service" ];
+      path = [ pkgs.gnupg ];
+    };
 
     systemd.timers = {
       "systemd-sysupdate" = {
