From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/playit: init module
Date: Sat, 14 Nov 2026 06:11:42 +0000
Message-ID: <587981.patch.bad98e32be81@nixpkgs.nixlore.dev>
In-Reply-To: <587981@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981/commits/bad98e32be81a127ccc98675adaa3fa9957259fd
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/playit.nix  | 121 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/playit.nix                        |  55 ++++++++
 pkgs/by-name/pl/playit/package.nix            |   5 +
 6 files changed, 185 insertions(+)
 create mode 100644 nixos/modules/services/networking/playit.nix
 create mode 100644 nixos/tests/playit.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index dae016bf8d0e..1f91476a0567 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [playit.gg](https://playit.gg), a tunnel service that exposes local game servers on the internet without port forwarding. Available as [services.playit](#opt-services.playit.enable).
+
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f75edbcbf59b..102619fecd97 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1426,6 +1426,7 @@
   ./services/networking/picosnitch.nix
   ./services/networking/pihole-ftl.nix
   ./services/networking/pixiecore.nix
+  ./services/networking/playit.nix
   ./services/networking/pleroma.nix
   ./services/networking/portmaster.nix
   ./services/networking/porxie.nix
diff --git a/nixos/modules/services/networking/playit.nix b/nixos/modules/services/networking/playit.nix
new file mode 100644
index 000000000000..f0c7851bf764
--- /dev/null
+++ b/nixos/modules/services/networking/playit.nix
@@ -0,0 +1,121 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.playit;
+in
+{
+  options.services.playit = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to enable the playit agent, which tunnels local game servers to the internet.
+
+        Tunnels and their public addresses are configured on the
+        [playit.gg website](https://playit.gg/account/tunnels), not in this module.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "playit" { };
+
+    secretPath = lib.mkOption {
+      type = lib.types.path;
+      example = lib.literalExpression "/etc/playit/secret.toml";
+      description = ''
+        Path to a TOML file containing the playit agent secret.
+        Loaded via systemd's `LoadCredential` directive,
+        so the file permissions can be tightened to `0400` and owned by any user.
+
+        ::: {.note}
+        The secret is created with the agent's claim flow. `playit-cli` is installed
+        by this module, but the module needs the secret before it can be enabled,
+        so run the claim flow like this instead:
+
+        ```bash
+        nix shell nixpkgs#playit -c playit-cli claim generate
+        nix shell nixpkgs#playit -c playit-cli claim exchange <claim-code>
+        ```
+
+        Open the printed link, approve the agent in the browser, and copy the
+        secret it prints once the agent is approved.
+        Put it in a TOML file like this:
+
+        ```toml
+        secret_key = "<secret>"
+        ```
+        :::
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.playit = {
+      description = "Playit.gg agent";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      serviceConfig = {
+        ExecStart = lib.concatStringsSep " " [
+          (lib.getExe' cfg.package "playitd")
+          "--secret-path"
+          "\${CREDENTIALS_DIRECTORY}/secret"
+          "--cert-dir"
+          "\${STATE_DIRECTORY}/certs"
+        ];
+        Restart = "on-failure";
+        RuntimeDirectory = "playit";
+        RuntimeDirectoryMode = "0755";
+        StateDirectory = "playit";
+        StateDirectoryMode = "0700";
+
+        LoadCredential = [
+          "secret:${cfg.secretPath}"
+        ];
+
+        # Hardening
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        DeviceAllow = [ "" ];
+        LockPersonality = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        PrivateIPC = true;
+        DynamicUser = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        RestrictSUIDSGID = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        ProtectClock = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        NoNewPrivileges = true;
+        CapabilityBoundingSet = [ "" ];
+      };
+    };
+  };
+
+  meta.maintainers = pkgs.playit.meta.maintainers;
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 07b421b81806..e447f7668e7e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1509,6 +1509,7 @@ in
   plantuml-server = runTest ./plantuml-server.nix;
   plasma6 = runTest ./plasma6.nix;
   plausible = import ./plausible.nix { inherit runTest; };
+  playit = runTest ./playit.nix;
   playwright-python = runTest ./playwright-python.nix;
   please = runTest ./please.nix;
   pleroma = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./pleroma.nix { };
diff --git a/nixos/tests/playit.nix b/nixos/tests/playit.nix
new file mode 100644
index 000000000000..e42626d3234d
--- /dev/null
+++ b/nixos/tests/playit.nix
@@ -0,0 +1,55 @@
+{
+  pkgs,
+  ...
+}:
+let
+  mockPlayit = pkgs.writeShellApplication {
+    name = "playitd";
+    text = ''
+      secret_path="$CREDENTIALS_DIRECTORY/secret"
+      if ! cat "$secret_path" >/dev/null; then
+        echo "playitd: cannot read credential at $secret_path" >&2
+        exit 1
+      fi
+
+      while [ $# -gt 0 ]; do
+        if [ "$1" = "--cert-dir" ]; then
+          cert_dir="$2"
+        fi
+        shift
+      done
+      mkdir -p "$cert_dir"
+      touch "$cert_dir/ca.pem"
+
+      sleep infinity
+    '';
+  };
+in
+{
+  name = "playit";
+
+  meta.maintainers = pkgs.playit.meta.maintainers;
+
+  nodes.machine = {
+    services.playit = {
+      enable = true;
+      secretPath = "/etc/playit/secret.toml";
+      package = mockPlayit;
+    };
+
+    environment.etc."playit/secret.toml" = {
+      mode = "0400";
+      text = ''secret_key = "test-secret"'';
+    };
+  };
+
+  testScript = ''
+    start_all()
+
+    with subtest("service starts and reads its credential"):
+        machine.wait_for_unit("playit.service")
+
+    with subtest("daemon can write certificates"):
+        machine.wait_for_file("/var/lib/playit/certs/ca.pem")
+  '';
+}
diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
index 4ee13fef2608..9485f656a457 100644
--- a/pkgs/by-name/pl/playit/package.nix
+++ b/pkgs/by-name/pl/playit/package.nix
@@ -9,6 +9,7 @@
   libxkbcommon,
   vulkan-loader,
   wayland,
+  nixosTests,
   nix-update-script,
 }:
 
@@ -84,6 +85,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
+
+    tests = {
+      inherit (nixosTests) playit;
+    };
   };
 
   meta = {
