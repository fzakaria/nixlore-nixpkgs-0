From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/sane: rework config generation
Date: Tue, 03 Nov 2026 15:15:47 +0000
Message-ID: <582714.patch.76e1f3350cc9@nixpkgs.nixlore.dev>
In-Reply-To: <582714@nixpkgs.nixlore.dev>
References: <582714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582714/commits/76e1f3350cc94d19d7644dc8f480db49799b8fe0
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the backends in-tree (yes, all three of them)
only install their config files into /etc/sane.d/dll.{conf,d},
which means the entire config build helper is unnecessary
- we can just write our generated dll.conf, net.conf and
saned.conf ourselves, and then add plugins via a dll.d
dropin built from their passthru.saneBackendNames.

This also makes config overriding completely normal,
and ALSO stops hplip from overriding the entire dll.conf
and blocking all the other plugins from loading.
---
 nixos/modules/services/hardware/sane.nix   | 76 +++++++++++++---------
 pkgs/applications/graphics/sane/config.nix | 49 --------------
 pkgs/top-level/aliases.nix                 |  1 +
 pkgs/top-level/all-packages.nix            |  2 -
 4 files changed, 45 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/graphics/sane/config.nix

diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
index a22f9e801929..9870e5fc2320 100644
--- a/nixos/modules/services/hardware/sane.nix
+++ b/nixos/modules/services/hardware/sane.nix
@@ -5,43 +5,33 @@
   ...
 }:
 let
-
   pkg = config.hardware.sane.backends-package.override {
     scanSnapDriversUnfree = config.hardware.sane.drivers.scanSnap.enable;
     scanSnapDriversPackage = config.hardware.sane.drivers.scanSnap.package;
   };
+  enabled = config.hardware.sane.enable || config.services.saned.enable;
 
-  sanedConf = pkgs.writeTextFile {
-    name = "saned.conf";
-    destination = "/etc/sane.d/saned.conf";
-    text = ''
-      localhost
-      ${config.services.saned.extraConfig}
-    '';
-  };
-
-  netConf = pkgs.writeTextFile {
-    name = "net.conf";
-    destination = "/etc/sane.d/net.conf";
-    text = ''
-      ${lib.optionalString config.services.saned.enable "localhost"}
-      ${config.hardware.sane.netConf}
+  dllConf =
+    let
+      disableBackend = backend: ''
+        grep -w -q '${backend}' $out || { echo '${backend} is not a default plugin in /etc/sane.d/dll.conf'; exit 1; }
+        sed -i 's/\b${backend}\b/# ${backend} disabled by nixos config/' $out
+      '';
+    in
+    pkgs.runCommand "sane-dll.conf" { } ''
+      cp ${pkg}/etc/sane.d/dll.conf $out
+      ${lib.concatMapStrings disableBackend config.hardware.sane.disabledDefaultBackends}
     '';
-  };
-
-  backends = [
-    pkg
-    netConf
-  ]
-  ++ lib.optional config.services.saned.enable sanedConf
-  ++ config.hardware.sane.extraBackends;
-  saneConfig = pkgs.mkSaneConfig {
-    paths = backends;
-    inherit (config.hardware.sane) disabledDefaultBackends;
-  };
 
