From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/openbao: add plugins option
Date: Sun, 13 Sep 2026 19:38:12 +0000
Message-ID: <562994.patch.903be1b995e1@nixpkgs.nixlore.dev>
In-Reply-To: <562994@nixpkgs.nixlore.dev>
References: <562994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562994/commits/903be1b995e1100e763d62635920a57bcc3a270e
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-1
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/security/openbao.nix   | 45 +++++++++++++++++++
 nixos/tests/openbao.nix                       | 23 +++++++++-
 3 files changed, 69 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b4f95457eef0..35cd86eba702 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -240,6 +240,8 @@
 
 - `fail2ban` has been updated to 1.1.1, which has a few breaking changes compared to 1.1.0 ([changelog](https://github.com/fail2ban/fail2ban/blob/1.1.1/ChangeLog))
 
+- `openbao` has been updated to 2.7.0, which no longer includes the `pkcs11`, `alicloudkms`, `awskms`, `azurekeyvault`, `gcpckms` and `ocikms` seals, the LDAP, Kerberos and RADIUS auth methods, or the LDAP secrets engine. The seals are available as plugins in `pkgs.openbaoPlugins` and can be installed with [`services.openbao.plugins`](#opt-services.openbao.plugins). The `withHsm` override argument has been removed.
+
 - `services.neo4j.tls.<policy_name>`: This policy is no longer enabled by default. If you rely on this policy, you must now explicitly opt-in by setting `services.neo4j.tls.<policy_name>.enable = true;`.
 
 - `systemd.user.extraConfig` has been removed in favor of the structured [](#opt-systemd.user.settings.Manager) option. Use `systemd.user.settings.Manager` to set any `systemd-user.conf(5)` option directly. For example, replace `systemd.user.extraConfig = "DefaultTimeoutStartSec=60";` with `systemd.user.settings.Manager.DefaultTimeoutStartSec = 60;`.
diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
index a281773b796c..dd2c7d448e01 100644
--- a/nixos/modules/services/security/openbao.nix
+++ b/nixos/modules/services/security/openbao.nix
@@ -90,12 +90,49 @@ in
           Additional arguments given to OpenBao.
         '';
       };
+
+      plugins = lib.mkOption {
+        type = lib.types.listOf lib.types.package;
+        default = [ ];
+        example = lib.literalExpression "[ pkgs.openbaoPlugins.secrets-oauthapp ]";
+        description = ''
+          Plugins to register with OpenBao on startup, such as those in
+          `pkgs.openbaoPlugins`.
+
+          Enable mounts with `-plugin-version=latest` so they follow plugin
+          updates. Otherwise a mount pins the version that was used when
+          it was enabled and has to be tuned after every update.
+        '';
+      };
     };
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.all (plugin: plugin ? pluginType && plugin ? pluginName) cfg.plugins;
+        message = "Every package in services.openbao.plugins must set passthru.pluginType and passthru.pluginName.";
+      }
+      {
+        assertion = lib.allUnique (map (plugin: "${plugin.pluginType}/${plugin.pluginName}") cfg.plugins);
+        message = "services.openbao.plugins contains more than one plugin with the same type and name.";
+      }
+    ];
+
     environment.systemPackages = [ cfg.package ];
 
+    services.openbao.settings = lib.mkIf (cfg.plugins != [ ]) {
+      plugin_directory = "/run/openbao/plugins";
+      plugin = lib.foldl' lib.recursiveUpdate { } (
+        map (plugin: {
+          ${plugin.pluginType}.${plugin.pluginName} = {
+            command = plugin.meta.mainProgram;
+            version = "v${plugin.version}";
+          };
+        }) cfg.plugins
+      );
+    };
+
     systemd.services.openbao = {
       description = "OpenBao - A tool for managing secrets";
 
@@ -123,6 +160,14 @@ in
         RuntimeDirectory = "openbao";
         RuntimeDirectoryMode = "0755";
 
+        # OpenBao refuses plugins that resolve to a path outside plugin_directory,
+        # so the binaries are bind-mounted into it rather than symlinked.
+        BindReadOnlyPaths = lib.mkIf (cfg.plugins != [ ]) (
+          map (
+            plugin: "${lib.getExe plugin}:${cfg.settings.plugin_directory}/${plugin.meta.mainProgram}"
+          ) cfg.plugins
+        );
+
         DynamicUser = true;
         User = "openbao";
         Group = "openbao";
diff --git a/nixos/tests/openbao.nix b/nixos/tests/openbao.nix
index e5510f5bf2c1..cf3e1b413cc2 100644
--- a/nixos/tests/openbao.nix
+++ b/nixos/tests/openbao.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 let
   certs = import ./common/acme/server/snakeoil-certs.nix;
   domain = certs.domain;
@@ -48,6 +48,9 @@ in
 
           storage.raft.path = "/var/lib/openbao";
         };
+
+        # Test registration of all plugins.
+        plugins = lib.filter lib.isDerivation (lib.attrValues pkgs.openbaoPlugins);
       };
 
       environment.variables = {
@@ -60,6 +63,10 @@ in
     { nodes, ... }:
     let
       inherit (nodes.machine.services.openbao.settings) listener;
+      # KMS plugins are not part of the plugin catalog.
+      catalogPlugins = map (
+        plugin: ''("${plugin.pluginType}", "${plugin.pluginName}", "v${plugin.version}")''
+      ) (lib.filter (plugin: plugin.pluginType != "kms") nodes.machine.services.openbao.plugins);
     in
     ''
       import json
@@ -105,6 +112,20 @@ in
       with subtest("Login with root token"):
         machine.succeed(f"bao login {init_output["root_token"]}")
 
+      with subtest("Check that external plugins are registered"):
+        for type, name, version in [${lib.concatStringsSep ", " catalogPlugins}]:
+          info = json.loads(machine.succeed(f"bao plugin info -version {version} {type} {name}"))
+          assert info["version"] == version, info
+          assert not info["builtin"], info
+
+      with subtest("Enable external plugins"):
+        machine.succeed("bao auth enable github")
+        machine.succeed("bao secrets enable nomad")
+        machine.succeed("bao secrets enable oauthapp")
+        assert "github/" in json.loads(machine.succeed("bao auth list"))
+        secrets = json.loads(machine.succeed("bao secrets list"))
+        assert "nomad/" in secrets and "oauthapp/" in secrets, secrets
+
       with subtest("Enable userpass auth method"):
         machine.succeed("bao auth enable userpass")
 
