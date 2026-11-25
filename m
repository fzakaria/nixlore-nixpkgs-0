From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/{systemd,nscd,resolved}: gate NSS, nscd, and utmp on platform support
Date: Wed, 25 Nov 2026 14:03:07 +0000
Message-ID: <593083.patch.b83121a4b6d8@nixpkgs.nixlore.dev>
In-Reply-To: <593083@nixpkgs.nixlore.dev>
References: <593083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593083/commits/b83121a4b6d8311b6a181f591efac8886a5e948d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/nscd.nix     | 7 ++++---
 nixos/modules/system/boot/resolved.nix     | 4 +++-
 nixos/modules/system/boot/systemd.nix      | 8 +++++---
 pkgs/os-specific/linux/systemd/default.nix | 1 +
 4 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
index ad5ccbcd335a..826f58359b04 100644
--- a/nixos/modules/services/system/nscd.nix
+++ b/nixos/modules/services/system/nscd.nix
@@ -21,11 +21,12 @@ in
 
       enable = lib.mkOption {
         type = lib.types.bool;
-        default = true;
+        default = pkgs.stdenv.hostPlatform.libc == "glibc";
+        defaultText = lib.literalExpression ''pkgs.stdenv.hostPlatform.libc == "glibc"'';
         description = ''
           Whether to enable the Name Service Cache Daemon.
-          Disabling this is strongly discouraged, as this effectively disables NSS Lookups
-          from all non-glibc NSS modules, including the ones provided by systemd.
+          Disabling this on glibc systems is strongly discouraged, as this effectively disables
+          NSS lookups from all non-glibc NSS modules, including the ones provided by systemd.
         '';
       };
 
diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 3e6ef4b0d43d..20634db5b09a 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -183,7 +183,9 @@ in
       # add resolve to nss hosts database if enabled and nscd enabled
       # system.nssModules is configured in nixos/modules/system/boot/systemd.nix
       # added with order 501 to allow modules to go before with mkBefore
-      system.nssDatabases.hosts = (mkOrder 501 [ "resolve [!UNAVAIL=return]" ]);
+      system.nssDatabases.hosts = mkIf (config.systemd.package.withNss or true) (
+        mkOrder 501 [ "resolve [!UNAVAIL=return]" ]
+      );
 
       systemd.additionalUpstreamSystemUnits = [
         "systemd-resolved.service"
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 89b02241f4c5..46adc2caa89c 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -606,8 +606,8 @@ in
 
     system.build.units = cfg.units;
 
-    system.nssModules = [ cfg.package.out ];
-    system.nssDatabases = {
+    system.nssModules = lib.optional (cfg.package.withNss or true) cfg.package.out;
+    system.nssDatabases = lib.mkIf (cfg.package.withNss or true) {
       hosts = (
         mkMerge [
           (mkOrder 400 [ "mymachines" ]) # 400 to ensure it comes before resolve (which is 501)
@@ -840,7 +840,9 @@ in
     };
     systemd.services.systemd-random-seed.restartIfChanged = false;
     systemd.services.systemd-remount-fs.restartIfChanged = false;
-    systemd.services.systemd-update-utmp.restartIfChanged = false;
+    systemd.services.systemd-update-utmp = lib.mkIf cfg.package.withUtmp {
+      restartIfChanged = false;
+    };
     # `systemd-bless-boot good` fails once the current boot has been blessed.
     systemd.services.systemd-bless-boot = lib.mkIf cfg.package.withBootloader {
       restartIfChanged = false;
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 769f3fc14135..e4c8f4f8f2f9 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -722,6 +722,7 @@ stdenv.mkDerivation (finalAttrs: {
       withLogind
       withMachined
       withNetworkd
+      withNss
       withNsresourced
       withMountfsd
       withNspawn