-  enabled = config.hardware.sane.enable || config.services.saned.enable;
+  getBackendNames =
+    backend:
+    backend.saneBackendNames or (throw ''
+      ${backend} is configured as a SANE backend, but does not set `passthru.saneBackendNames`.
 
+      If this package comes from nixpkgs, please report an issue; otherwise set `passthru.saneBackendNames`
+      to a list of SANE backend names it provides.
+    '');
+  extraBackendNames = builtins.concatMap getBackendNames config.hardware.sane.extraBackends;
 in
 
 {
@@ -76,6 +66,9 @@ in
       description = ''
         Packages providing extra SANE backends to enable.
 
+        The package needs to provide the `passthru.saneBackendNames` attribute,
+        containing a list of backend names.
+
         ::: {.note}
         The example contains the package for HP scanners, and the package for
         Apple AirScan and Microsoft WSD support (supports many
@@ -160,9 +153,28 @@ in
 
   config = lib.mkMerge [
     (lib.mkIf enabled {
-      environment.systemPackages = backends;
-      environment.etc."sane.d".source = "${saneConfig}/etc/sane.d";
-      services.udev.packages = backends;
+      environment.systemPackages = [ pkg ] ++ config.hardware.sane.extraBackends;
+      environment.etc = {
+        "sane.d/dll.conf" = lib.mkIf (config.hardware.sane.disabledDefaultBackends != [ ]) {
+          source = dllConf;
+        };
+        "sane.d/net.conf" = lib.mkIf (config.hardware.sane.netConf != "" || config.services.saned.enable) {
+          text = ''
+            ${lib.optionalString config.services.saned.enable "localhost"}
+            ${config.hardware.sane.netConf}
+          '';
+        };
+        "sane.d/saned.conf" = lib.mkIf config.services.saned.enable {
+          text = ''
+            localhost
+            ${config.services.saned.extraConfig}
+          '';
+        };
+        "sane.d/dll.d/nixos.conf" = lib.mkIf (extraBackendNames != [ ]) {
+          text = lib.concatStringsSep "\n" extraBackendNames;
+        };
+      };
+      services.udev.packages = [ pkg ] ++ config.hardware.sane.extraBackends;
       # sane sets up udev rules that tag scanners with `uaccess`. This way, physically logged in users
       # can access them without belonging to the `scanner` group. However, the `scanner` user used by saned
       # does not have a real logind seat, so `uaccess` is not enough.
diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
deleted file mode 100644
index fce7b57f8330..000000000000
--- a/pkgs/applications/graphics/sane/config.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib, stdenv }:
-
-{
-  paths,
-  disabledDefaultBackends ? [ ],
-}:
-
-let
-  installSanePath = path: ''
-    if [ -e "${path}/etc/sane.d" ]; then
-      find "${path}/etc/sane.d" -maxdepth 1 -not -type d | while read conf; do
-        name="$(basename $conf)"
-        if [ "$name" = "dll.conf" ] || [ "$name" = "saned.conf" ] || [ "$name" = "net.conf" ]; then
-          cat "$conf" >> "$out/etc/sane.d/$name"
-        else
-          symlink "$conf" "$out/etc/sane.d/$name"
-        fi
-      done
-    fi
-
-    if [ -e "${path}/etc/sane.d/dll.d" ]; then
-      find "${path}/etc/sane.d/dll.d" -maxdepth 1 -not -type d | while read conf; do
-        symlink "$conf" "$out/etc/sane.d/dll.d/$(basename $conf)"
-      done
-    fi
-  '';
-  disableBackend = backend: ''
-    grep -w -q '${backend}' $out/etc/sane.d/dll.conf || { echo '${backend} is not a default plugin in $SANE_CONFIG_DIR/dll.conf'; exit 1; }
-    sed -i 's/\b${backend}\b/# ${backend} disabled by nixos config/' $out/etc/sane.d/dll.conf
-  '';
-in
-stdenv.mkDerivation {
-  name = "sane-config";
-  dontUnpack = true;
-
-  installPhase = ''
-    function symlink () {
-      local target=$1 linkname=$2
-      if [ -e "$linkname" ]; then
-        echo "warning: conflict for $linkname. Overriding $(readlink $linkname) with $target."
-      fi
-      ln -sfn "$target" "$linkname"
-    }
-
-    mkdir -p $out/etc/sane.d $out/etc/sane.d/dll.d
-  ''
-  + (lib.concatMapStrings installSanePath paths)
-  + (lib.concatMapStrings disableBackend disabledDefaultBackends);
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 17aa3df777cd..229cd643437c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1830,6 +1830,7 @@ mapAliases {
   minio_legacy_fs = throw "'minio_legacy_fs' has been removed. Users should migrate to alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data."; # Added 2026-02-02
   minizincide = warnAlias "'minizincide' has been renamed to 'minizinc-ide'" minizinc-ide; # Added 2026-01-03
   minizip2 = throw "'minizip2' has been renamed to/replaced by 'minizip-ng'"; # Converted to throw 2025-10-27
+  mkSaneConfig = throw "'mkSaneConfig' has been removed"; # Added 2026-11-03
   mkTerraform = throw "'mkTerraform' has been removed"; # Added 2026-08-29
   mkYarnModules = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
   mkYarnPackage = throw "'yarn2nix' and its tooling has been removed as it was unusable within nodePackages. Use the standard yarn v1 hooks available in nixpkgs instead."; # Added 2026-04-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41e662dd8a42..92f6eb153be5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10145,8 +10145,6 @@ with pkgs;
 
   sane-drivers = callPackage ../applications/graphics/sane/drivers.nix { };
 
-  mkSaneConfig = callPackage ../applications/graphics/sane/config.nix { };
-
   selinuxPackages = recurseIntoAttrs (callPackage ../os-specific/linux/selinux { });
 
   snscrape = with python3Packages; toPythonApplication snscrape;
