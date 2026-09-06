From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/supplicant: start LAN instances for wired interfaces
Date: Sun, 06 Sep 2026 19:53:04 +0000
Message-ID: <560660.patch.5f880799c3fb@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660/commits/5f880799c3fbfbb47f5844bc73fc5335b6d9eb0b
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The udev rule matched DEVTYPE "lan", which udev never sets, so no
supplicant-lan@ instance was ever started. Match wired Ethernet
devices instead. Also stop wanting the WLAN and LAN templates from
multi-user.target, which created a bogus @multi-user instance.

Fixes #559964

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 .../modules/services/networking/supplicant.nix  |  6 ++++--
 nixos/tests/all-tests.nix                       |  1 +
 nixos/tests/supplicant.nix                      | 17 +++++++++++++++++
 3 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 nixos/tests/supplicant.nix

diff --git a/nixos/modules/services/networking/supplicant.nix b/nixos/modules/services/networking/supplicant.nix
index fbbaf6a8dade..ef92f7a77271 100644
--- a/nixos/modules/services/networking/supplicant.nix
+++ b/nixos/modules/services/networking/supplicant.nix
@@ -63,7 +63,8 @@ let
     in
     {
       description = "Supplicant ${iface}${optionalString (iface == "WLAN" || iface == "LAN") " %I"}";
-      wantedBy = [ "multi-user.target" ] ++ deps;
+      # WLAN and LAN instances are started by the udev rules below.
+      wantedBy = optionals (iface != "WLAN" && iface != "LAN") ([ "multi-user.target" ] ++ deps);
       wants = [ "network.target" ];
       bindsTo = deps;
       after = deps;
@@ -271,7 +272,8 @@ in
             ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-wlan@$result.service"
           ''}
           ${optionalString (hasAttr "LAN" cfg) ''
-            ACTION=="add", SUBSYSTEM=="net", ENV{DEVTYPE}=="lan", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
+            # Wired interfaces have no DEVTYPE; the device link excludes virtual ones.
+            ACTION=="add", SUBSYSTEM=="net", ATTR{type}=="1", ENV{DEVTYPE}=="", TEST=="device", TAG!="SUPPLICANT_ASSIGNED", TAG+="systemd", PROGRAM="/run/current-system/systemd/bin/systemd-escape -p %E{INTERFACE}", ENV{SYSTEMD_WANTS}+="supplicant-lan@$result.service"
           ''}
         '';
       })
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 375c9bc60bc0..041a7cd9d6fe 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1679,6 +1679,7 @@ in
   sudo = runTest ./sudo.nix;
   sudo-rs = runTest ./sudo-rs.nix;
   sunshine = runTest ./sunshine.nix;
+  supplicant = runTest ./supplicant.nix;
   suricata = runTest ./suricata.nix;
   suwayomi-server = import ./suwayomi-server.nix {
     inherit runTest;
diff --git a/nixos/tests/supplicant.nix b/nixos/tests/supplicant.nix
new file mode 100644
index 000000000000..78a2d6acd32c
--- /dev/null
+++ b/nixos/tests/supplicant.nix
@@ -0,0 +1,17 @@
+{
+  name = "supplicant";
+  meta.maintainers = [ ];
+
+  nodes.machine = {
+    networking.supplicant.LAN = {
+      driver = "wired";
+      extraConf = "ap_scan=0";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.wait_for_unit("supplicant-lan@eth1.service")
+    machine.fail("test -e /etc/systemd/system/multi-user.target.wants/supplicant-lan@.service")
+  '';
+}
