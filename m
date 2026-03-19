From: "Tom Cammann" <tom.cammann@forgerock.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbittorrent: add WebUI password file option
Date: Thu, 19 Mar 2026 23:53:22 +0000
Message-ID: <501463.patch.be20a428b830@nixpkgs.nixlore.dev>
In-Reply-To: <501463@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463/commits/be20a428b83031bf6a4fe9de23c9bb55c51a1310
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow the WebUI password to be supplied through a file, enabling
integration with secret management tools such as sops-nix.

Load the password through systemd credentials and hash it at startup.
Document that enabling this option regenerates the configuration on
each start and requires serverConfig for persistent settings.

Test authentication and failures for empty or missing password files.
---
 .../modules/services/torrent/qbittorrent.nix  | 79 +++++++++++++++++--
 nixos/tests/qbittorrent.nix                   | 57 +++++++++++++
 2 files changed, 129 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
index 9d410d3a5bb6..dd9109ff09eb 100644
--- a/nixos/modules/services/torrent/qbittorrent.nix
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -54,6 +54,46 @@ let
         mkKeyValueDefault { } sep k v;
   };
   generatedConfigFile = pkgs.writeText "qBittorrent.conf" (gendeepINI cfg.serverConfig);
+  sourceConfigFile = if cfg.configFile != null then cfg.configFile else generatedConfigFile;
+
+  pbkdf2Script = pkgs.writers.writePython3 "qbittorrent-pbkdf2" { } ''
+    import base64
+    import configparser
+    import hashlib
+    import os
+    import sys
+
+    password_file = sys.argv[1]
+    config_file = sys.argv[2]
+
+    with open(password_file) as f:
+        password = f.read().rstrip('\n')
+
+    if not password:
+        print("Error: password file is empty", file=sys.stderr)
+        sys.exit(1)
+
+    salt = os.urandom(16)
+    dk = hashlib.pbkdf2_hmac(
+        'sha512', password.encode('utf-8'), salt, 100000, dklen=64
+    )
+    salt_b64 = base64.b64encode(salt).decode()
+    dk_b64 = base64.b64encode(dk).decode()
+    pbkdf2 = f"@ByteArray({salt_b64}:{dk_b64})"
+
+    config = configparser.RawConfigParser()
+    config.optionxform = str
+    config.read(config_file)
+
+    if not config.has_section('Preferences'):
+        config.add_section('Preferences')
+    config.set('Preferences', 'WebUI\\Password_PBKDF2', pbkdf2)
+
+    with open(config_file, 'w') as f:
+        config.write(f, space_around_delimiters=False)
+  '';
+
+  configPath = "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf";
 in
 {
   options.services.qbittorrent = {
@@ -145,6 +185,22 @@ in
       '';
     };
 
+    webuiPasswordFile = mkOption {
+      type = nullOr path;
+      default = null;
+      description = ''
+        Path to a file containing the plaintext WebUI password.
+        The password is hashed using PBKDF2-HMAC-SHA512 and injected
+        into the config at service startup.
+
+        Enabling this option replaces the configuration file at every service
+        startup, even when {option}`services.qbittorrent.serverConfig` is empty.
+        Configure persistent settings with
+        {option}`services.qbittorrent.serverConfig` or {option}`services.qbittorrent.configFile`,
+        as changes made through the WebUI will be lost when the service restarts.
+      '';
+    };
+
     extraArgs = mkOption {
       type = listOf str;
       default = [ ];
@@ -188,18 +244,24 @@ in
         wantedBy = [ "multi-user.target" ];
         restartTriggers = optionals (cfg.serverConfig != { }) [ generatedConfigFile ];
 
+        # qBittorrent expects a writable config file, so copy the source
+        # config into the profile before startup and optionally inject the
+        # hashed WebUI password.
+        preStart =
+          mkIf (cfg.serverConfig != { } || cfg.configFile != null || cfg.webuiPasswordFile != null)
+            ''
+              ${pkgs.coreutils}/bin/install -Dm600 ${lib.escapeShellArg sourceConfigFile} ${lib.escapeShellArg configPath}
+
+              ${lib.optionalString (cfg.webuiPasswordFile != null) ''
+                ${pbkdf2Script} "$CREDENTIALS_DIRECTORY/webui-password" ${lib.escapeShellArg configPath}
+              ''}
+            '';
+
         serviceConfig = {
           Type = "simple";
           User = cfg.user;
           Group = cfg.group;
 
-          # the config file has to be writable, so we have to do this weird dance
-          ExecStartPre = lib.mkIf (cfg.serverConfig != { } || cfg.configFile != null) ''
-            ${pkgs.coreutils}/bin/install -Dm600 ${
-              if cfg.serverConfig != { } then generatedConfigFile else cfg.configFile
-            } "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"
-          '';
-
           ExecStart = utils.escapeSystemdExecArgs (
             [
               (getExe cfg.package)
@@ -209,6 +271,9 @@ in
             ++ optionals (cfg.torrentingPort != null) [ "--torrenting-port=${toString cfg.torrentingPort}" ]
             ++ cfg.extraArgs
           );
+          LoadCredential = mkIf (cfg.webuiPasswordFile != null) [
+            "webui-password:${cfg.webuiPasswordFile}"
+          ];
           TimeoutStopSec = 1800;
 
           # https://github.com/qbittorrent/qBittorrent/pull/6806#discussion_r121478661
diff --git a/nixos/tests/qbittorrent.nix b/nixos/tests/qbittorrent.nix
index 589c24ae92c9..6fe14cca95a9 100644
--- a/nixos/tests/qbittorrent.nix
+++ b/nixos/tests/qbittorrent.nix
@@ -46,6 +46,18 @@ in
           serverConfig.Preferences.WebUI.Port = "8181";
         };
       };
+
+      specialisation.passwordFile.configuration = {
+        services.qbittorrent = {
+          enable = true;
+          webuiPort = null;
+          webuiPasswordFile = "/run/secrets/qbittorrent-password";
+          serverConfig.Preferences.WebUI = {
+            Username = "user";
+            Port = "8181";
+          };
+        };
+      };
     };
     # Seperate vm because it's not possible to reboot into a specialisation with
     # switch-to-configuration: https://github.com/NixOS/nixpkgs/issues/82851
@@ -92,6 +104,7 @@ in
       portChange = "${simpleSpecPath}/portChange";
       openPorts = "${simpleSpecPath}/openPorts";
       serverConfig = "${simpleSpecPath}/serverConfig";
+      passwordFile = "${simpleSpecPath}/passwordFile";
       serverConfigChange = "${declarativeSpecPath}/serverConfigChange";
       runtimeConfigFile = "${declarativeSpecPath}/runtimeConfigFile";
       runtimeConfig = hostPkgs.writeText "qBittorrent.conf" ''
@@ -252,5 +265,49 @@ in
           )
           assert prefs["web_ui_port"] == 8282, prefs["web_ui_port"]
           assert prefs["web_ui_api_key"] == "${apiKey}", prefs["web_ui_api_key"]
