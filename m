From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkmate-capture: init at 1.3.2
Date: Mon, 23 Feb 2026 15:07:50 +0000
Message-ID: <493358.patch.9211039f1c89@nixpkgs.nixlore.dev>
In-Reply-To: <493358@nixpkgs.nixlore.dev>
References: <493358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493358/commits/9211039f1c89a58bf9e4b01917f24b2d1a17769f
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/monitoring/checkmate-capture.nix | 108 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/checkmate-capture.nix             |  29 +++++
 pkgs/by-name/ch/checkmate-capture/package.nix |  33 ++++++
 5 files changed, 172 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/checkmate-capture.nix
 create mode 100644 nixos/tests/checkmate-capture.nix
 create mode 100644 pkgs/by-name/ch/checkmate-capture/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c3863eb2d6cf..41827374abff 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -999,6 +999,7 @@
   ./services/monitoring/bosun.nix
   ./services/monitoring/cadvisor.nix
   ./services/monitoring/certspotter.nix
+  ./services/monitoring/checkmate-capture.nix
   ./services/monitoring/cockpit.nix
   ./services/monitoring/collectd.nix
   ./services/monitoring/das_watchdog.nix
diff --git a/nixos/modules/services/monitoring/checkmate-capture.nix b/nixos/modules/services/monitoring/checkmate-capture.nix
new file mode 100644
index 000000000000..62fc0385b3ce
--- /dev/null
+++ b/nixos/modules/services/monitoring/checkmate-capture.nix
@@ -0,0 +1,108 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.checkmate-capture;
+
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkIf
+    mkOption
+    types
+    isPath
+    ;
+  inherit (builtins) toString;
+
+  assertStringPath =
+    optionName: value:
+    if isPath value then
+      throw ''
+        services.checkmate-capture.${optionName}:
+          ${toString value}
+          is a Nix path, but should be a string, since Nix
+          paths are copied into the world-readable Nix store.
+      ''
+    else
+      value;
+in
+{
+  options = {
+
+    services.checkmate-capture = {
+      enable = mkEnableOption "Checkmate capture agent";
+
+      package = mkPackageOption pkgs "checkmate-capture" { };
+
+      ginMode = mkOption {
+        type = types.enum [
+          "release"
+          "debug"
+        ];
+        default = "release";
+        description = ''
+          The mode of the Gin framework.
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 59232;
+        description = ''
+          The port that the Checkmate capture listens on.
+        '';
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Open ports in the firewall for Checkmate capture.
+        '';
+      };
+
+      apiSecretFile = mkOption {
+        type = types.path;
+        apply = assertStringPath "apiSecretFile";
+        description = ''
+          The full path to a file containing the secret key for the API.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    systemd.services.checkmate-capture = {
+      description = "Checkmate capture.";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      startLimitIntervalSec = 60;
+      startLimitBurst = 3;
+      environment = {
+        GIN_MODE = cfg.ginMode;
+        PORT = toString cfg.port;
+      };
+      serviceConfig = {
+        LoadCredential = [ "API_SECRET:${cfg.apiSecretFile}" ];
+        LimitCORE = 0;
+        KillSignal = "SIGINT";
+        TimeoutStopSec = "30s";
+        Restart = "on-failure";
+        DynamicUser = true;
+      };
+      script = ''
+        set -eou pipefail
+        shopt -s inherit_errexit
+
+        API_SECRET="$(<"$CREDENTIALS_DIRECTORY/API_SECRET")" ${cfg.package}/bin/capture
+      '';
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 11317df27c0a..b418b278d53a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -354,6 +354,7 @@ in
   cfssl = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./cfssl.nix;
   cgit = runTest ./cgit.nix;
   charliecloud = runTest ./charliecloud.nix;
+  checkmate-capture = runTest ./checkmate-capture.nix;
   chhoto-url = runTest ./chhoto-url.nix;
   chromadb = runTest ./chromadb.nix;
   chromium = (handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chromium.nix { }).stable or { };
diff --git a/nixos/tests/checkmate-capture.nix b/nixos/tests/checkmate-capture.nix
new file mode 100644
index 000000000000..d1048371a4c7
--- /dev/null
+++ b/nixos/tests/checkmate-capture.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+{
+  name = "checkmate-capture";
+  meta.maintainers = with lib.maintainers; [ robertjakub ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.checkmate-capture = {
+        enable = true;
+        apiSecretFile = "/run/checkmate-capture-api";
+      };
+    };
+
+  testScript = ''
+    machine.start()
+
+    machine.execute("echo \"APIPass\" > /run/checkmate-capture-api && chmod 400 /run/checkmate-capture-api")
+    machine.wait_for_unit("checkmate-capture.service")
+    machine.wait_for_open_port(59232)
+
+    machine.wait_until_succeeds("journalctl -o cat -u checkmate-capture.service | grep 'server started'")
+    machine.succeed("curl -sSfN http://127.0.0.1:59232/health | grep \"OK\"")
+    machine.succeed("curl -sSfN -H \"Authorization: Bearer APIPass\" http://127.0.0.1:59232/api/v1/metrics/host")
+
+    machine.shutdown()
+  '';
+
+}
diff --git a/pkgs/by-name/ch/checkmate-capture/package.nix b/pkgs/by-name/ch/checkmate-capture/package.nix
new file mode 100644
index 000000000000..e88173506caa
--- /dev/null
+++ b/pkgs/by-name/ch/checkmate-capture/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "checkmate-capture";
+  version = "1.3.2";
+
+  src = fetchFromGitHub {
+    owner = "bluewave-labs";
+    repo = "capture";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2G/DHiNENjJPpiA7qVUcyjcGFHDbBR6ARc9FABHOVd4=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-XE011U2sI1kj7VnMjhZoxWakXMQGhIuFSCYUIjhefOQ=";
+
+  ldflags = [ "-X main.Version=${finalAttrs.version}" ];
+
+  doCheck = false;
+
+  meta = {
+    description = "A monitoring agent that collects and exposes hardware information through a RESTful API";
+    homepage = "https://github.com/bluewave-labs/capture";
+    changelog = "https://github.com/bluewave-labs/capture/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "capture";
+    maintainers = with lib.maintainers; [ robertjakub ];
+  };
+})
