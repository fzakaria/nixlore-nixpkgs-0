From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/openbao-agent: init
Date: Fri, 28 Aug 2026 10:34:24 +0000
Message-ID: <557353.patch.376babb2a30f@nixpkgs.nixlore.dev>
In-Reply-To: <557353@nixpkgs.nixlore.dev>
References: <557353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557353/commits/376babb2a30fcc96922ac6298681605274dec512
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs has `services.openbao` for the server and nothing for its agent.
`services.vault-agent` cannot stand in: its package defaults to the
unfree `pkgs.vault`, and its units, runtime directory and pid file all
name "vault" for a `bao` process.

The module was already generic over `pkgName` and `flavour` for the
consul-template and vault-agent instantiations, so a third one costs
almost nothing. The one thing that was not generic is the `agent`
subcommand, hoisted here out of a `flavour == "vault-agent"` test into a
`subcommand` argument -- which also drops the stray double space
consul-template's ExecStart carried.

Assisted-by: Claude:claude-opus-5
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../modules/services/security/vault-agent.nix | 35 ++++++++--
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/openbao-agent.nix                 | 67 +++++++++++++++++++
 pkgs/by-name/op/openbao/package.nix           |  2 +-
 5 files changed, 100 insertions(+), 7 deletions(-)
 create mode 100644 nixos/tests/openbao-agent.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 496e5eb33a5c..f48e4fc04f7b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -24,6 +24,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index 81f66691eae7..853c485ebaf5 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -68,6 +68,8 @@ let
                       upstreamDocs =
                         if flavour == "vault-agent" then
                           "https://developer.hashicorp.com/vault/docs/agent#configuration-file-options"
+                        else if flavour == "openbao-agent" then
+                          "https://openbao.org/docs/agent-and-proxy/agent/"
                         else
                           "https://github.com/hashicorp/consul-template/blob/main/docs/configuration.md#configuration-file";
                     in
@@ -92,6 +94,7 @@ let
       instance,
       name,
       flavour,
+      subcommand ? null,
     }:
     let
       configFile = format.generate "${name}.json" instance.settings;
@@ -107,8 +110,8 @@ let
         User = instance.user;
         Group = instance.group;
         RuntimeDirectory = flavour;
-        ExecStart = "${lib.getExe instance.package} ${
-          lib.optionalString (flavour == "vault-agent") "agent"
+        ExecStart = "${lib.getExe instance.package}${
+          lib.optionalString (subcommand != null) " ${subcommand}"
         } -config ${configFile}";
         ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";
         KillSignal = "SIGINT";
@@ -124,12 +127,19 @@ in
       pkgName = "vault";
       flavour = "vault-agent";
     };
+    services.openbao-agent.instances = commonOptions {
+      pkgName = "openbao";
+      flavour = "openbao-agent";
+    };
   };
 
   config = lib.mkMerge (
     map
       (
-        flavour:
+        {
+          flavour,
+          subcommand ? null,
+        }:
         let
           cfg = config.services.${flavour};
         in
@@ -137,19 +147,32 @@ in
           systemd.services = lib.mapAttrs' (
             name: instance:
             lib.nameValuePair "${flavour}-${name}" (createAgentInstance {
-              inherit name instance flavour;
+              inherit
+                name
+                instance
+                flavour
+                subcommand
+                ;
             })
           ) cfg.instances;
         }
       )
       [
-        "consul-template"
-        "vault-agent"
+        { flavour = "consul-template"; }
+        {
+          flavour = "vault-agent";
+          subcommand = "agent";
+        }
+        {
+          flavour = "openbao-agent";
+          subcommand = "agent";
+        }
       ]
   );
 
   meta.maintainers = with lib.maintainers; [
     emilylange
+    kiara
     tcheronneau
   ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a6d423faeb2e..33ac9648d172 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1313,6 +1313,7 @@ in
   openafs = runTest ./openafs.nix;
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
+  openbao-agent = runTest ./openbao-agent.nix;
   opencloud = runTest ./opencloud.nix;
   openldap = runTest ./openldap.nix;
   openresty-lua = runTest ./openresty-lua.nix;
diff --git a/nixos/tests/openbao-agent.nix b/nixos/tests/openbao-agent.nix
new file mode 100644
index 000000000000..f59292266506
--- /dev/null
+++ b/nixos/tests/openbao-agent.nix
@@ -0,0 +1,67 @@
+{ lib, ... }:
+{
+  name = "openbao-agent";
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      services.openbao-agent.instances.example.settings = {
+        vault.address = config.environment.variables.BAO_ADDR;
+
+        auto_auth.method = [
+          {
+            type = "token_file";
+            config.token_file_path = pkgs.writeText "bao-token" config.environment.variables.BAO_TOKEN;
+          }
+        ];
+
+        template = [
+          {
+            contents = ''
+              {{- with secret "secret/example" }}
+              {{ .Data.data.key }}
+              {{- end }}
+            '';
+            perms = "0600";
+            destination = "/example";
+          }
+        ];
+      };
+
+      # skip init/unseal - `services.openbao` lacks dev mode
+      systemd.services.openbao-dev = {
+        description = "OpenBao dev server";
+        wantedBy = [ "multi-user.target" ];
+        after = [ "network.target" ];
+        environment.HOME = "/root";
+        serviceConfig.ExecStart = ''
+          ${lib.getExe pkgs.openbao} server -dev \
+            -dev-root-token-id=${config.environment.variables.BAO_TOKEN} \
+            -dev-listen-address=127.0.0.1:8200
+        '';
+      };
+
+      environment = {
+        systemPackages = [ pkgs.openbao ];
+        variables = {
+          # dev mode binds 127.0.0.1 only, and the client tries `::1` first
+          BAO_ADDR = "http://127.0.0.1:8200";
+          BAO_TOKEN = "root";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("openbao-dev.service")
+    machine.wait_for_open_port(8200)
+
+    machine.wait_until_succeeds('bao kv put secret/example key=example')
+
+    machine.wait_for_unit("openbao-agent-example.service")
+
+    machine.wait_for_file("/example")
+    machine.succeed('grep "example" /example')
+  '';
+}
diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index f8f27f239081..615c82d0aaa3 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -61,7 +61,7 @@ buildGoModule (finalAttrs: {
 
   passthru = {
     ui = callPackage ./ui.nix { };
-    tests = { inherit (nixosTests) openbao; };
+    tests = { inherit (nixosTests) openbao openbao-agent; };
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
