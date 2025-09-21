From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hydroxide: init module
Date: Sun, 21 Sep 2025 09:55:21 +0000
Message-ID: <444924.patch.b37f3402501d@nixpkgs.nixlore.dev>
In-Reply-To: <444924@nixpkgs.nixlore.dev>
References: <444924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444924/commits/b37f3402501d0724d1ff7a527bf531feccc834e7
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md      |   2 +
 nixos/modules/module-list.nix             |   1 +
 nixos/modules/services/mail/hydroxide.nix | 221 ++++++++++++++++++++++
 3 files changed, 224 insertions(+)
 create mode 100644 nixos/modules/services/mail/hydroxide.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index e89a2ae6f39d..1dcd66ac4c19 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -178,6 +178,8 @@
 
 - Added `dell-bios-fan-control` package and service.
 
+- [hydroxide](https://github.com/emersion/hydroxide), a third-party open-source ProtonMail bridge server. Available as [services.hydroxide](#opt-services.hydroxide.enable)
+
 - `openrgb` was updated to 1.0rc2, which now uses Plugin API version 4.
   Some existing OpenRGB plugins may be incompatible or require updates.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cb003fc2709e..767ebfa020ab 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -756,6 +756,7 @@
   ./services/mail/dspam.nix
   ./services/mail/exim.nix
   ./services/mail/goeland.nix
+  ./services/mail/hydroxide.nix
   ./services/mail/listmonk.nix
   ./services/mail/maddy.nix
   ./services/mail/mail.nix
diff --git a/nixos/modules/services/mail/hydroxide.nix b/nixos/modules/services/mail/hydroxide.nix
new file mode 100644
index 000000000000..8af56e4de406
--- /dev/null
+++ b/nixos/modules/services/mail/hydroxide.nix
@@ -0,0 +1,221 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.hydroxide;
+in
+{
+  options.services.hydroxide =
+    let
+      inherit (lib)
+        mkOption
+        mkEnableOption
+        mkPackageOption
+        types
+        ;
+      pathNotInStore = types.pathWith {
+        absolute = true;
+        inStore = false;
+      };
+    in
+    {
+      enable = mkEnableOption "hydroxide service";
+      package = mkPackageOption pkgs "hydroxide" { };
+
+      debug = mkEnableOption "debug logs";
+
+      authfile = mkOption {
+        type = types.nullOr pathNotInStore;
+        default = null;
+        description = ''
+          Path to auth.json file.
+
+          Optional. Please note that this would overwrite any logins configured manually using the auth subcommand.
+
+          Do NOT use a path from the nix store here!
+        '';
+      };
+
+      api-endpoint = mkOption {
+        type = types.str;
+        default = "https://mail.proton.me/api";
+        description = ''
+          ProtonMail API endpoint.
+        '';
+      };
+      app-version = mkOption {
+        type = types.str;
+        default = "Other";
+        description = ''
+          ProtonMail application user-agent or version.
+
+          Used internally by the ProtonMail backend to identify the client.
+        '';
+      };
+
+      smtp = {
+        enable = mkEnableOption "SMTP for hydroxide serve" // {
+          default = true;
+        };
+        host = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          description = "Allowed SMTP email hostname on which hydroxide listens";
+        };
+        port = mkOption {
+          type = types.port;
+          default = 1025;
+          description = "SMTP port on which hydroxide listens";
+        };
+      };
+
+      imap = {
+        enable = mkEnableOption "IMAP for hydroxide serve" // {
+          default = true;
+        };
+        host = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          description = "Allowed IMAP email hostname on which hydroxide listens";
+        };
+        port = mkOption {
+          type = types.port;
+          default = 1143;
+          description = "IMAP port on which hydroxide listens";
+        };
+      };
+
+      carddav = {
+        enable = lib.mkEnableOption "CardDAV for hydroxide serve" // {
+          default = true;
+        };
+        host = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          description = "Allowed CardDAV hostname on which hydroxide listens";
+        };
+        port = mkOption {
+          type = types.port;
+          default = 8080;
+          description = "CardDAV port on which hydroxide listens";
+        };
+      };
+
+      tls = {
+        cert = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          example = "/path/to/cert.pem";
+          description = ''
+            Path to the certificate to use for incoming connections (Optional)
+          '';
+        };
+        key = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          example = "/path/to/key.pem";
+          description = ''
+            Path to the certificate key to use for incoming connections (Optional)
+          '';
+        };
+        client-ca = mkOption {
+          type = types.nullOr types.path;
+          default = null;
+          example = "/path/to/ca.pem";
+          description = ''
+            If set, clients must provide a certificate signed by the given CA (Optional)
+          '';
+        };
+      };
+    };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.hydroxide = {
+      description = "Third-party, open-source ProtonMail bridge";
+
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "network.target" ];
+      after = [ "network.target" ];
+      restartTriggers = [ cfg.authfile ];
+
+      serviceConfig = {
+        ExecStartPre = lib.mkIf (cfg.authfile != null) ''
+          ln -sfn "$CREDENTIALS_DIRECTORY/auth" $STATE_DIRECTORY/auth.json
+        '';
+        ExecStart =
+          let
+            globalArgs = lib.cli.toGNUCommandLineShell { mkOptionName = k: "-${k}"; } {
+              inherit (cfg) debug api-endpoint app-version;
+
+              disable-smtp = !cfg.smtp.enable;
+              disable-imap = !cfg.imap.enable;
+              disable-carddav = !cfg.carddav.enable;
+
+              tls-cert = cfg.tls.cert;
+              tls-key = cfg.tls.key;
+              tls-client-ca = cfg.tls.client-ca;
+
+              smtp-host = cfg.smtp.host;
+              smtp-port = cfg.smtp.port;
+
+              imap-host = cfg.imap.host;
+              imap-port = cfg.imap.port;
+
+              carddav-host = cfg.carddav.host;
+              carddav-port = cfg.carddav.port;
+            };
+          in
+          "${lib.getExe cfg.package} ${globalArgs} serve";
+
+        DynamicUser = true;
+        StateDirectory = "hydroxide";
+
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        LoadCredential = if cfg.authfile != null then "auth:${cfg.authfile}" else null;
+
+        # hardening
+        KeyringMode = "private";
+        MemoryDenyWriteExecute = true;
+        CapabilityBoundingSet = "";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        DevicePolicy = "closed";
+        ProtectSystem = "strict";
+        ProtectControlGroups = "strict";
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
+        LimitNOFILE = 65536;
+      };
+    };
+
+    # XXX: maybe wrap so it manages global StateDirectory instead of user's?
+    # so that e.g. manual hydroxide auth ... command would just work (tm)
+    environment.systemPackages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    griffi-gh
+  ];
+}
