From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] WIP: systemd: create timesyncd output
Date: Sat, 14 Feb 2026 14:51:49 +0000
Message-ID: <490412.patch.0861e45c3a68@nixpkgs.nixlore.dev>
In-Reply-To: <490412@nixpkgs.nixlore.dev>
References: <490412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490412/commits/0861e45c3a6804deea2092d1dbf4cfc0cb2e0f7d
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix      |  5 +++
 nixos/modules/system/boot/timesyncd.nix    |  4 ++-
 pkgs/os-specific/linux/systemd/default.nix | 41 +++++++++++++++++++++-
 3 files changed, 48 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 2d81b1bb3d44..c79b2985ab41 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -636,6 +636,11 @@ in
         "systemd/user-preset/00-nixos.preset".text = ''
           ignore *
         '';
+      }
+      // lib.optionalAttrs cfg.package.withTimedated {
+        "systemd/ntp-units.d" = {
+          source = hooks "ntp-units.d" { };
+        };
       };
 
     services.dbus.enable = true;
diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
index b3913efc5cc1..5f6b76eeaefc 100644
--- a/nixos/modules/system/boot/timesyncd.nix
+++ b/nixos/modules/system/boot/timesyncd.nix
@@ -4,6 +4,7 @@ with lib;
 
 let
   cfg = config.services.timesyncd;
+  package = config.systemd.package.timesyncd;
 in
 {
 
@@ -61,7 +62,8 @@ in
 
   config = mkIf cfg.enable {
 
-    systemd.additionalUpstreamSystemUnits = [ "systemd-timesyncd.service" ];
+    systemd.packages = [ package ];
+    environment.systemPackages = [ package ]; # for dbus and polkit
 
     systemd.services.systemd-timesyncd = {
       wantedBy = [ "sysinit.target" ];
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index a4b5f1952915..1b7a88c985d9 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -399,6 +399,7 @@ stdenv.mkDerivation (finalAttrs: {
       [
         "man"
       ]
+      ++ lib.optional withTimesyncd "timesyncd"
   );
   separateDebugInfo = true;
   __structuredAttrs = true;
@@ -925,7 +926,45 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString (withSysusers && !buildLibsOnly) ''
       mv $out/lib/sysusers.d $out/example
-    '';
+    ''
+    + (
+      let
+        customOutputs = {
+          timesyncd = [
+            "example/systemd/system/systemd-timesyncd.service"
+            "example/sysusers.d/systemd-timesync.conf" # this file seems to be unused regardless of whether it is moved...
+            "lib/systemd/ntp-units.d"
+            "lib/systemd/systemd-timesyncd"
+            "share/dbus-1/system.d/org.freedesktop.timesync1.conf"
+            "share/dbus-1/system-services/org.freedesktop.timesync1.service"
+            "share/polkit-1/actions/org.freedesktop.timesync1.policy"
+          ];
+        };
+        filtered = lib.filterAttrs (name: _: builtins.elem name finalAttrs.outputs) customOutputs;
+      in
+      lib.optionalString (!buildLibsOnly && filtered != { }) ''
+        systemdMoveTo() {
+          local dst=$1 path dst_path
+          shift
+          for path; do
+            dst_path=''${path/#example/lib}
+            mkdir -p "$dst/$(dirname "$dst_path")"
+            mv "$out/$path" "$dst/$dst_path"
+          done
+          for path; do
+            dst_path=''${path/#example/lib}
+            case $path in
+              *.*) ;;
+              *) find "$dst" -type f -name '*.service' -exec sed -i "s#$out/$path#$dst/$dst_path#g" '{}' \; ;;
+            esac
+          done
+        }
+
+        ${lib.concatMapAttrsStringSep "\n" (
+          output: paths: "systemdMoveTo \"\$${output}\" ${lib.concatStringsSep " " paths}"
+        ) filtered}
+      ''
+    );
 
   doInstallCheck = true;
 
