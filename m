From: "Oskar Manhart" <52569953+oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/pelican-wings: init
Date: Tue, 26 May 2026 11:46:25 +0000
Message-ID: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
In-Reply-To: <524420@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420/commits/7b660327a8df7e006c27a2bc247318dde7b57ef0
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: NullCube <nullcub3@gmail.com>
Co-authored-by: Svenum <s.ziegler@holypenguin.net>
Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
---
 nixos/doc/manual/redirects.json               |   9 ++
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/pelican-wings.md  | 111 ++++++++++++++++
 nixos/modules/services/misc/pelican-wings.nix | 121 ++++++++++++++++++
 4 files changed, 242 insertions(+)
 create mode 100644 nixos/modules/services/misc/pelican-wings.md
 create mode 100644 nixos/modules/services/misc/pelican-wings.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index e18af1ce9c2f..efa004681596 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -990,6 +990,15 @@
   "module-services-plausible-basic-usage": [
     "index.html#module-services-plausible-basic-usage"
   ],
+  "module-pelican-wings": [
+    "index.html#module-pelican-wings"
+  ],
+  "module-pelican-wings-setup": [
+    "index.html#module-pelican-wings-setup"
+  ],
+  "module-pelican-wings-traefik": [
+    "index.html#module-pelican-wings-traefik"
+  ],
   "module-services-pict-rs": [
     "index.html#module-services-pict-rs"
   ],
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4b666b37bbe0..b8440531ce82 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -980,6 +980,7 @@
   ./services/misc/packagekit.nix
   ./services/misc/paisa.nix
   ./services/misc/paperless.nix
+  ./services/misc/pelican-wings.nix
   ./services/misc/persistent-evdev.nix
   ./services/misc/pinchflat.nix
   ./services/misc/pinnwand.nix
