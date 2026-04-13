From: "Kruemmelspalter" <kruemmelspalter@kruemmelspalter.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/autokuma: init module
Date: Mon, 13 Apr 2026 15:44:43 +0000
Message-ID: <509610.patch.2d25e7db1721@nixpkgs.nixlore.dev>
In-Reply-To: <509610@nixpkgs.nixlore.dev>
References: <509610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509610/commits/2d25e7db1721c82a0159ee583cf89fc9271c5cba
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/monitoring/autokuma.nix  | 339 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/autokuma.nix                      |  98 +++++
 5 files changed, 441 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/autokuma.nix
 create mode 100644 nixos/tests/autokuma.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5e93cb7c77b9..646e364ba026 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -90,6 +90,8 @@
 
 - [OpenSearch Dashboards](https://opensearch.org/platform/opensearch-dashboards/), a powerful, open-source visualization tool that you can use to explore, analyze, and understand your data in real time. Available as [services.opensearch-dashboards](#opt-services.opensearch-dashboards.enable).
 
+- [Autokuma](https://github.com/BigBoot/AutoKuma), automatically sets up uptime-kuma monitors from docker container labels and from files, now also configurable using nix as [services.autokuma](#opt-services.autokuma.enable)
+
 - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
 
 - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7fb0c1e79616..5114d120b564 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1042,6 +1042,7 @@
   ./services/monitoring/amazon-cloudwatch-agent.nix
   ./services/monitoring/apcupsd.nix
   ./services/monitoring/arbtt.nix
+  ./services/monitoring/autokuma.nix
   ./services/monitoring/below.nix
   ./services/monitoring/beszel-agent.nix
   ./services/monitoring/beszel-hub.nix
diff --git a/nixos/modules/services/monitoring/autokuma.nix b/nixos/modules/services/monitoring/autokuma.nix
new file mode 100644
index 000000000000..ce3249284e1b
--- /dev/null
+++ b/nixos/modules/services/monitoring/autokuma.nix
@@ -0,0 +1,339 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.services.autokuma;
+  monitorDir =
+    pkgs.runCommand "autokuma-monitors"
+      {
+        nativeBuildInputs = [ pkgs.jq ];
+        value = builtins.toJSON cfg.staticMonitors;
+        passAsFile = [ "value" ];
+        preferLocalBuild = true;
+      }
+      ''
+        mkdir $out
+        jq -rc "to_entries | .[] | [.key,.value] | .[]" $valuePath | while IFS= read -r filename ; do
+          IFS= read -r content
+          echo "$content" > "$out/$filename.json"
+        done
+      '';
+  settingsFormat = pkgs.formats.json { };
+
+  inherit (lib) mkOption mkEnableOption mkPackageOption;
+  inherit (lib.types)
+    attrsOf
+    bool
+    enum
+    int
+    lines
+    listOf
+    nullOr
+    path
+    str
+    submodule
+    attrs
+    oneOf
+    ;
+in
+{
+  options.services.autokuma = {
+    enable = mkEnableOption "autokuma";
+    package = mkPackageOption pkgs "autokuma" { };
+
+    dockerAddToGroups = mkOption {
+      description = "Whether to automaitcally add autokuma user to docker/podman group if docker/podman is enabled.";
+      default = true;
+      type = bool;
+    };
+    staticMonitors = mkOption {
+      description = ''
+        Every element of this list is a file, containing an array of static monitors, see <https://github.com/BigBoot/AutoKuma/blob/master/monitors> for examples.
+
+        For example `{ foo = [ { ... } ]; } is written to a file called `foo.json`, so if one wants to use the first defined item (e. g. group), one needs to use `\"foo[0]\"`.
+      '';
+      type = attrsOf (listOf attrs);
+      default = { };
+    };
+    settings = mkOption {
+      description = ''
+        Settings for autokuma, which are passed in a config file.
+
+        Do not set secrets here, use {option}`services.autokuma.environmentFile` instead.
+      '';
+      type = submodule {
+        freeformType = settingsFormat.type;
+        options = {
+          static_monitors = lib.mkOption {
+            type = nullOr path;
+            default = null;
+            description = ''
+              The directory in which static monitor definitions reside.
+
+              Set per default to the static monitor directory generated from {option}`services.autokuma.staticMonitors`, but can be set to a custom directory to supply the configuration files differently.
+            '';
+          };
+          tag_name = mkOption {
+            description = "The name of the AutoKuma tag, used to track managed containers";
+            default = null;
+            type = nullOr str;
+            example = "autokuma";
+          };
+          tag_color = mkOption {
+            description = "The color of the AutoKuma tag";
+            default = null;
+            type = nullOr str;
+            example = "#42C0FB";
+          };
+          default_settings = mkOption {
+            description = "Default settings applied to all generated monitors";
+            default = "";
+            type = lines;
+            example = ''
+              docker.docker_container: {{container_name}}
+              http.max_redirects: 10
+              *.max_retries: 3
+            '';
+          };
+          on_delete = mkOption {
+            description = "Specify what should happen to a monitor if the autokuma id is not found anymore, either `delete` or `keep`";
+            default = "keep";
+            type = enum [
+              "delete"
+              "keep"
+            ];
+            example = "delete";
+          };
+          delete_grace_period = mkOption {
+            description = "How long to wait in seconds before deleting the entity if the autokuma is not not found anymore (no-op if on_delete is keep)";
+            default = 60;
+            type = int;
+            example = 120;
+          };
+          insecure_env_access = mkOption {
+            description = "Allow access to all env variables in templates, by default only variables starting with `AUTOKUMA__ENV__` can be accessed";
+            default = false;
+            type = bool;
+            example = true;
+          };
+          snippets = mkOption {
+            description = "Define snippets, see https://github.com/BigBoot/AutoKuma/tree/master?tab=readme-ov-file#snippets-";
+            default = { };
+            type = attrsOf lines;
+            example = {
+              web = ''
+                {{ container_name }}_http.http.name: {{ container_name }}
+                {{ container_name }}_http.http.url: https://{{ args[0] }}:{{ args[1] }}
+                {{ container_name }}_docker.docker.name: {{ container_name }}_docker
+                {{ container_name }}_docker.docker.docker_name: {{ container_name }}
+              '';
+            };
+          };
+          kuma = {
+            url = mkOption {
+              description = "URL of the Uptime-Kuma instance";
+              type = nullOr str;
+              default = null;
+            };
+            username = mkOption {
+              description = "Username of the Uptime-Kuma instance";
+              type = nullOr str;
+              default = null;
+            };
+            password = mkOption {
+              description = "Password can not be set in plain text; supply AUTOKUMA__KUMA__PASSWORD using an environment file in {option}`services.autokuma.environmentFile` instead";
+              type = enum [ null ];
+              default = null;
+            };
+            mfa_secret = mkOption {
+              description = "The MFA secret. Used to generate a tokens for logging into Uptime Kuma (alternative to a single_use mfa_token)";
+              default = null;
+              type = nullOr str;
+              example = "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA";
+            };
+            headers = mkOption {
+              description = "List of HTTP headers to send when connecting to Uptime Kuma";
+              default = [ ];
+              type = listOf str;
+              example = [
+                "X-Foo=bar" # Yes, the '=' is not a typo, this is hardcoded at https://github.com/BigBoot/AutoKuma/blob/2fffa28564e37cb846a6aec22d58b56eca8ca25e/kuma-client/src/client.rs#L108
+                "X-Bar=baz"
+              ];
+            };
+            connect_timeout = mkOption {
+              description = "The timeout for the initial connection to Uptime Kuma in seconds";
+              default = 30;
+              type = int;
+              example = 60;
+            };
+            call_timeout = mkOption {
+              description = "The timeout for executing calls to the Uptime Kuma server";
+              default = 30;
+              type = int;
+              example = 60;
+            };
+          };
+          docker = {
+            hosts = mkOption {
+              description = "List of Docker hosts; if null will be filled automatically from system docker and podman config";
+              default = null;
+              type = nullOr (listOf str);
+              example = [ "unix:///var/run/docker.sock" ];
+            };
+            label_prefix = mkOption {
+              description = "Prefix used when scanning for container labels";
+              default = "kuma";
+              type = str;
+            };
+            source = mkOption {
+              description = "Whether monitors should be created from `Containers` or `Services` labels (or `Both`)";
+              default = "Containers";
+              type = enum [
+                "Containers"
+                "Services"
+                "Both"
+              ];
+              example = "Services";
+            };
+            exclude_container_patterns = mkOption {
+              description = "Regex patterns to exclude containers by name";
+              default = [ ];
+              type = listOf str;
+              example = [ "^[a-f0-9]{12}_.*_" ];
+            };
+            tls = {
+              verify = mkOption {
+                description = "Whether to verify the TLS certificate";
+                default = false;
+                type = bool;
+                example = true;
+              };
+              cert = mkOption {
+                description = "The path to a custom tls certificate in PEM format";
+                default = null;
+                type = nullOr path;
+                example = "/path/to/cert.pem";
+              };
+            };
+          };
+          files.follow_symlinks = mkOption {
+            description = "Whether AutoKuma should follow symlinks when looking for 'static monitors'";
+            default = false;
+            type = bool;
+            example = true;
+          };
+        };
+      };
+      default = { };
+    };
+    environmentFile = mkOption {
+      type = oneOf [
+        path
+        (listOf path)
+      ];
+      default = "";
+      description = "List of files with environment variables passed to the systemd service, see See {manpage}`systemd.exec(5)` for details on the format.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.autokuma = {
+      settings = {
+        log_dir = lib.mkDefault "/var/log/autokuma";
+        data_path = lib.mkDefault "/var/lib/autokuma";
+        docker.hosts = lib.mkDefault (
+          lib.optionals config.virtualisation.docker.enable (
+            map (
+              s: if lib.strings.hasPrefix "/" s then "unix://${s}" else s
+            ) config.virtualisation.docker.listenOptions
+          )
+          ++ lib.optional config.virtualisation.podman.enable "unix:///run/podman/podman.sock"
+        );
+        static_monitors = lib.mkDefault (if cfg.staticMonitors == { } then null else monitorDir.outPath);
+        files.enabled = lib.mkDefault (toString cfg.settings.static_monitors != "");
+      };
+    };
+
+    systemd.services.autokuma = {
+      description = "Autokuma";
+      after = [
+        "network.target"
+      ]
+      ++ lib.optionals config.services.uptime-kuma.enable [ "uptime-kuma.service" ];
+      wantedBy = [ "multi-user.target" ];
+      environment.XDG_CONFIG_HOME =
+        pkgs.runCommand "autokuma-config"
+          {
+            nativeBuildInputs = [ pkgs.jq ];
+            value = builtins.toJSON cfg.settings;
+            preferLocalBuild = true;
+            __structuredAttrs = true;
+          }
+          ''
+            valuePath="$TMPDIR/value"
+            printf "%s" "$value" > "$valuePath"
+            mkdir -p $out/autokuma
+            jq ". | walk(select(. != null))" "$valuePath" > $out/autokuma/config.json
+          '';
+
+      serviceConfig = {
+        Type = "simple";
+        EnvironmentFile = cfg.environmentFile;
+
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+
+        SupplementaryGroups =
+          lib.optionals
+            (cfg.settings.docker.enabled && cfg.dockerAddToGroups && config.virtualisation.docker.enable)
+            [
+              "docker"
+            ]
+          ++ lib.optionals (
+            cfg.settings.docker.enabled && cfg.dockerAddToGroups && config.virtualisation.podman.enable
+          ) [ "podman" ];
+        DynamicUser = true;
+        LogsDirectory = "autokuma";
+        StateDirectory = "autokuma";
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false;
+        MountAPIVFS = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = 0027;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    kruemmelspalter
+    bartoostveen
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b76170e0e6e9..bb54bd08278e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -306,6 +306,7 @@ in
   authelia = runTest ./authelia.nix;
   auto-cpufreq = runTest ./auto-cpufreq.nix;
   autobrr = runTest ./autobrr.nix;
+  autokuma = runTest ./autokuma.nix;
   autopush-rs = runTest ./autopush-rs.nix;
   autosuspend = runTest ./autosuspend.nix;
   avahi = runTest {
diff --git a/nixos/tests/autokuma.nix b/nixos/tests/autokuma.nix
new file mode 100644
index 000000000000..c71173b5cee7
--- /dev/null
+++ b/nixos/tests/autokuma.nix
@@ -0,0 +1,98 @@
+{ lib, ... }:
+let
+  kumaHost = "127.0.0.1";
+  kumaPort = "3001";
+  kumaUrl = "http://${kumaHost}:${kumaPort}/";
+  kumaUser = "admin";
+  kumaPassword = "pa55word";
+in
+{
+  name = "autokuma";
+  meta.maintainers = with lib.maintainers; [ kruemmelspalter ];
+
+  containers.machine =
+    { pkgs, lib, ... }:
+    {
+      # only for testing
+      environment.systemPackages = [
+        pkgs.sqlite
+        pkgs.autokuma
+      ];
+
+      services = {
+        uptime-kuma = {
+          enable = true;
+          settings = {
+            HOST = kumaHost;
+            PORT = kumaPort;
+          };
+        };
+
+        autokuma = {
+          enable = true;
+          settings = {
+            kuma = {
+              url = kumaUrl;
+              username = kumaUser;
+            };
+            docker.enabled = true;
+          };
+          environmentFile = pkgs.writeText "autokuma.env" "AUTOKUMA__KUMA__PASSWORD=${kumaPassword}";
+          staticMonitors.config = [
+            {
+              name = "uptime-kuma itself";
+              url = kumaUrl;
+              type = "http";
+            }
+          ];
+        };
+      };
+
+      # do not autostart autokuma, start only when done with setup in test
+      systemd.services.autokuma.wantedBy = lib.mkForce [ ];
+
+      virtualisation.docker.enable = true;
+    };
+
+  extraPythonPackages = p: [ p.bcrypt ];
+
+  testScript = ''
+    import json
+    import bcrypt
+
+    # wait for uptime kuma to open the http port; by then, the db is initialized
+    machine.start()
+    machine.wait_for_unit("uptime-kuma.service")
+    machine.wait_for_open_port(${kumaPort})
+
+    # provision user
+    pwhash = bcrypt.hashpw("${kumaPassword}".encode("utf-8"), bcrypt.gensalt()).decode().replace("$", "\\$")
+    machine.succeed(f"echo \"insert into user (username, password) values ('${kumaUser}', '{pwhash}');\" | sqlite3 /var/lib/uptime-kuma/kuma.db");
+
+    machine.wait_for_unit("docker.service")
+    machine.wait_for_unit("docker.socket")
+    machine.succeed("tar cv --files-from /dev/null | docker import - scratchimg")
+    machine.succeed(
+        "docker run -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin --label 'kuma.docker-whoami.http.name=dockertest' --label 'kuma.docker-whoami.http.url=http://example.com/' scratchimg /bin/sleep 20"
+    )
+    machine.wait_until_succeeds("docker ps | grep sleeping")
+
+    machine.systemctl("start autokuma")
+    machine.wait_for_unit("autokuma.service")
+
+    # give autokuma time to register everything
+    machine.succeed("sleep 10")
+
+    # get all monitors from uptime kuma (using the kuma cli provided by autokuma)
+    monitors = machine.succeed("kuma monitor list --url '${kumaUrl}' --username '${kumaUser}' --password '${kumaPassword}'")
+    monitors = json.loads(monitors).values()
+
+    def check_static_monitor(e):
+      return e["type"] == "http" and e["name"] == "uptime-kuma itself" and e["url"] == "${kumaUrl}"
+    assert bool(list(filter(check_static_monitor, monitors))), "static monitor isn't added in uptime-kuma"
+
+    def check_docker_monitor(e):
+      return e["type"] == "http" and e["name"] == "dockertest" and e["url"] == "http://example.com/"
+    assert bool(list(filter(check_docker_monitor, monitors))), "docker monitor isn't added in uptime-kuma"
+  '';
+}