+
+      # Password file tests
+
+      with subtest("webuiPasswordFile injects password at startup"):
+          # Create the password file and remove any existing config to test
+          # the "no prior config" case
+          simple.succeed("mkdir -p /run/secrets")
+          simple.succeed("echo -n adminadmin > /run/secrets/qbittorrent-password")
+          simple.succeed("rm -rf /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf")
+
+          simple.succeed("${passwordFile}/bin/switch-to-configuration test")
+          test_webui(simple, 8181)
+
+          # Verify authentication works with the injected password
+          qb_url = "http://localhost:8181"
+          api_url = f"{qb_url}/api/v2"
+          result = simple.succeed(
+              f'curl --header "Referer: {qb_url}" '
+              f'--data "username=user&password=adminadmin" '
+              f'{api_url}/auth/login'
+          )
+          assert "Ok" in result, f"Login failed, got: {result}"
+
+      with subtest("webuiPasswordFile rejects empty password files"):
+          simple.succeed(": > /run/secrets/qbittorrent-password")
+          simple.succeed("rm -f /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf")
+
+          simple.succeed("${passwordFile}/bin/switch-to-configuration test")
+          simple.fail("systemctl restart qbittorrent.service")
+          simple.succeed("systemctl is-failed qbittorrent.service")
+          simple.succeed(
+              "journalctl -u qbittorrent.service -b --no-pager | grep -F 'Error: password file is empty'"
+          )
+
+      with subtest("webuiPasswordFile fails clearly when the password file is missing"):
+          simple.succeed("systemctl reset-failed qbittorrent.service")
+          simple.succeed("rm -f /run/secrets/qbittorrent-password")
+          simple.succeed("rm -f /var/lib/qBittorrent/qBittorrent/config/qBittorrent.conf")
+
+          simple.fail("${passwordFile}/bin/switch-to-configuration test")
+          simple.succeed("systemctl is-failed qbittorrent.service")
+          simple.succeed(
+              "journalctl -u qbittorrent.service -b --no-pager | grep -E 'Failed to set up credentials|Failed at step CREDENTIALS|No such file or directory'"
+          )
     '';
 }