diff --git a/nixos/modules/services/misc/pelican-wings.md b/nixos/modules/services/misc/pelican-wings.md
new file mode 100644
index 000000000000..85068ef5147d
--- /dev/null
+++ b/nixos/modules/services/misc/pelican-wings.md
@@ -0,0 +1,111 @@
+# Pelican Wings {#module-pelican-wings}
+
+Wings is the server backend for the Pelican Panel, responsible for running the actual game servers as Docker containers.
+The panel is required to use it (and vice versa). To set up the panel, see the docs for [](#module-pelican-panel).
+
+If you use SSL for the panel, it is also required to set up SSL encryption for the Wings endpoint.
+This is possible directly using Wings itself, but a reverse proxy is recommended.
+
+Read the [upstream docs](https://pelican.dev/docs/wings/install) before continuing.
+
+## Setting up a node {#module-pelican-wings-setup}
+
+To set up a new node, go to <https://panel.your.domain/admin/nodes/create>. This will give you
+a YAML configuration file, which you only need the `uuid`, `token` and `token_id` attributes of.
+
+```nix
+# configuration.nix
+{ pkgs, ... }:
+{
+  services.pelican-wings = {
+    enable = true;
+    openFirewall = true;
+
+    configuration.remote = "http://panel.example.com";
+    # Secrets saved like this will be world-readable in the store:
+    secretConfigurationFile = pkgs.writeText "wings-secret.yml" ''
+      uuid: my-node-uuid
+      token_id: supersecret
+      token: long-and-super-secret
+    '';
+  };
+}
+```
+
+The `secretConfigurationFile` option has to be set to the absolute path of a file that exists. Please use a [proper secret management scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes) to provide it.
+
+## Using traefik as a reverse proxy {#module-pelican-wings-traefik}
+
+To run Wings in production, you should configure a reverse proxy. For example, this could look like this if you're using Traefik:
+
+```nix
+# configuration.nix
+{ pkgs, config, ... }:
+{
+  services = {
+    pelican-wings = {
+      enable = true;
+      domain = "server1.example.com";
+
+      configuration.remote = "https://panel.example.com";
+      secretConfigurationFile = pkgs.writeText "wings-secret.yml" ''
+        uuid: my-node-uuid
+        token_id: supersecret
+        token: long-and-super-secret
+      '';
+    };
+
+    traefik = {
+      enable = true;
+
+      staticConfigOptions = {
+        entryPoints = {
+          web = {
+            address = ":80";
+            http.redirections.entryPoint = {
+              to = "websecure";
+              scheme = "https";
+            };
+          };
+
+          websecure = {
+            address = ":443";
+          };
+        };
+
+        certificatesResolvers.letsencrypt.acme = {
+          email = "alice@example.com";
+          storage = "/var/lib/traefik/acme.json";
+          tlsChallenge = { };
+        };
+      };
+
+      dynamicConfigOptions = {
+        http = {
+          routers.wings = {
+            entryPoints = [ "websecure" ];
+            rule = "Host(`${config.services.pelican-wings.domain}`)";
+            service = "wings";
+            tls.certResolver = "letsencrypt";
+          };
+
+          services.wings.loadBalancer = {
+            passHostHeader = true;
+            servers = [ { url = "http://127.0.0.1:${toString config.services.pelican-wings.apiPort}"; } ];
+          };
+        };
+      };
+    };
+  };
+
+  networking.firewall = {
+    allowedTCPPorts = [
+      80
+      443
+      2022 # for Wings SFTP
+    ];
+    allowedUDPPorts = [ 443 ];
+  };
+}
+```
+
diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
new file mode 100644
index 000000000000..cd66f10868aa
--- /dev/null
+++ b/nixos/modules/services/misc/pelican-wings.nix
@@ -0,0 +1,121 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.pelican-wings;
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    mkIf
+    mkDefault
+    recursiveUpdate
+    maintainers
+    getExe
+    ;
+in
+{
+  options.services.pelican-wings = {
+    enable = mkEnableOption "Pelican Wings daemon";
+
+    package = mkPackageOption pkgs "pelican-wings" { };
+
+    openFirewall = mkEnableOption "firewall rules for Wings. Will open both the SFTP port 2022 and the apiPort. Disable if you're using a reverse proxy and open 2022 manually";
+
+    apiPort = mkOption {
+      type = types.port;
+      default = 8080;
+      description = "Port Wings listens on.";
+    };
+
+    domain = mkOption {
+      type = types.str;
+      description = "the domain to run Wings on. Must be reachable from the panel and from all clients accessing the panel";
+    };
+
+    configuration = mkOption {
+      type = types.attrs;
+      default = { };
+      description = "Base Wings configuration written to the Nix store at eval time. Merged with secretConfigurationFile at runtime, with secrets taking precedence.";
+    };
+
+    secretConfigurationFile = mkOption {
+      type = types.path;
+      description = "Path to a YAML file containing secret configuration values. Merged on top of configuration at runtime.";
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    virtualisation.docker.enable = mkDefault true;
+
+    systemd = {
+      services.pelican-wings =
+        let
+          autoConfig = {
+            system.sftp.bind_port = 2022;
+            api.port = cfg.apiPort;
+          };
+          storeConfig = (pkgs.formats.yaml { }).generate "wings-config.yml" (
+            recursiveUpdate autoConfig cfg.configuration
+          );
+        in
+        {
+          description = "Pelican Wings Daemon";
+          after = [ "docker.socket" ];
+          requires = [ "docker.socket" ];
+          wantedBy = [ "multi-user.target" ];
+
+          path = with pkgs; [
+            shadow
+            yq-go
+          ];
+
+          serviceConfig = {
+            User = "root";
+            LimitNOFILE = 4096;
+            ExecStartPre = pkgs.writeShellScript "wings-pre" ''
+              ${lib.getExe pkgs.yq-go} eval-all 'select(fileIndex == 0) * select(fileIndex == 1)' \
+              ${storeConfig} ${cfg.secretConfigurationFile} > /etc/pelican/config.yml
+            '';
+            ExecStart = "${getExe cfg.package} --config /etc/pelican/config.yml";
+            Restart = "on-failure";
+            RestartSec = "5s";
+          };
+
+          unitConfig = {
+            StartLimitIntervalSec = 180;
+            StartLimitBurst = 30;
+          };
+        };
+
+      tmpfiles.settings."10-pelican-wings" = {
+        "/etc/pelican".d.mode = "0700";
+        "/var/lib/pelican".d = { };
+        "/var/log/pelican/install".d = { };
+        "/tmp/pelican".d = { };
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [
+        2022
+        cfg.apiPort
+      ];
+    };
+  };
+
+  meta = {
+    maintainers = with maintainers; [
+      oskardotglobal
+      nullcube
+      Svenum
+      keenanweaver
+    ];
+    doc = ./pelican-wings.md;
+  };
+}
