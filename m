From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/amuled: add amuleapi support, warn about deprecated amuleweb
Date: Wed, 30 Sep 2026 17:12:29 +0000
Message-ID: <568736.patch.684c5d29cfb5@nixpkgs.nixlore.dev>
In-Reply-To: <568736@nixpkgs.nixlore.dev>
References: <568736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568736/commits/684c5d29cfb5332cbd3c89935c8300ad4887a65c
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (claude-opus-5-5)
---
 nixos/modules/services/networking/amuled.md  | 17 +++--
 nixos/modules/services/networking/amuled.nix | 72 +++++++++++++++++++-
 2 files changed, 82 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/amuled.md b/nixos/modules/services/networking/amuled.md
index 10124ad7bd22..4a50ba58a4a4 100644
--- a/nixos/modules/services/networking/amuled.md
+++ b/nixos/modules/services/networking/amuled.md
@@ -5,26 +5,33 @@ It allows users to search for, download, and share files with others on these ne
 The `amuled` daemon is the command-line version of aMule, designed to run as a background service without a graphical user interface, making it suitable for servers or headless systems.
 It handles finding sources, managing download and upload queues, and interacting with the eD2k servers and Kad network.
 
-Here an example which also enables the web server and sets custom paths for the downloads:
+Here an example which also enables amuleapi (the REST API and Web UI) and sets custom paths for the downloads:
 
 ```nix
 {
   services.amule = {
     enable = true;
     openPeerPorts = true;
-    openWebServerPort = true;
     ExternalConnectPasswordFile = "/run/secrets/amule-password";
-    WebServerPasswordFile = "/run/secrets/amule-web/password";
+    AmuleApiAdminPasswordFile = "/run/secrets/amule-api-password";
     settings = {
       eMule = {
         IncomingDir = "/mnt/hd/amule";
         TempDir = "/mnt/hd/amule/Temp";
       };
-      WebServer.Enabled = 1;
+      AmuleApi.Enabled = 1;
     };
   };
 }
 ```
 
 You can connect using `amulegui` and choosing the host, port (`4712` by default) and password, the username is always `amule`.
-Otherwise, if you enabled the web server, connect using the browser (port `4711` by default).
+Otherwise, if you enabled amuleapi, connect using the browser (port `4713` by default) and log in with the admin password.
+
+Make `AmuleApiAdminPasswordFile` readable by the service user; a missing or unreadable file prevents startup.
+amuleapi uses the EC port configured in `settings.ExternalConnect.ECPort`.
+
+amuleapi listens on `127.0.0.1` by default, the upstream recommendation is to keep it there and put a reverse proxy in front of it.
+To listen on another address set `settings.AmuleApi.BindAddress`, this requires an admin password, and `openAmuleApiPort` to open the port in the firewall.
+
+The legacy web server, `amuleweb`, is deprecated upstream in favour of amuleapi but can still be enabled with `settings.WebServer.Enabled = 1` (port `4711` by default).
diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index 32e7dd7c46b2..36ee8180b418 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -113,9 +113,37 @@ let
         description = "Web server port";
       };
     };
+    AmuleApi = {
+      Enabled = mkOption {
+        type = types.enum [
+          0
+          1
+        ];
+        default = 0;
+        description = ''
+          Set to 1 to let amuled spawn amuleapi, the REST API and Web UI
+          replacing the deprecated web server.
+        '';
+      };
+      BindAddress = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = ''
+          Address amuleapi listens on.
+          amuleapi refuses to bind anything other than `127.0.0.1` unless an admin password is set,
+          see {option}`services.amule.AmuleApiAdminPasswordFile`.
+        '';
+      };
+      HttpPort = mkOption {
+        type = types.port;
+        default = 4713;
+        description = "amuleapi HTTP port, serving both the REST API and the Web UI";
+      };
+    };
   };
 
   webServerEnabled = cfg.settings.WebServer.Enabled == 1;
+  amuleApiEnabled = cfg.settings.AmuleApi.Enabled == 1;
 in
 {
   options.services.amule = {
@@ -125,6 +153,8 @@ in
 
     amuleWebPackage = mkPackageOption pkgs "amule-web" { };
 
+    amuleApiPackage = mkPackageOption pkgs "amule-api" { };
+
     extraArgs = mkOption {
       type = types.listOf types.str;
       default = [ ];
@@ -155,6 +185,8 @@ in
 
     openWebServerPort = mkEnableOption "open the web server port";
 
+    openAmuleApiPort = mkEnableOption "open the amuleapi (REST API and Web UI) port";
+
     ExternalConnectPasswordFile = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -173,6 +205,16 @@ in
       '';
     };
 
+    AmuleApiAdminPasswordFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        File containing the admin password for amuleapi (REST API and Web UI).
+        It is set with `amuleapi --set-admin-pass` before amuled starts,
+        so it is briefly visible in the process list.
+      '';
+    };
+
     settings = mkOption {
       type = types.submodule {
         freeformType = settingsFormat.type;
@@ -188,7 +230,7 @@ in
             IncomingDir = "/mnt/hd/amule/Incoming";
             TempDir = "/mnt/hd/amule/Temp";
           };
-          WebServer.Enabled = 1;
+          AmuleApi.Enabled = 1;
         }
       '';
       default = { };
@@ -209,6 +251,10 @@ in
       }
     ];
 
+    warnings = optionals webServerEnabled [
+      "services.amule: amuleweb (`settings.WebServer.Enabled`) is deprecated upstream, consider switching to amuleapi with `settings.AmuleApi.Enabled = 1`"
+    ];
+
     users.users = optionalAttrs (cfg.user == "amule") {
       amule = {
         group = cfg.group;
@@ -264,7 +310,26 @@ in
       + optionalString (!isNull cfg.WebServerPasswordFile) ''
         WEB_PASSWORD=$(cat ${cfg.WebServerPasswordFile} | md5sum | cut -d ' ' -f 1)
         crudini --inplace --set "$AMULE_CONF" "WebServer" "Password" "$WEB_PASSWORD"
-      '';
+      ''
+      + optionalString amuleApiEnabled (
+        # amuled spawns amuleapi itself, looking it up by this path
+        ''
+          crudini --inplace --set "$AMULE_CONF" "AmuleApi" "Path" "${getExe cfg.amuleApiPackage}"
+
+          AMULE_API_CONF=${lib.escapeShellArg "${cfg.dataDir}/amuleapi.conf"}
+          if [ ! -e "$AMULE_API_CONF" ]; then
+            install -m 600 /dev/null "$AMULE_API_CONF"
+          fi
+          crudini --inplace --set "$AMULE_API_CONF" "EC" "Port" \
+            "${toString cfg.settings.ExternalConnect.ECPort}"
+        ''
+        + optionalString (!isNull cfg.AmuleApiAdminPasswordFile) ''
+          AMULE_API_PASSWORD=$(cat -- ${lib.escapeShellArg cfg.AmuleApiAdminPasswordFile})
+          ${getExe cfg.amuleApiPackage} \
+            --config-dir=${lib.escapeShellArg cfg.dataDir} --no-log-file \
+            --set-admin-pass="$AMULE_API_PASSWORD"
+        ''
+      );
 
       serviceConfig = {
         User = cfg.user;
@@ -313,6 +378,9 @@ in
       (mkIf cfg.openWebServerPort {
         allowedTCPPorts = [ cfg.settings.WebServer.Port ];
       })
+      (mkIf cfg.openAmuleApiPort {
+        allowedTCPPorts = [ cfg.settings.AmuleApi.HttpPort ];
+      })
     ];
   };
 
