From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/sylkserver: init module
Date: Fri, 21 Nov 2025 06:39:06 +0000
Message-ID: <463656.patch.38dfd925ed2b@nixpkgs.nixlore.dev>
In-Reply-To: <463656@nixpkgs.nixlore.dev>
References: <463656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463656/commits/38dfd925ed2b6c2ad8cd8fac2bf8d33eaf0d15c6
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../sylkserver/config-modules/conference.nix  |  31 +++
 .../sylkserver/config-modules/config.nix      |  89 +++++++++
 .../sylkserver/config-modules/xmppgateway.nix |  36 ++++
 .../networking/sylkserver/default.nix         | 188 ++++++++++++++++++
 pkgs/by-name/sy/sylkserver/package.nix        |   8 +
 7 files changed, 355 insertions(+)
 create mode 100644 nixos/modules/services/networking/sylkserver/config-modules/conference.nix
 create mode 100644 nixos/modules/services/networking/sylkserver/config-modules/config.nix
 create mode 100644 nixos/modules/services/networking/sylkserver/config-modules/xmppgateway.nix
 create mode 100644 nixos/modules/services/networking/sylkserver/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 142679661d68..a29432fd8585 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -145,6 +145,8 @@
 
 - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
 
+- [sylkserver](https://github.com/AGProjects/sylkserver), a SIP/XMPP/WebRTC Application Server. Available as [services.sylkserver](#opt-services.sylkserver.enable).
+
 - [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
 
 - [nebula-lighthouse-service](https://github.com/manuels/nebula-lighthouse-service), a public Nebula VPN lighthouse service. Available as [services.nebula-lighthouse-service](#opt-services.nebula-lighthouse-service.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d0a4f0b7db12..7a29630cde42 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1374,6 +1374,7 @@
   ./services/networking/supplicant.nix
   ./services/networking/supybot.nix
   ./services/networking/suricata/default.nix
+  ./services/networking/sylkserver
   ./services/networking/syncplay.nix
   ./services/networking/syncthing-relay.nix
   ./services/networking/syncthing.nix
diff --git a/nixos/modules/services/networking/sylkserver/config-modules/conference.nix b/nixos/modules/services/networking/sylkserver/config-modules/conference.nix
new file mode 100644
index 000000000000..5cbce7ede464
--- /dev/null
+++ b/nixos/modules/services/networking/sylkserver/config-modules/conference.nix
@@ -0,0 +1,31 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.sylkserver;
+  settingsFormat = pkgs.formats.ini { };
+in
+
+{
+  freeformType = settingsFormat.type;
+  options = {
+    Conference = {
+      file_transfer_dir = lib.mkOption {
+        type = lib.types.path;
+        default = cfg.stateDir;
+        defaultText = lib.literalExpression "config.services.sylkserver.stateDir";
+        description = "Directory for storing files transferred to rooms.";
+      };
+      screensharing_images_dir = lib.mkOption {
+        type = lib.types.path;
+        default = "${cfg.stateDir}/conference/screensharing";
+        defaultText = lib.literalExpression "\"\${config.services.sylkserver.stateDir}/conference/screensharing\"";
+        description = "Directory where images used by the Screen Sharing functionality will be stored.";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/sylkserver/config-modules/config.nix b/nixos/modules/services/networking/sylkserver/config-modules/config.nix
new file mode 100644
index 000000000000..95fe669bfb30
--- /dev/null
+++ b/nixos/modules/services/networking/sylkserver/config-modules/config.nix
@@ -0,0 +1,89 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.sylkserver;
+  settingsFormat = pkgs.formats.ini { };
+in
+
+{
+  freeformType = settingsFormat.type;
+  options = {
+    Server = {
+      spool_dir = lib.mkOption {
+        type = lib.types.path;
+        default = cfg.stateDir;
+        defaultText = lib.literalExpression "config.services.sylkserver.stateDir";
+        description = "Directory for files created by the server, excluding logs.";
+      };
+      trace_dir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/log/sylkserver";
+        description = "Directory for trace logs.";
+      };
+      log_level = lib.mkOption {
+        type = lib.types.enum [
+          "debug"
+          "info"
+          "warning"
+          "error"
+          "critical"
+        ];
+        default = "info";
+        description = "Log level.";
+      };
+      ca_file = lib.mkOption {
+        type = lib.types.path;
+        default = "${cfg.package}/share/sylkserver/tls/ca.crt";
+        defaultText = lib.literalExpression "\"\${config.services.sylkserver.package}/share/sylkserver/tls/ca.crt\"";
+        description = "Path to the Certificate Authority file for TLS.";
+      };
+      certificate = lib.mkOption {
+        type = lib.types.path;
+        default = "${cfg.package}/share/sylkserver/tls/default.crt";
+        defaultText = lib.literalExpression "\"\${config.services.sylkserver.package}/share/sylkserver/tls/default.crt\"";
+        description = "Path to the server certificate file for TLS.";
+      };
+    };
+    SIP = {
+      local_ip = lib.mkOption {
+        type = lib.types.str;
+        default = "127.0.0.1";
+        description = "Local IP address for SIP.";
+      };
+      local_udp_port = lib.mkOption {
+        type = lib.types.port;
+        default = 5060;
+        description = "UDP port for SIP.";
+      };
+      local_tcp_port = lib.mkOption {
+        type = lib.types.port;
+        default = 5060;
+        description = "TCP port for SIP.";
+      };
+      local_tls_port = lib.mkOption {
+        type = lib.types.port;
+        default = 5061;
+        description = "TLS port for SIP.";
+      };
+    };
+    RTP = {
+      port_range = lib.mkOption {
+        type = lib.types.str;
+        default = "50000:50500";
+        description = "Port range for RTP.";
+      };
+    };
+    WebServer = {
+      local_port = lib.mkOption {
+        type = lib.types.port;
+        default = 10888;
+        description = "Port for the web server.";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/sylkserver/config-modules/xmppgateway.nix b/nixos/modules/services/networking/sylkserver/config-modules/xmppgateway.nix
new file mode 100644
index 000000000000..050490fe5d1e
--- /dev/null
+++ b/nixos/modules/services/networking/sylkserver/config-modules/xmppgateway.nix
@@ -0,0 +1,36 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.sylkserver;
+  settingsFormat = pkgs.formats.ini { };
+in
+
+{
+  freeformType = settingsFormat.type;
+  options = {
+    general = {
+      local_port = lib.mkOption {
+        type = lib.types.port;
+        default = 5269;
+        description = "Port for XMPP.";
+      };
+      ca_file = lib.mkOption {
+        type = lib.types.path;
+        default = "${cfg.package}/share/sylkserver/tls/ca.crt";
+        defaultText = lib.literalExpression "\"\${config.services.sylkserver.package}/share/sylkserver/tls/ca.crt\"";
+        description = "Path to the Certificate Authority file for TLS.";
+      };
+      certificate = lib.mkOption {
+        type = lib.types.path;
+        default = "${cfg.package}/share/sylkserver/tls/default.crt";
+        defaultText = lib.literalExpression "\"\${config.services.sylkserver.package}/share/sylkserver/tls/default.crt\"";
+        description = "Path to the server certificate file for TLS.";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/networking/sylkserver/default.nix b/nixos/modules/services/networking/sylkserver/default.nix
new file mode 100644
index 000000000000..571b23faca44
--- /dev/null
+++ b/nixos/modules/services/networking/sylkserver/default.nix
@@ -0,0 +1,188 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}@args:
+
+let
+  cfg = config.services.sylkserver;
+  settingsFormat = pkgs.formats.ini { };
+in
+
+{
+  options = {
+    services.sylkserver = {
+      enable = lib.mkEnableOption "the SylkServer SIP/XMPP/WebRTC Application Server";
+      package = lib.mkPackageOption pkgs "sylkserver" { };
+      debug = lib.mkEnableOption "verbose logging";
+
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Whether to open ports in the firewall for SylkServer.";
+      };
+
+      user = lib.mkOption {
+        type = lib.types.nonEmptyStr;
+        default = "sylkserver";
+        description = "User account under which SylkServer runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.nonEmptyStr;
+        default = "sylkserver";
+        description = "Group under which SylkServer runs.";
+      };
+
+      stateDir = lib.mkOption {
+        type = lib.types.path;
+        default = "/var/lib/sylkserver";
+        description = "Directory to store SylkServer data and configuration.";
+      };
+
+      # See configuration samples for options
+      # e.g. https://github.com/AGProjects/sylkserver/blob/master/config.ini.sample
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          options = {
+            config = lib.mkOption {
+              type = lib.types.submodule (import ./config-modules/config.nix args);
+              default = { };
+              description = "Main SylkServer configuration.";
+            };
+            conference = lib.mkOption {
+              type = lib.types.submodule (import ./config-modules/conference.nix args);
+              default = { };
+              description = "Conference application configuration.";
+            };
+            auth = lib.mkOption {
+              type = lib.types.submodule {
+                freeformType = settingsFormat.type;
+                options = { };
+              };
+              default = { };
+              description = "Authentication configuration.";
+            };
+            playback = lib.mkOption {
+              type = lib.types.submodule {
+                freeformType = settingsFormat.type;
+                options = { };
+              };
+              default = { };
+              description = "Playback application configuration.";
+            };
+            webrtcgateway = lib.mkOption {
+              type = lib.types.submodule {
+                freeformType = settingsFormat.type;
+                options = { };
+              };
+              default = { };
+              description = "WebRTC gateway configuration.";
+            };
+            xmppgateway = lib.mkOption {
+              type = lib.types.submodule (import ./config-modules/xmppgateway.nix args);
+              default = { };
+              description = "XMPP gateway configuration.";
+            };
+            ircconference = lib.mkOption {
+              type = lib.types.submodule {
+                freeformType = settingsFormat.type;
+                options = { };
+              };
+              default = { };
+              description = "IRC conference configuration.";
+            };
+          };
+        };
+        default = { };
+        description = "SylkServer configuration files.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # TODO: dynamic user?
+    # there were some issues with using a dynamic user (tied to uid and gid)
+    # that may warrant patching the software
+    users.groups.${cfg.group} = { };
+    users.users.${cfg.user} = {
+      description = "SylkServer service user";
+      home = cfg.stateDir;
+      createHome = true;
+      isSystemUser = true;
+      group = cfg.group;
+    };
+
+    # TODO: the server requies `/var/spool/sylkserver` to exist despite
+    # changing `spool_dir` to something else. find out why this happens and
+    # remove the hardcoded value
+    systemd.tmpfiles.settings = {
+      "10-sylkserver"."/var/spool/sylkserver".d = {
+        group = cfg.group;
+        user = cfg.user;
+        mode = "075";
+      };
+    };
+
+    systemd.services.sylkserver = {
+      description = "SylkServer SIP/XMPP/WebRTC Application Server";
+      wantedBy = [
+        "multi-user.target"
+      ];
+      after = [
+        "network.target"
+        "systemd-tmpfiles-setup.service"
+      ];
+      requires = [
+        "systemd-tmpfiles-setup.service"
+      ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+
+        ExecStart = toString [
+          (lib.getExe' cfg.package "sylk-server")
+          (lib.optionalString cfg.debug "--debug")
+          "--no-fork"
+          "--config-dir $STATE_DIRECTORY"
+        ];
+
+        LogsDirectory = "sylkserver";
+        RuntimeDirectory = "sylkserver";
+        StateDirectory = "sylkserver";
+        WorkingDirectory = cfg.stateDir;
+
+        Restart = "on-failure";
+        RestartSec = 5;
+      };
+
+      unitConfig = {
+        StartLimitBurst = 5;
+        StartLimitInterval = 100;
+      };
+
+      preStart = ''
+        # create config files
+        ${lib.concatMapStringsSep "\n" (name: ''
+          cat > $STATE_DIRECTORY/${name}.ini <<EOF
+          ${lib.generators.toINI { } cfg.settings.${name}}
+          EOF
+        '') (lib.attrNames cfg.settings)}
+      '';
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [
+        cfg.settings.config.SIP.local_tcp_port
+        cfg.settings.config.SIP.local_tls_port
+        cfg.settings.config.WebServer.local_port
+        cfg.settings.xmppgateway.general.local_port
+      ];
+      allowedUDPPorts = [
+        cfg.settings.config.SIP.local_udp_port
+      ];
+    };
+  };
+}
diff --git a/pkgs/by-name/sy/sylkserver/package.nix b/pkgs/by-name/sy/sylkserver/package.nix
index 154cfcdb3db5..6b3357f9ecc7 100644
--- a/pkgs/by-name/sy/sylkserver/package.nix
+++ b/pkgs/by-name/sy/sylkserver/package.nix
@@ -34,6 +34,7 @@ python3Packages.buildPythonApplication rec {
     dnspython
     klein
     lxml
+    lxml-html-clean
     msrplib
     python3-eventlib
     python3-gnutls
@@ -50,6 +51,13 @@ python3Packages.buildPythonApplication rec {
   versionCheckProgram = "${placeholder "out"}/bin/sylk-server";
   versionCheckProgramArg = "--version";
 
+  # copy config file examples
+  postInstall = ''
+    for file in *.ini.sample; do
+      install -Dm0644 $file $out/share/sylkserver/examples/''${file%.*}
+    done
+  '';
+
   meta = {
     description = "SIP/XMPP/WebRTC Application Server";
     homepage = "https://sylkserver.com/";
