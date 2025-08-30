From: =?utf-8?q?Jaros=C5=82aw_Wygoda?= <jaroslaw@wygoda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/atlantis: init
Date: Sat, 30 Aug 2025 21:44:39 +0000
Message-ID: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
In-Reply-To: <438725@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725/commits/7fb299e9ba6d626322278b9d81f5fa007e9998c4
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/atlantis.nix  | 195 +++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/atlantis.nix                      | 197 ++++++++++++++++++
 pkgs/by-name/at/atlantis/package.nix          |   5 +
 6 files changed, 401 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/atlantis.nix
 create mode 100644 nixos/tests/atlantis.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e9def64cc19a..4e4e84f900d1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -26,6 +26,8 @@
 
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
+- [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9492fbce5953..b16cf08b663e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1680,6 +1680,7 @@
   ./services/web-apps/alps.nix
   ./services/web-apps/anuko-time-tracker.nix
   ./services/web-apps/artalk.nix
+  ./services/web-apps/atlantis.nix
   ./services/web-apps/audiobookshelf.nix
   ./services/web-apps/baikal.nix
   ./services/web-apps/bentopdf.nix
diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
new file mode 100644
index 000000000000..e1fd9ab56eb3
--- /dev/null
+++ b/nixos/modules/services/web-apps/atlantis.nix
@@ -0,0 +1,195 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+let
+  cfg = config.services.atlantis;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.atlantis = {
+    enable = lib.mkEnableOption "Atlantis service";
+
+    package = lib.mkPackageOption pkgs "atlantis" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "atlantis";
+      description = "User account under which Atlantis runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "atlantis";
+      description = "Group account under which Atlantis runs.";
+    };
+
+    extraPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      example = lib.literalExpression "[ pkgs.opentofu pkgs.nix ]";
+      description = ''
+        Extra packages to add to the Atlantis service PATH.
+      '';
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        Settings written to the Atlantis server YAML configuration file.
+        The generated file is stored in the Nix store and readable by other
+        users. Keep secrets out of this option. Use
+        {option}`services.atlantis.environmentFile` to provide secret values
+        as environment variables, or {option}`services.atlantis.credentials`
+        to provide secret files whose paths are exposed as environment
+        variables.
+
+        See the docs for details:
+        <https://www.runatlantis.io/docs/server-configuration.html>
+      '';
+      example = lib.literalExpression ''
+        {
+          atlantis-url = "https://atlantis.example.com";
+          gh-user = "github_user";
+          repo-allowlist = "github.com/yourorg/yourrepo";
+          default-tf-version = "1.12.2";
+        }
+      '';
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        options.port = lib.mkOption {
+          type = lib.types.port;
+          default = 4141;
+          description = "Port on which Atlantis listens.";
+        };
+      };
+      default = { };
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "--verbose" ];
+      description = ''
+        Extra command-line arguments to pass to `atlantis server`.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall port for Atlantis.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/atlantis";
+      description = ''
+        Environment file containing secrets.
+        Restart Atlantis to load changes to the file.
+      '';
+    };
+
+    environment = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = ''
+        Environment variables to pass to Atlantis and its Terraform subprocesses.
+      '';
+      example = lib.literalExpression ''
+        {
+          ATLANTIS_GH_USER = "atlantis-bot";
+        }
+      '';
+    };
+
+    credentials = lib.mkOption {
+      type = lib.types.attrsOf lib.types.path;
+      default = { };
+      description = ''
+        Secret files to pass to Atlantis and its Terraform subprocesses. Each
+        attribute name is exported with the systemd credential path as its
+        value. For example, a `TF_VAR_` attribute lets Terraform consume the
+        file with `file(var.<name>)`. Values are loaded with systemd
+        `LoadCredential`. Restart Atlantis to load changes to the files.
+      '';
+      example = lib.literalExpression ''
+        {
+          TF_VAR_example_secret_file = "/run/secrets/example";
+        }
+      '';
+    };
+
+    dataDir = lib.mkOption {
+      description = "Data directory for Atlantis.";
+      default = "/var/lib/atlantis";
+      type = lib.types.path;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = builtins.intersectAttrs cfg.credentials cfg.environment == { };
+        message = "services.atlantis.credentials and services.atlantis.environment must not define the same environment variable names.";
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.port;
+
+    systemd = {
+      services.atlantis = {
+        description = "Atlantis Terraform Pull Request Automation Service";
+        after = [ "network.target" ];
+        wants = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        path = [
+          pkgs.git
+          pkgs.bash
+          pkgs.conftest
+        ]
+        ++ cfg.extraPackages;
+        environment = (lib.mapAttrs (name: _: "%d/${name}") cfg.credentials) // cfg.environment;
+        serviceConfig = {
+          StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/atlantis") "atlantis";
+          StateDirectoryMode = "0700";
+          WorkingDirectory = cfg.dataDir;
+          User = cfg.user;
+          Group = cfg.group;
+          PrivateTmp = true;
+          RestartSec = "5s";
+          EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+          LoadCredential = lib.mapAttrsToList (name: path: "${name}:${path}") cfg.credentials;
+          ExecStart = utils.escapeSystemdExecArgs (
+            [
+              (lib.getExe cfg.package)
+              "server"
+              "--config"
+              (settingsFormat.generate "atlantis-config.yaml" cfg.settings)
+            ]
+            ++ cfg.extraArgs
+          );
+          Restart = "on-failure";
+        };
+      };
+    };
+
+    users.users = lib.optionalAttrs (cfg.user == "atlantis") {
+      atlantis = {
+        description = "Atlantis user";
+        home = cfg.dataDir;
+        createHome = true;
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+    users.groups = lib.optionalAttrs (cfg.group == "atlantis") {
+      atlantis = { };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fd9cc2d9ebae..887f86b0162a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -296,6 +296,7 @@ in
   artalk = runTest ./artalk.nix;
   asynch = runTest ./asynch.nix;
   atd = runTest ./atd.nix;
+  atlantis = runTest ./atlantis.nix;
   atop = import ./atop.nix { inherit pkgs runTest; };
   atticd = runTest ./atticd.nix;
   attr = pkgs.callPackage ./attr.nix { };
diff --git a/nixos/tests/atlantis.nix b/nixos/tests/atlantis.nix
new file mode 100644
index 000000000000..ac9b1a50420d
--- /dev/null
+++ b/nixos/tests/atlantis.nix
@@ -0,0 +1,197 @@
+{ pkgs, ... }:
+let
+  inherit (pkgs) lib;
+  mainTf = pkgs.writeText "main.tf" ''
+    terraform {
+      required_version = ">= 1.0.0"
+    }
+
+    resource "terraform_data" "example" {
+      input = "hello-atlantis"
+    }
+  '';
+in
+{
+  name = "atlantis";
+  meta.maintainers = pkgs.atlantis.meta.maintainers ++ [ lib.maintainers.jwygoda ];
+
+  nodes.machine =
+    { lib, pkgs, ... }:
+    {
+      virtualisation.memorySize = 2048;
+
+      services.gitea = {
+        enable = true;
+        database.type = "sqlite3";
+        settings = {
+          server.ROOT_URL = "http://127.0.0.1:3000/";
+          service.DISABLE_REGISTRATION = true;
+          security.ALLOWED_HOST_LIST = "loopback";
+        };
+      };
+
+      services.atlantis = {
+        enable = true;
+        openFirewall = true;
+        extraPackages = [ pkgs.opentofu ];
+        environmentFile = "/run/secrets/atlantis.env";
+        credentials.TF_VAR_example_secret_file = "/run/secrets/example";
+        settings = {
+          atlantis-url = "http://127.0.0.1:4141";
+          gitea-base-url = "http://127.0.0.1:3000";
+          gitea-user = "test";
+          gitea-webhook-secret = "webhooksecret";
+          repo-allowlist = "*";
+          write-git-creds = true;
+          default-tf-distribution = "opentofu";
+          default-tf-version = pkgs.opentofu.version;
+          tf-download = false;
+        };
+      };
+
+      # Start Atlantis after Gitea user & API token are initialized
+      systemd.services.atlantis.wantedBy = lib.mkForce [ ];
+
+      environment.systemPackages = with pkgs; [
+        curl
+        git
+        gitea
+        jq
+        opentofu
+      ];
+    };
+
+  testScript = ''
+    import json
+
+    start_all()
+
+    machine.wait_for_unit("gitea.service")
+    machine.wait_for_open_port(3000)
+    machine.succeed("curl --fail http://127.0.0.1:3000/")
+
+    with subtest("Initialize Gitea admin user and API token"):
+        machine.succeed(
+            "su -l gitea -c 'GITEA_WORK_DIR=/var/lib/gitea ${lib.getExe pkgs.gitea} admin user create "
+            "--username test --password totallysafe --email test@localhost --admin'"
+        )
+
+        api_token = machine.succeed(
+            "curl --fail -s -X POST http://test:totallysafe@127.0.0.1:3000/api/v1/users/test/tokens "
+            "-H 'Accept: application/json' -H 'Content-Type: application/json' "
+            "-d '{\"name\":\"atlantis\",\"scopes\":[\"all\"]}' | jq -r '.sha1'"
+        ).strip()
+
+    with subtest("Create repository and webhook for Atlantis"):
+        machine.succeed(
+            "curl --fail -s -X POST http://127.0.0.1:3000/api/v1/user/repos "
+            f"-H 'Authorization: token {api_token}' -H 'Content-Type: application/json' "
+            "-d '{\"name\":\"infra\",\"auto_init\":true,\"default_branch\":\"main\"}'"
+        )
+
+        webhook_payload = json.dumps({
+            "type": "gitea",
+            "config": {
+                "url": "http://127.0.0.1:4141/events",
+                "content_type": "json",
+                "secret": "webhooksecret",
+            },
+            "events": ["push", "pull_request", "issue_comment"],
+            "active": True,
+        })
+        machine.succeed(
+            f"curl --fail -s -X POST http://127.0.0.1:3000/api/v1/repos/test/infra/hooks "
+            f"-H 'Authorization: token {api_token}' -H 'Content-Type: application/json' "
+            f"-d '{webhook_payload}'"
+        )
+
+    with subtest("Start Atlantis service"):
+        machine.succeed("mkdir -p /run/secrets /run/secret-targets")
+        machine.succeed(f"echo ATLANTIS_GITEA_TOKEN={api_token} > /run/secret-targets/atlantis.env.1")
+        machine.succeed("ln -s /run/secret-targets/atlantis.env.1 /run/secrets/atlantis.env")
+        machine.succeed("echo original > /run/secret-targets/example.1")
+        machine.succeed("ln -s /run/secret-targets/example.1 /run/secrets/example")
+        machine.succeed("systemctl start atlantis.service")
+        machine.wait_for_unit("atlantis.service")
+        machine.wait_for_open_port(4141)
+        machine.succeed("curl --fail http://127.0.0.1:4141/healthz")
+
+    with subtest("Push branch with Terraform configuration and open Pull Request"):
+        machine.succeed("git config --global user.email test@localhost")
+        machine.succeed("git config --global user.name test")
+        machine.succeed(
+            f"git clone http://test:{api_token}@127.0.0.1:3000/test/infra.git /tmp/infra"
+        )
+        machine.succeed("git -C /tmp/infra checkout -b add-tf")
+        machine.succeed("cp ${mainTf} /tmp/infra/main.tf")
+        machine.succeed("git -C /tmp/infra add main.tf")
+        machine.succeed("git -C /tmp/infra commit -m 'Add terraform resource'")
+        machine.succeed("git -C /tmp/infra push origin add-tf")
+
+        pr_payload = json.dumps({
+            "base": "main",
+            "head": "add-tf",
+            "title": "Add Terraform resource",
+        })
+        machine.succeed(
+            f"curl --fail -s -X POST http://127.0.0.1:3000/api/v1/repos/test/infra/pulls "
+            f"-H 'Authorization: token {api_token}' -H 'Content-Type: application/json' "
+            f"-d '{pr_payload}'"
+        )
+
+    with subtest("Verify Atlantis automatically runs plan on PR"):
+        machine.wait_until_succeeds(
+            f"curl --fail -s http://127.0.0.1:3000/api/v1/repos/test/infra/issues/1/comments "
+            f"-H 'Authorization: token {api_token}' | jq -r '.[].body' | grep -i 'Plan: 1 to add'"
+        )
+
+    with subtest("Verify Atlantis executes apply on comment"):
+        apply_comment = json.dumps({"body": "atlantis apply"})
+        machine.succeed(
+            f"curl --fail -s -X POST http://127.0.0.1:3000/api/v1/repos/test/infra/issues/1/comments "
+            f"-H 'Authorization: token {api_token}' -H 'Content-Type: application/json' "
+            f"-d '{apply_comment}'"
+        )
+        machine.wait_until_succeeds(
+            f"curl --fail -s http://127.0.0.1:3000/api/v1/repos/test/infra/issues/1/comments "
+            f"-H 'Authorization: token {api_token}' | jq -r '.[].body' | grep -i 'Apply complete'"
+        )
+
+    def main_pid():
+        return machine.succeed("systemctl show atlantis.service --property=MainPID --value").strip()
+
+    def restart_atlantis(previous_pid):
+        machine.succeed("systemctl restart atlantis.service")
+        machine.wait_until_succeeds(
+            "pid=$(systemctl show atlantis.service --property=MainPID --value); "
+            f"test $pid -gt 0 && test $pid -ne {previous_pid} && "
+            "curl --fail http://127.0.0.1:4141/healthz"
+        )
+
+    def credential_value():
+        return machine.succeed(
+            f"cat /proc/{main_pid()}/root/run/credentials/atlantis.service/TF_VAR_example_secret_file"
+        ).strip()
+
+    with subtest("Credentials are exposed through their systemd credential paths"):
+        machine.succeed(
+            "grep -zFxq TF_VAR_example_secret_file=/run/credentials/atlantis.service/TF_VAR_example_secret_file "
+            f"/proc/{main_pid()}/environ"
+        )
+        assert credential_value() == "original"
+
+    with subtest("Restarting Atlantis loads updated credential contents through a symlink"):
+        previous_pid = main_pid()
+        machine.succeed("echo updated > /run/secret-targets/example.1")
+        restart_atlantis(previous_pid)
+        assert credential_value() == "updated"
+
+    with subtest("Restarting Atlantis loads updated environment file contents through a symlink"):
+        previous_pid = main_pid()
+        machine.succeed(
+            f"printf 'ATLANTIS_GITEA_TOKEN={api_token}\\nROTATION_TEST=rotated\\n' > /run/secret-targets/atlantis.env.1"
+        )
+        restart_atlantis(previous_pid)
+        machine.succeed(f"grep -zFxq ROTATION_TEST=rotated /proc/{main_pid()}/environ")
+  '';
+}
diff --git a/pkgs/by-name/at/atlantis/package.nix b/pkgs/by-name/at/atlantis/package.nix
index 2e52aa8e57c8..3bdb16109a64 100644
--- a/pkgs/by-name/at/atlantis/package.nix
+++ b/pkgs/by-name/at/atlantis/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGo127Module,
   fetchFromGitHub,
+  nixosTests,
   versionCheckHook,
 }:
 
@@ -30,6 +31,10 @@ buildGo127Module (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/atlantis";
   versionCheckProgramArg = "version";
 
+  passthru.tests = {
+    inherit (nixosTests) atlantis;
+  };
+
   meta = {
     homepage = "https://github.com/runatlantis/atlantis";
     description = "Terraform Pull Request Automation";
