From: "Vykos" <vykos@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/supplicant: start existing interfaces after a rebuild
Date: Sun, 06 Sep 2026 19:53:05 +0000
Message-ID: <560660.patch.af891883f8e5@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660/commits/af891883f8e5f8eb35ac4a81977923e069712d4e
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

udev only emits "add" when a device appears, and nothing in the switch
path replays it for interfaces that are already up: switch-to-configuration
never touches udev, and the only "--action=add" for net comes from
systemd-udev-trigger.service, which is boot-only. With the dead wantedBy
entries gone, udev is the sole start path for the WLAN and LAN templates,
so enabling either would wait for a reboot.

Re-run the rules for existing interfaces from a oneshot, with
restartTriggers on the rules file so a rules change re-triggers it.

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 .../services/networking/supplicant.nix        | 78 ++++++++++++-------
 nixos/tests/supplicant.nix                    |  7 ++
 2 files changed, 55 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index ef92f7a77271..cdfa057fa8e1 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -90,6 +90,33 @@ let
 
     };
 
+  udevRules = pkgs.writeTextFile {
+    name = "99-zzz-60-supplicant.rules";
+    destination = "/etc/udev/rules.d/99-zzz-60-supplicant.rules";
+    text = ''
+      ${flip (concatMapStringsSep "\n")
+        (filter (n: n != "WLAN" && n != "LAN" && n != "DBUS") (attrNames cfg))
+        (
+          iface:
+          flip (concatMapStringsSep "\n") (splitString " " iface) (
+            i:
+            ''ACTION=="add", SUBSYSTEM=="net", ENV{INTERFACE}=="${i}", TAG+="systemd", ENV{SYSTEMD_WANTS}+="supplicant-${
+              replaceStrings [ " " ] [ "-" ] iface
+            }.service", TAG+="SUPPLICANT_ASSIGNED"''
+          )
+        )
+      }
+
+      ${optionalString (hasAttr "WLAN" cfg) ''
+        ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"
+      ''}
+      ${optionalString (hasAttr "LAN" cfg) ''
+        # Wired interfaces have no DEVTYPE; the device link excludes virtual ones.
+        ACTION=="add", SUBSYSTEM=="net", ATTR{type}=="1", ENV{DEVTYPE}=="", TEST=="device", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
+      ''}
+    '';
+  };
+
 in
 
 {
@@ -248,36 +275,27 @@ in
 
     services.dbus.packages = [ pkgs.wpa_supplicant ];
 
-    systemd.services = mapAttrs' (n: v: nameValuePair (serviceName n) (supplicantService n v)) cfg;
-
-    services.udev.packages = [
-      (pkgs.writeTextFile {
-        name = "99-zzz-60-supplicant.rules";
-        destination = "/etc/udev/rules.d/99-zzz-60-supplicant.rules";
-        text = ''
-          ${flip (concatMapStringsSep "\n")
-            (filter (n: n != "WLAN" && n != "LAN" && n != "DBUS") (attrNames cfg))
-            (
-              iface:
-              flip (concatMapStringsSep "\n") (splitString " " iface) (
-                i:
-                ''ACTION=="add", SUBSYSTEM=="net", ENV{INTERFACE}=="${i}", TAG+="systemd", ENV{SYSTEMD_WANTS}+="supplicant-${
-                  replaceStrings [ " " ] [ "-" ] iface
-                }.service", TAG+="SUPPLICANT_ASSIGNED"''
-              )
-            )
-          }
-
-          ${optionalString (hasAttr "WLAN" cfg) ''
-            ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"
-          ''}
-          ${optionalString (hasAttr "LAN" cfg) ''
-            # Wired interfaces have no DEVTYPE; the device link excludes virtual ones.
-            ACTION=="add", SUBSYSTEM=="net", ATTR{type}=="1", ENV{DEVTYPE}=="", TEST=="device", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
-          ''}
-        '';
-      })
-    ];
+    systemd.services =
+      mapAttrs' (n: v: nameValuePair (serviceName n) (supplicantService n v)) cfg
+      // optionalAttrs (hasAttr "WLAN" cfg || hasAttr "LAN" cfg) {
+        # udev only emits "add" when a device appears, and a rebuild does not
+        # replay it for interfaces that are already up. The WLAN and LAN
+        # instances have no other start path, so without this they wait for a
+        # reboot. Starting an instance that is already running is a no-op.
+        supplicant-udev-trigger = {
+          description = "Start supplicant instances for existing interfaces";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "systemd-udevd.service" ];
+          restartTriggers = [ udevRules ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            ExecStart = "${config.systemd.package}/bin/udevadm trigger --action=add --subsystem-match=net --attr-match=type=1";
+          };
+        };
+      };
+
+    services.udev.packages = [ udevRules ];
 
   };
 
diff --git a/nixos/tests/supplicant.nix b/nixos/tests/supplicant.nix
index 78a2d6acd32c..0cfe6ba488b9 100644
--- a/nixos/tests/supplicant.nix
+++ b/nixos/tests/supplicant.nix
@@ -13,5 +13,12 @@
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_unit("supplicant-lan@eth1.service")
     machine.fail("test -e /etc/systemd/system/multi-user.target.wants/supplicant-lan@.service")
+
+    # The instance is reachable only through the udev rules, and udev does not
+    # replay "add" for an interface that already exists. Re-running the trigger
+    # has to bring it back, or a rebuild would leave it stopped until a reboot.
+    machine.succeed("systemctl stop supplicant-lan@eth1.service")
+    machine.succeed("systemctl restart supplicant-udev-trigger.service")
+    machine.wait_for_unit("supplicant-lan@eth1.service")
   '';
 }
