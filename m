From: =?utf-8?q?Andr=C3=A9s_Zambrano?= <andreszb@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dynacat: init module
Date: Fri, 18 Sep 2026 01:32:36 +0000
Message-ID: <564403.patch.9ad27931bb48@nixpkgs.nixlore.dev>
In-Reply-To: <564403@nixpkgs.nixlore.dev>
References: <564403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564403/commits/9ad27931bb4871e9024bb00490de431c64439bb5
X-GitHub-Login: andreszb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/dynacat.nix   | 261 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/dynacat.nix                       |  95 +++++++
 pkgs/by-name/dy/dynacat/package.nix           |   8 +-
 6 files changed, 367 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/web-apps/dynacat.nix
 create mode 100644 nixos/tests/dynacat.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 418855611cb9..097a01393b40 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -125,6 +125,8 @@
 
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
+- [Dynacat](https://github.com/Panonim/dynacat), a self-hosted dashboard forked from Glance, with OIDC login, a web UI editor and a read-only JSON API. Available as [services.dynacat](#opt-services.dynacat.enable).
+
 - [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
 
 - [Grist](https://www.getgrist.com/), a powerful spreadsheet alternative. Available as [services.grist](#opt-services.grist.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..2fac27dd2e2e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1729,6 +1729,7 @@
   ./services/web-apps/dolibarr.nix
   ./services/web-apps/drasl.nix
   ./services/web-apps/drupal.nix
+  ./services/web-apps/dynacat.nix
   ./services/web-apps/echoip.nix
   ./services/web-apps/elk.nix
   ./services/web-apps/engelsystem.nix
diff --git a/nixos/modules/services/web-apps/dynacat.nix b/nixos/modules/services/web-apps/dynacat.nix
new file mode 100644
index 000000000000..294a51383214
--- /dev/null
+++ b/nixos/modules/services/web-apps/dynacat.nix
@@ -0,0 +1,261 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.dynacat;
+
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    types
+    ;
+
+  settingsFormat = pkgs.formats.yaml { };
+  settingsFile = "/run/dynacat/dynacat.yml";
+in
+{
+  options.services.dynacat = {
+    enable = mkEnableOption "Dynacat, a self-hosted dashboard";
+    package = mkPackageOption pkgs "dynacat" { };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          server = {
+            host = mkOption {
+              description = "Dynacat bind address";
+              default = "127.0.0.1";
+              example = "0.0.0.0";
+              type = types.str;
+            };
+            port = mkOption {
+              description = "Dynacat port to listen on";
+              default = 8080;
+              example = 5678;
+              type = types.port;
+            };
+            assets-path = mkOption {
+              description = ''
+                Directory served under `/assets/`, for self-hosted icons and
+                custom CSS. Upstream's default only exists inside its container
+                image.
+              '';
+              default = "/var/lib/dynacat/assets";
+              type = types.str;
+            };
+            cache-dir = mkOption {
+              description = "Directory where Dynacat caches remote images";
+              default = "/var/cache/dynacat";
+              type = types.str;
+            };
+            db-path = mkOption {
+              description = ''
+                SQLite database used by `to-do` widgets with `storage: server`.
+              '';
+              default = "/var/lib/dynacat/dynacat.db";
+              type = types.str;
+            };
+            allow-editing = mkOption {
+              description = ''
+                Whether the web UI editor may change the configuration.
+
+                The configuration file is regenerated from
+                {option}`services.dynacat.settings` every time the service
+                starts, so changes made in the editor are lost on the next
+                restart. Enable this to lay out pages in the editor and copy
+                the result back into {option}`services.dynacat.settings`.
+
+                Upstream enables the editor by default; this module does not,
+                because without an `auth` section anyone who can reach Dynacat
+                could rewrite its configuration.
+              '';
+              default = false;
+              example = true;
+              type = types.bool;
+            };
+          };
+          pages = mkOption {
+            type = settingsFormat.type;
+            description = ''
+              List of pages to be present on the dashboard.
+
+              See <https://github.com/Panonim/dynacat/blob/main/docs/docs/configuration.md#pages--columns>
+            '';
+            default = [
+              {
+                name = "Calendar";
+                columns = [
+                  {
+                    size = "full";
+                    widgets = [ { type = "calendar"; } ];
+                  }
+                ];
+              }
+            ];
+            example = [
+              {
+                name = "Home";
+                columns = [
+                  {
+                    size = "full";
+                    widgets = [
+                      { type = "calendar"; }
+                      {
+                        type = "weather";
+                        location = {
+                          _secret = "/var/lib/secrets/dynacat/location";
+                        };
+                      }
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Configuration written to a yaml file that is read by Dynacat. See
+        <https://github.com/Panonim/dynacat/blob/main/docs/docs/configuration.md>
+        for more.
+
+        Settings containing secret data should be set to an
+        attribute set with this format: `{ _secret = "/path/to/secret"; }`.
+        See the example in `services.dynacat.settings.pages` at the weather widget
+        with a location secret to get a better picture of this.
+
+        Alternatively, you can use a single file with environment variables,
+        see `services.dynacat.environmentFile`.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      description =
+        let
+          singleQuotes = "''";
+        in
+        ''
+          Path to an environment file as defined in {manpage}`systemd.exec(5)`.
+
+          See upstream documentation
+          <https://github.com/Panonim/dynacat/blob/main/docs/docs/configuration.md#environment-variables>.
+
+          Example content of the file:
+          ```
+          TIMEZONE=Europe/Paris
+          ```
+
+          Example `services.dynacat.settings.pages` configuration:
+          ```nix
+            [
+              {
+                name = "Home";
+                columns = [
+                  {
+                    size = "full";
+                    widgets = [
+                      {
+                        type = "clock";
+                        timezone = "\''${TIMEZONE}";
+                        label = "Local Time";
+                      }
+                    ];
+                  }
+                ];
+              }
+            ];
+          ```
+
+          Note that when using Dynacat's `''${ENV_VAR}` syntax in Nix,
+          you need to escape it as follows: use `\''${ENV_VAR}` in `"` strings
+          and `${singleQuotes}''${ENV_VAR}` in `${singleQuotes}` strings.
+
+          Alternatively, you can put each secret in it's own file,
+          see `services.dynacat.settings`.
+        '';
+      default = null;
+      example = "/var/lib/secrets/dynacat";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for Dynacat.
+        This adds `services.dynacat.settings.server.port` to `networking.firewall.allowedTCPPorts`.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.dynacat = {
+      description = "Dynacat dashboard server";
+      wantedBy = [ "multi-user.target" ];
+      # OIDC discovery and remote widgets need the network as soon as Dynacat starts.
+      wants = [ "network-online.target" ];
+      # adding nss-user-lookup.target is a fix for https://github.com/NixOS/nixpkgs/issues/409348
+      after = [
+        "network-online.target"
+        "nss-user-lookup.target"
+      ];
+      requires = [
+        "nss-user-lookup.target"
+      ];
+
+      serviceConfig = {
+        ExecStartPre =
+          # Use "+" to run as root because the secrets may not be accessible to dynacat
+          "+"
+          + pkgs.writeShellScript "dynacat-start-pre" ''
+            umask 0077
+            ${utils.genJqSecretsReplacementSnippet cfg.settings settingsFile}
+            chown $USER ${settingsFile}
+          '';
+        ExecStart = "${getExe cfg.package} --config ${settingsFile}";
+        Restart = "on-failure";
+        WorkingDirectory = "/var/lib/dynacat";
+        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        StateDirectory = [
+          "dynacat"
+          "dynacat/assets"
+        ];
+        CacheDirectory = "dynacat";
+        RuntimeDirectory = "dynacat";
+        RuntimeDirectoryMode = "0755";
+        PrivateTmp = true;
+        DynamicUser = true;
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        PrivateUsers = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
+        ProcSubset = "all";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.settings.server.port ]; };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    andreszb
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index efc2fc11548c..92e765501f98 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -596,6 +596,7 @@ in
   dufs = runTest ./dufs.nix;
   duplicity = runTest ./duplicity.nix;
   dwl = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./dwl.nix;
+  dynacat = runTest ./dynacat.nix;
   e57inspector = import ./e57inspector.nix { inherit pkgs runTest; };
   early-mount-options = runTest ./early-mount-options.nix;
   earlyoom = runTestOn [ "x86_64-linux" ] ./earlyoom.nix;
diff --git a/nixos/tests/dynacat.nix b/nixos/tests/dynacat.nix
new file mode 100644
index 000000000000..706266defd22
--- /dev/null
+++ b/nixos/tests/dynacat.nix
@@ -0,0 +1,95 @@
+{ config, lib, ... }:
+
+{
+  name = "dynacat";
+
+  containers = {
+    machine_default =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [ pkgs.curl ];
+        services.dynacat = {
+          enable = true;
+        };
+      };
+
+    machine_configured =
+      { pkgs, ... }:
+      let
+        # Do not use this in production. This will make the secret world-readable
+        # in the Nix store
+        secrets.dynacat-location.path = toString (pkgs.writeText "location-secret" "Nivelles, Belgium");
+      in
+      {
+        environment.systemPackages = [ pkgs.curl ];
+        services.dynacat = {
+          enable = true;
+          settings = {
+            server = {
+              port = 5678;
+              allow-editing = true;
+            };
+            pages = [
+              {
+                name = "Home";
+                columns = [
+                  {
+                    size = "full";
+                    widgets = [
+                      { type = "calendar"; }
+                      {
+                        type = "weather";
+                        location = {
+                          _secret = secrets.dynacat-location.path;
+                        };
+                      }
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
+        };
+      };
+  };
+
+  extraPythonPackages =
+    p: with p; [
+      beautifulsoup4
+      pyyaml
+      types-pyyaml
+      types-beautifulsoup4
+    ];
+
+  testScript = ''
+    from bs4 import BeautifulSoup
+    import yaml
+
+    machine_default.wait_for_unit("dynacat.service")
+    machine_default.wait_for_open_port(8080)
+
+    machine_configured.wait_for_unit("dynacat.service")
+    machine_configured.wait_for_open_port(5678)
+
+    with subtest("footer shows the packaged version"):
+        soup = BeautifulSoup(machine_default.succeed("curl -sf http://localhost:8080"), "html.parser")
+        expected_version = "${config.containers.machine_default.services.dynacat.package.version}"
+        assert any(a.text == expected_version for a in soup.select(".footer a"))
+
+    with subtest("_secret values are substituted"):
+        yaml_contents = machine_configured.succeed("cat /run/dynacat/dynacat.yml")
+        yaml_parsed = yaml.load(yaml_contents, Loader=yaml.FullLoader)
+        location = yaml_parsed["pages"][0]["columns"][0]["widgets"][1]["location"]
+        assert location == "Nivelles, Belgium"
+
+    with subtest("web UI editor is off by default"):
+        machine_default.succeed(
+            "curl -s -o /dev/null -w '%{http_code}' http://localhost:8080/api/editor/config | grep -x 403"
+        )
+
+    with subtest("web UI editor can be turned on"):
+        machine_configured.succeed("curl -sf http://localhost:5678/api/editor/config")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ andreszb ];
+}
diff --git a/pkgs/by-name/dy/dynacat/package.nix b/pkgs/by-name/dy/dynacat/package.nix
index 64574279b889..116dd8d0c1ab 100644
--- a/pkgs/by-name/dy/dynacat/package.nix
+++ b/pkgs/by-name/dy/dynacat/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -30,7 +31,12 @@ buildGoModule (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      service = nixosTests.dynacat;
+    };
+  };
 
   meta = {
     description = "Self-hosted dashboard focused on dynamic updates and integrations, forked from Glance";
