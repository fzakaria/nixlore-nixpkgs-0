From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kmein@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/go-webring: init module
Date: Thu, 02 Oct 2025 16:11:44 +0000
Message-ID: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
In-Reply-To: <448026@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026/commits/4ac79e0ba33343eac742dfc28d093464463f17e0
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/go-webring.nix  | 155 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/go-webring.nix                    |  46 ++++++
 5 files changed, 205 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/go-webring.nix
 create mode 100644 nixos/tests/go-webring.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index f768465abcba..8f60fd2858c8 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -10,6 +10,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [go-webring](https://git.sr.ht/~amolith/go-webring), a simple [webring](https://en.wikipedia.org/wiki/Webring) implementation. Available as [services.go-webring](#opt-services.go-webring.enable).
+
 - [Meshtastic](https://meshtastic.org), an open-source, off-grid, decentralised mesh network
   designed to run on affordable, low-power devices. Available as [services.meshtasticd]
   (#opt-services.meshtasticd.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 299423293893..a3c1ab2be8e1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1618,6 +1618,7 @@
   ./services/web-apps/glance.nix
   ./services/web-apps/glitchtip.nix
   ./services/web-apps/go-httpbin.nix
+  ./services/web-apps/go-webring.nix
   ./services/web-apps/goatcounter.nix
   ./services/web-apps/gotify-server.nix
   ./services/web-apps/gotosocial.nix
diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
new file mode 100644
index 000000000000..2f156b7faeba
--- /dev/null
+++ b/nixos/modules/services/web-apps/go-webring.nix
@@ -0,0 +1,155 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    literalExpression
+    mkIf
+    ;
+  cfg = config.services.go-webring;
+in
+
+{
+  options = {
+    services.go-webring = {
+      enable = mkEnableOption "go-webring";
+
+      package = mkPackageOption pkgs "go-webring" { };
+
+      contactInstructions = mkOption {
+        type = types.nullOr types.lines;
+        default = null;
+        description = "Contact instructions for errors";
+        example = "contact the admin and let them know what's up";
+      };
+
+      host = mkOption {
+        type = types.str;
+        description = "Host this webring runs on, primarily used for validation";
+        example = "my-webri.ng";
+      };
+
+      homePageTemplate = mkOption {
+        type = types.path;
+        description = ''
+          This should be any HTML file with the string "{{ . }}" placed
+          wherever you want the table of members inserted. This table is
+          plain HTML so you can style it with CSS.
+
+          Note: This option expects a file path, not inline HTML content. If you want to provide inline HTML as a template, you can use `pkgs.writeText` to create a file.
+        '';
+      };
+
+      listenAddress = mkOption {
+        type = types.str;
+        default = "127.0.0.1:2857";
+        description = "Host and port go-webring will listen on";
+      };
+
+      members = mkOption {
+        type = types.listOf (
+          types.submodule {
+            options = {
+              username = mkOption {
+                type = types.str;
+                description = "Member's name";
+              };
+              site = mkOption {
+                type = types.str;
+                description = "Member's site URL";
+              };
+            };
+          }
+        );
+        description = "List of members in the webring";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          let
+            usernames = lib.map (member: member.username) cfg.members;
+            uniqueUsernames = lib.unique usernames;
+          in
+          lib.length usernames == lib.length uniqueUsernames;
+        message = "All go-webring member usernames must be unique.";
+      }
+    ];
+
+    systemd.services.go-webring = {
+      description = "Simple Webring HTTP Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      requires = [ "network.target" ];
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = ''
+          ${lib.getExe cfg.package} \
+            ${
+              lib.optionalString (cfg.contactInstructions != null) (
+                "--contact " + lib.escapeShellArg cfg.contactInstructions
+              )
+            } \
+            --host ${cfg.host} \
+            --index ${cfg.homePageTemplate} \
+            --listen ${cfg.listenAddress} \
+            --members ${
+              pkgs.writeText "list.txt" (
+                lib.concatMapStrings (member: member.username + " " + member.site + "\n") cfg.members
+              )
+            }
+        '';
+        User = "go-webring";
+        DynamicUser = true;
+        RuntimeDirectory = "go-webring";
+        WorkingDirectory = "/var/lib/go-webring";
+        StateDirectory = "go-webring";
+        RuntimeDirectoryMode = "0750";
+        Restart = "always";
+        RestartSec = 5;
+
+        # Hardening
+        CapabilityBoundingSet = [ "" ];
+        DeviceAllow = [ "" ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = "strict";
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+    environment.systemPackages = [ cfg.package ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ba11b61b325c..c703d46751ef 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -659,6 +659,7 @@ in
   go-csp-collector = runTest ./go-csp-collector.nix;
   go-httpbin = runTest ./go-httpbin.nix;
   go-neb = runTest ./go-neb.nix;
+  go-webring = runTest ./go-webring.nix;
   goatcounter = runTest ./goatcounter.nix;
   gobgpd = runTest ./gobgpd.nix;
   gocd-agent = runTest ./gocd-agent.nix;
diff --git a/nixos/tests/go-webring.nix b/nixos/tests/go-webring.nix
new file mode 100644
index 000000000000..5802cfc041d0
--- /dev/null
+++ b/nixos/tests/go-webring.nix
@@ -0,0 +1,46 @@
+{ pkgs, ... }:
+
+let
+  port = 3142;
+in
+{
+  name = "go-webring";
+  meta.maintainers = pkgs.go-webring.meta.maintainers;
+
+  nodes = {
+    machine =
+      { ... }:
+      {
+        services.go-webring = {
+          enable = true;
+          listenAddress = "127.0.0.1:${toString port}";
+          homePageTemplate = pkgs.writeText "index.html" ''
+            <html>
+            <head><title>My Webring</title></head>
+            <body>
+            <h1>My Webring</h1>
+            {{ . }}
+            </body>
+            </html>
+          '';
+          host = "localhost";
+          members = [
+            {
+              username = "sam";
+              site = "sometilde.com/~sam";
+            }
+            {
+              username = "bob";
+              site = "bobssite.com";
+            }
+          ];
+        };
+      };
+  };
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("go-webring.service")
+    machine.wait_for_open_port(${toString port})
+    machine.succeed("curl --fail 'http://localhost:${toString port}/' | grep 'My Webring'")
+  '';
+}
