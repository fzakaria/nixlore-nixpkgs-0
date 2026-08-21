From: "Guillaume Desforges" <guillaume.desforges@mistral.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/portless: add module
Date: Fri, 21 Aug 2026 10:36:35 +0000
Message-ID: <555014.patch.d9e57627ed7b@nixpkgs.nixlore.dev>
In-Reply-To: <555014@nixpkgs.nixlore.dev>
References: <555014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555014/commits/d9e57627ed7b5f9257fd351624065dd1b7ec45b2
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/development/portless.nix | 103 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/portless.nix                      |  26 +++++
 4 files changed, 131 insertions(+)
 create mode 100644 nixos/modules/services/development/portless.nix
 create mode 100644 nixos/tests/portless.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..329798dcef46 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -637,6 +637,7 @@
   ./services/development/livebook.nix
   ./services/development/lorri.nix
   ./services/development/nixseparatedebuginfod2.nix
+  ./services/development/portless.nix
   ./services/development/rstudio-server/default.nix
   ./services/development/turborepo-remote-cache.nix
   ./services/development/vsmartcard-vpcd.nix
diff --git a/nixos/modules/services/development/portless.nix b/nixos/modules/services/development/portless.nix
new file mode 100644
index 000000000000..5679b5db2fe0
--- /dev/null
+++ b/nixos/modules/services/development/portless.nix
@@ -0,0 +1,103 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.portless;
+  # systemd StateDirectory = "portless" always resolves to /var/lib/portless
+  stateDir = "/var/lib/portless";
+in
+{
+  options.services.portless = {
+    enable = lib.mkEnableOption "portless, a local HTTPS reverse proxy for development";
+
+    package = lib.mkPackageOption pkgs "portless" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 443;
+      description = ''
+        Port for the HTTPS proxy to listen on.
+
+        Ports below 1024 require `CAP_NET_BIND_SERVICE`, which this module
+        grants automatically.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "portless";
+      description = "User account under which the portless daemon runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "portless";
+      description = ''
+        Group under which the portless daemon runs.
+
+        Add your user to this group to allow registering app routes with the
+        running proxy:
+
+        ```nix
+        users.users.yourname.extraGroups = [ "portless" ];
+        ```
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users = lib.mkIf (cfg.user == "portless") {
+      portless = {
+        isSystemUser = true;
+        group = cfg.group;
+        description = "Portless daemon user";
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "portless") {
+      portless = { };
+    };
+
+    # Expose the state directory so that `portless run` in user shells finds
+    # the running daemon without extra configuration.
+    environment.variables.PORTLESS_STATE_DIR = stateDir;
+
+    systemd.services.portless = {
+      description = "Portless local HTTPS reverse proxy";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+
+        # Creates /var/lib/portless owned by cfg.user:cfg.group.
+        # Mode 0770 allows group members (developers) to register routes.
+        StateDirectory = "portless";
+        StateDirectoryMode = "0770";
+
+        ExecStart = "${lib.getExe cfg.package} proxy start --foreground --port ${toString cfg.port}";
+
+        Environment = [
+          "PORTLESS_STATE_DIR=${stateDir}"
+          # portless falls back to $HOME/.portless; point HOME at the state
+          # directory so it never writes outside of it.
+          "HOME=${stateDir}"
+        ];
+
+        # Grant the capability to bind to privileged ports when needed.
+        AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
+
+        Restart = "on-failure";
+        RestartSec = "5s";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ GuillaumeDesforges ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..40d49807d0a7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1517,6 +1517,7 @@ in
   ] ./podman/tls-ghostunnel.nix { };
   polaris = runTest ./polaris.nix;
   pomerium = handleTestOn [ "x86_64-linux" ] ./pomerium.nix { };
+  portless = runTest ./portless.nix;
   portmaster = runTest ./portmaster.nix;
   portunus = runTest ./portunus.nix;
   porxie = runTest ./porxie.nix;
diff --git a/nixos/tests/portless.nix b/nixos/tests/portless.nix
new file mode 100644
index 000000000000..a918c2ba356e
--- /dev/null
+++ b/nixos/tests/portless.nix
@@ -0,0 +1,26 @@
+{ lib, ... }:
+
+{
+  name = "portless";
+
+  meta.maintainers = with lib.maintainers; [ GuillaumeDesforges ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.portless = {
+        enable = true;
+        # Use a non-privileged port to avoid needing CAP_NET_BIND_SERVICE in
+        # the test VM, keeping the test focused on daemon behaviour.
+        port = 9443;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("portless.service")
+    machine.wait_for_open_port(9443)
+    machine.wait_until_succeeds("test -f /var/lib/portless/ca.pem", timeout=30)
+    machine.succeed("test -f /var/lib/portless/ca-key.pem")
+    machine.succeed("openssl x509 -in /var/lib/portless/ca.pem -noout -subject | grep -i 'portless'")
+  '';
+}
