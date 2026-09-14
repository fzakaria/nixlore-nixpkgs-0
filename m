From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omada-software-controller: fix stop handling and firewall ports
Date: Mon, 14 Sep 2026 11:44:00 +0000
Message-ID: <563182.patch.1e08d88927fa@nixpkgs.nixlore.dev>
In-Reply-To: <563182@nixpkgs.nixlore.dev>
References: <563182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563182/commits/1e08d88927fa2aa69c7c69b6124e78dcd126ff80
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/omada:
- Open the firmware download ports with openFirewallDevicePorts. Adopted
  devices download firmware images from the controller over HTTPS on
  8043 (APs and gateways, upgrade.https.port) and 8044 (Easy Managed
  switches, upgrade.es.https.port). Only the management ports
  29810-29817 were opened, so every upgrade started from the controller
  timed out in STAGE_DOWNVAL_TIMEOUT behind the NixOS firewall.
- Add openFirewallPortalPorts for the captive portal (8088 HTTP,
  8843 HTTPS), so installations that do not use the portal do not have
  to open 8843.
- Use a short stop timeout. TimeoutSec applied to stopping as well, so a
  hung controller kept the unit in stop-sigterm for another five minutes
  before systemd sent SIGKILL. The control script waits 30 seconds for a
  graceful stop, another 30 seconds after SIGTERM, and then sends SIGKILL
  itself, so systemd only needs a little headroom beyond that.

control script:
- Drop the bogus /usr/share/java/commons-daemon.jar classpath entry; the
  jar ships in the application's own lib directory.
- Send SIGKILL from the last-resort fallback. When `omada stop` does not
  bring the controller down within 30 seconds it falls back to pkill
  with SIGTERM and then claims success whether the JVM is gone or not.
  A deadlocked controller ignores SIGTERM, so stopping only ended when
  systemd's stop timeout sent SIGKILL.

package: drop `with lib` from meta.

nixos/tests/omada: also check the HTTPS management port and the embedded
MongoDB process, not just the HTTP redirect.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 nixos/modules/services/networking/omada.nix   | 23 ++++++++++++++++++-
 nixos/tests/omada.nix                         |  2 ++
 .../control-script.patch                      | 15 ++++++++++++
 .../om/omada-software-controller/package.nix  |  6 ++---
 4 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
index 1be5da82f465..683baa1266e4 100644
--- a/nixos/modules/services/networking/omada.nix
+++ b/nixos/modules/services/networking/omada.nix
@@ -48,6 +48,8 @@ in
         description = ''
           Whether to open the firewall ports required for Omada devices to communicate
           with the Omada Software Controller (discovery, adoption, management, etc.).
+          This includes the HTTPS ports 8043 and 8044 that adopted devices download
+          firmware images from; 8043 is also the web interface port.
         '';
       };
 
@@ -58,6 +60,15 @@ in
           Whether to open the firewall ports of the web interface (8043, 8088).
         '';
       };
+
+      openFirewallPortalPorts = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to open the firewall ports of the captive portal (8088, 8843).
+          8088 is shared with the HTTP port of the web interface.
+        '';
+      };
     };
   };
 
@@ -101,7 +112,11 @@ in
         StandardInput = "data";
         StandardInputText = "y";
         Type = "forking";
-        TimeoutSec = 300;
+        TimeoutStartSec = 300;
+        # The control script waits 30 seconds for a graceful stop, another 30
+        # seconds after SIGTERM, and then sends SIGKILL itself, so systemd only
+        # needs a little headroom beyond that.
+        TimeoutStopSec = 90;
         RuntimeDirectory = "omada";
         RuntimeDirectoryMode = "0755";
         PIDFile = "/run/omada/omada.pid";
@@ -123,6 +138,8 @@ in
       ];
       allowedTCPPorts =
         lib.optionals cfg.openFirewallDevicePorts [
+          8043 # firmware download for APs and gateways (upgrade.https.port)
+          8044 # firmware download for switches (upgrade.es.https.port)
           29811 # management port
           29812 # adoption port
           29813 # upgrade port
@@ -134,6 +151,10 @@ in
         ++ lib.optionals cfg.openFirewallWebPorts [
           8043 # web port (HTTPS)
           8088 # web port (HTTP)
+        ]
+        ++ lib.optionals cfg.openFirewallPortalPorts [
+          8088 # portal port (HTTP)
+          8843 # portal port (HTTPS)
         ];
     };
   };
diff --git a/nixos/tests/omada.nix b/nixos/tests/omada.nix
index 6ab756782720..81b46f5058b1 100644
--- a/nixos/tests/omada.nix
+++ b/nixos/tests/omada.nix
@@ -26,6 +26,8 @@ in
     machine.start()
     machine.wait_for_unit("omada.service")
     machine.wait_for_open_port(${toString port})
+    machine.wait_for_open_port(8043)
+    machine.succeed("pgrep -x mongod")
 
     with machine.nested("Waiting for UI to work"):
         retry(omada_is_up)
diff --git a/pkgs/by-name/om/omada-software-controller/control-script.patch b/pkgs/by-name/om/omada-software-controller/control-script.patch
index a554e0e5745c..e98029a62d8a 100644
--- a/pkgs/by-name/om/omada-software-controller/control-script.patch
+++ b/pkgs/by-name/om/omada-software-controller/control-script.patch
@@ -34,6 +34,13 @@
 -
  # JSVC - for running java apps as services
  JSVC=$(command -v jsvc)
+@@ -236,5 +232,5 @@
+  -pidfile ${PID_FILE} \
+  -home ${JRE_HOME} \
+- -cp /usr/share/java/commons-daemon.jar:${OMADA_HOME}/lib/*:${OMADA_HOME}/properties \
++ -cp ${OMADA_HOME}/lib/*:${OMADA_HOME}/properties \
+  -outfile ${LOG_DIR}/startup.log \
+  -errfile ${LOG_DIR}/startup.log \
 @@ -251,4 +247,9 @@
      fi
 
@@ -44,3 +51,11 @@
 +
      # Check if there are any cross version issues with MongoDB during startup compared to the previous startup
      judge_mongo_version
+@@ -381,5 +382,6 @@
+                 echo -n "."
+                 if [ $kil_process_count -gt 30 ]; then
+-                    echo "The process has been successfully killed."
++                    echo "Still running, sending SIGKILL."
++                    pkill -9 -f ${MAIN_CLASS}
+                     break
+                 fi
diff --git a/pkgs/by-name/om/omada-software-controller/package.nix b/pkgs/by-name/om/omada-software-controller/package.nix
index 05f31d09f568..300693260264 100644
--- a/pkgs/by-name/om/omada-software-controller/package.nix
+++ b/pkgs/by-name/om/omada-software-controller/package.nix
@@ -135,12 +135,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Omada Software Controller";
     homepage = "https://www.tp-link.com/us/business-networking/omada-sdn-controller/omada-software-controller/";
     downloadPage = "https://www.tp-link.com/us/support/download/omada-software-controller/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ pathob ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ pathob ];
     platforms = [
       "x86_64-linux"
     ];
