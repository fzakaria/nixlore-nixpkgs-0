From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/terraform-backend: init module
Date: Fri, 21 Aug 2026 09:02:41 +0000
Message-ID: <554986.patch.060f62784ffd@nixpkgs.nixlore.dev>
In-Reply-To: <554986@nixpkgs.nixlore.dev>
References: <554986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554986/commits/060f62784ffdd7509500967d6135c89759b21b9d
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a NixOS module and a VM test for `terraform-backend`, a Terraform/OpenTofu
HTTP state backend. The package had no module and no test, so nothing exercised
it in CI.

The module sets two defaults that differ from the upstream package, because
Terraform state maps the infrastructure and frequently holds credentials:

- `LISTEN_ADDR` and `METRICS_LISTEN_ADDR` listen on the loopback interface. The
  `basic` authentication backend accepts every password, so an all-interfaces
  default gives every host on the network full access to the state.
- `FORCE_UNLOCK_ENABLED` is `false`. A force unlock lets one client interrupt
  the apply of a different client.

Assertions catch the three configurations that fail at run time: the `local` KMS
backend with no key, `AUTH_JWT_OIDC_ISSUER_URL` (which makes every request fail
as of version 0.2.3), and `openFirewall` with an address that has no numeric
port. Warnings catch a key in the Nix store, and shared storage with the
in-process `local` lock backend, which cannot exclude a second instance.

The test drives the backend with a real OpenTofu client through the full lock,
get, put and unlock path. It runs OpenBao on the same node and authenticates
with the `jwt` backend, because `basic` is not access control. It writes the
encryption key at run time, as a secret manager does. To show that the state is
encrypted at rest, the test first greps the plain text from `tofu state pull`
for the generated password, which proves that the grep can hit, and then greps
the stored state for the same value, which must not hit. A last subtest shows
the authorization path: a token that claims a different project gets 403, a
`basic` request gets 403, and the correct token gets 200 as the positive
control.

Assisted-by: Claude:claude-fable-5-1
Claude-Session: https://claude.ai/code/session_01J95LRSLGU224DtdahAftU8
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../development/terraform-backend.nix         | 332 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/terraform-backend.nix             | 219 ++++++++++++
 pkgs/by-name/te/terraform-backend/package.nix |   5 +
 6 files changed, 560 insertions(+)
 create mode 100644 nixos/modules/services/development/terraform-backend.nix
 create mode 100644 nixos/tests/terraform-backend.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index dfeef32848a8..1dc939283653 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -130,6 +130,8 @@
 
 - [Rundeck](https://www.rundeck.com), Self-Service Operations [services.rundeck](#opt-services.rundeck.enable).
 
+- [terraform-backend](https://github.com/nimbolus/terraform-backend), a Terraform/OpenTofu HTTP state backend with pluggable storage, locking and state encryption. Available as [services.terraform-backend](#opt-services.terraform-backend.enable).
+
 - [yet-another-cloudwatch-exporter](https://github.com/prometheus-community/yet-another-cloudwatch-exporter), a Prometheus exporter for AWS CloudWatch metrics. Available as [services.prometheus.exporters.yace](#opt-services.prometheus.exporters.yace.enable).
 
 - [qbit-manage](https://github.com/StuffAnThings/qbit_manage), a tool to help manage tedious tasks in qBittorrent and automate them. Available as [services.qbit-manage](#opt-services.qbit-manage.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7fb0c1e79616..edab94caf985 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -638,6 +638,7 @@
   ./services/development/lorri.nix
   ./services/development/nixseparatedebuginfod2.nix
   ./services/development/rstudio-server/default.nix
+  ./services/development/terraform-backend.nix
   ./services/development/turborepo-remote-cache.nix
   ./services/development/vsmartcard-vpcd.nix
   ./services/development/zammad.nix
diff --git a/nixos/modules/services/development/terraform-backend.nix b/nixos/modules/services/development/terraform-backend.nix
new file mode 100644
index 000000000000..3020f3915cfd
--- /dev/null
+++ b/nixos/modules/services/development/terraform-backend.nix
@@ -0,0 +1,332 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.terraform-backend;
+
+  # `null` when `LISTEN_ADDR` has no numeric port. An assertion reports that; this must
+  # not throw, because the firewall option is evaluated before assertions are.
+  listenPort =
+    let
+      groups = builtins.match ".*:([0-9]+)" cfg.settings.LISTEN_ADDR;
+    in
+    if groups == null then null else lib.toInt (lib.head groups);
+
+  # The `local` lock backend is an in-process mutex, so it cannot exclude a second
+  # instance. Shared storage plus a second instance corrupts state.
+  sharedStorage = (cfg.settings.STORAGE_BACKEND or "fs") != "fs";
+in
+{
+  options.services.terraform-backend = {
+    enable = lib.mkEnableOption "terraform-backend, a Terraform/OpenTofu HTTP state backend" // {
+      description = ''
+        Whether to enable terraform-backend, a Terraform/OpenTofu HTTP state backend.
+
+        Terraform state is a high-value target. It maps the infrastructure, and it
+        frequently holds credentials in plain text. Do not make this service available to
+        an untrusted network. The `basic` authentication backend does not authenticate
+        anybody, and the service has no protection against a client that sends a very
+        large request body before it authenticates.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "terraform-backend" { };
+
+    kmsKeyFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/terraform-backend-kms-key";
+      description = ''
+        Path to the key used by the `local` KMS backend to encrypt state at rest.
+
+        The file must contain the base64 encoding of 16, 24 or 32 raw bytes, with no
+        trailing newline, as produced by `openssl rand -base64 32 | tr -d '\n'`.
+
+        Give a path that is outside the Nix store, such as a file from a secret manager.
+        A path literal such as `./kms-key` copies the key into the world-readable store.
+
+        The key cannot be rotated. The `local` KMS backend stores no key id with the
+        ciphertext, so a new key makes every stored state undecryptable.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/terraform-backend.env";
+      description = ''
+        Path of a file with additional environment variables, as defined in
+        {manpage}`systemd.exec(5)`.
+
+        This file is not added to the Nix store, so it is the place for the remaining
+        secrets, such as {env}`STORAGE_S3_SECRET_KEY`, {env}`POSTGRES_CONNECTION`,
+        {env}`REDIS_PASSWORD` and {env}`VAULT_TOKEN`.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Open the port of [](#opt-services.terraform-backend.settings) `LISTEN_ADDR` in
+        the firewall.
+
+        The port of `METRICS_LISTEN_ADDR` stays closed. When the two addresses are equal,
+        the main listener serves `/metrics` too, and this option makes the metrics
+        available as well.
+
+        Clients send the state and the password in plain text unless `TLS_CERT` and
+        `TLS_KEY` are set.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (
+          lib.types.nullOr (
+            lib.types.oneOf [
+              lib.types.bool
+              lib.types.int
+              lib.types.str
+            ]
+          )
+        );
+        options = {
+          LISTEN_ADDR = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1:8080";
+            example = "0.0.0.0:8080";
+            description = ''
+              Address to serve the state API (`/state/{project}/{name}`) and `/health` on.
+
+              This default is the loopback interface, and not the all-interfaces default of
+              the upstream package, because the service has no usable access control.
+            '';
+          };
+
+          METRICS_LISTEN_ADDR = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1:8081";
+            example = "0.0.0.0:8081";
+            description = ''
+              Address to serve Prometheus metrics (`/metrics`) on. When it equals
+              `LISTEN_ADDR`, the main listener serves the metrics instead.
+
+              The metrics are not authenticated. `tfbackend_stored_objects` reports how
+              many states the server holds.
+            '';
+          };
+
+          STORAGE_FS_DIR = lib.mkOption {
+            type = lib.types.path;
+            default = "/var/lib/terraform-backend/states";
+            description = ''
+              Directory holding the encrypted state files, used by the `fs` storage
+              backend. It is created with mode 0700 on startup.
+            '';
+          };
+
+          KMS_KEY_FILE = lib.mkOption {
+            type = lib.types.nullOr lib.types.str;
+            default = if cfg.kmsKeyFile != null then "%d/kms-key" else null;
+            defaultText = lib.literalMD ''
+              the credential that [](#opt-services.terraform-backend.kmsKeyFile) supplies,
+              or `null`
+            '';
+            description = ''
+              Path of the key for the `local` KMS backend, as the service sees it.
+
+              Set [](#opt-services.terraform-backend.kmsKeyFile) instead. That option
+              passes the key as a systemd credential, which keeps it readable for the
+              service alone.
+            '';
+          };
+
+          FORCE_UNLOCK_ENABLED = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Accept an unlock request that does not carry the id of the current lock.
+
+              This default is `false`, and not the `true` of the upstream package, because
+              a force unlock lets one client interrupt the apply of another client.
+            '';
+          };
+        };
+      };
+      default = { };
+      example = {
+        LOG_LEVEL = "debug";
+        STORAGE_BACKEND = "s3";
+        STORAGE_S3_BUCKET = "terraform-state";
+        LOCK_BACKEND = "redis";
+        REDIS_ADDR = "127.0.0.1:6379";
+      };
+      description = ''
+        Environment variables configuring the backend. See
+        <https://github.com/nimbolus/terraform-backend#configuration> for the full list;
+        the backend is configured through environment variables only, there is no
+        configuration file.
+
+        Clients authenticate with HTTP basic auth, where the username selects the
+        authentication backend (`basic` or `jwt`).
+
+        The `basic` backend is not access control, and it is safe in a test environment
+        only. It accepts every password. It only namespaces the state, and derives the
+        state id from `sha256("<password>:" + sha256("<project>-<name>"))`, so a client
+        that presents a different password sees a different, initially empty state. There
+        is no way to reject a client, to rotate a password, or to withdraw access from a
+        client that holds one.
+
+        The `jwt` backend does check the `terraform-backend.project` and
+        `terraform-backend.state` claims of the token. It needs {env}`VAULT_ADDR`, and it
+        takes the issuer from that address. Do not set
+        {env}`AUTH_JWT_OIDC_ISSUER_URL`: as of version 0.2.3 that value makes every
+        request fail.
+
+        The lock does not cover every request. As of version 0.2.3 a `DELETE` request
+        removes the state and does not read the lock, so a client can delete the state
+        while a different client applies. A write does read the lock.
+
+        The `local` lock backend, which is the default, holds the locks in memory. A
+        restart of the service releases all locks that are held at that time, and a
+        client that applies at that moment keeps a lock id that the service no longer
+        knows. Set {env}`LOCK_BACKEND` to `redis` or `postgres` to keep the locks through
+        a restart.
+
+        Set {env}`LOG_LEVEL` to `trace` in a test environment only. That level writes
+        every request and response body to the journal, which is the plain text state with
+        every credential in it.
+
+        Values set here end up in the world-readable Nix store, so secrets belong in
+        [](#opt-services.terraform-backend.kmsKeyFile) and
+        [](#opt-services.terraform-backend.environmentFile) instead.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion =
+          (cfg.settings.KMS_BACKEND or "local") != "local"
+          || cfg.settings.KMS_KEY_FILE != null
+          || cfg.environmentFile != null
+          || cfg.settings ? KMS_KEY;
+        message = ''
+          services.terraform-backend: the `local` KMS backend needs a key, otherwise the
+          service exits at startup and writes a freshly generated key to the journal. Set
+          services.terraform-backend.kmsKeyFile, or supply KMS_KEY through
+          services.terraform-backend.environmentFile.
+        '';
+      }
+      {
+        assertion = !(cfg.settings ? AUTH_JWT_OIDC_ISSUER_URL);
+        message = ''
+          services.terraform-backend.settings.AUTH_JWT_OIDC_ISSUER_URL makes every request
+          fail as of version 0.2.3. The `jwt` backend takes the issuer from VAULT_ADDR;
+          set that instead.
+        '';
+      }
+      {
+        assertion = !cfg.openFirewall || listenPort != null;
+        message = ''
+          services.terraform-backend.openFirewall needs a numeric port in
+          services.terraform-backend.settings.LISTEN_ADDR, which is
+          "${cfg.settings.LISTEN_ADDR}".
+        '';
+      }
+    ];
+
+    warnings =
+      lib.optional (cfg.settings ? KMS_KEY) ''
+        services.terraform-backend.settings.KMS_KEY puts the state encryption key in the
+        world-readable Nix store. Use services.terraform-backend.kmsKeyFile instead.
+      ''
+      ++ lib.optional (cfg.kmsKeyFile != null && lib.hasPrefix builtins.storeDir "${cfg.kmsKeyFile}") ''
+        services.terraform-backend.kmsKeyFile is a Nix store path, which makes the state
+        encryption key world-readable. Give a path that a secret manager writes at
+        runtime instead.
+      ''
+      ++ lib.optional (sharedStorage && (cfg.settings.LOCK_BACKEND or "local") == "local") ''
+        services.terraform-backend uses shared storage
+        (STORAGE_BACKEND = "${cfg.settings.STORAGE_BACKEND}") with the `local` lock
+        backend. That lock is an in-process mutex, so it cannot exclude a second instance
+        of the service, and two concurrent applies corrupt the state. Set LOCK_BACKEND to
+        `redis` or `postgres`, or keep the storage local to this machine.
+      '';
+
+    systemd.services.terraform-backend = {
+      description = "Terraform/OpenTofu HTTP state backend";
+      documentation = [ "https://github.com/nimbolus/terraform-backend" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        # Rendered here rather than through `environment` so that systemd expands the
+        # `%d` credentials-directory specifier in KMS_KEY_FILE.
+        Environment = lib.mapAttrsToList (
+          name: value: "${name}=${if lib.isBool value then lib.boolToString value else toString value}"
+        ) (lib.filterAttrs (_: value: value != null) cfg.settings);
+        ExecStart = lib.getExe cfg.package;
+        LoadCredential = lib.optional (cfg.kmsKeyFile != null) "kms-key:${cfg.kmsKeyFile}";
+        EnvironmentFile = cfg.environmentFile;
+        Restart = "on-failure";
+        RestartSec = 5;
+
+        DynamicUser = true;
+        StateDirectory = "terraform-backend";
+        StateDirectoryMode = "0700";
+        UMask = "0077";
+
+        ProtectSystem = "strict";
+        # `StateDirectory` already covers the default of `STORAGE_FS_DIR`.
+        ReadWritePaths = lib.optional (
+          !lib.hasPrefix "/var/lib/terraform-backend" (toString cfg.settings.STORAGE_FS_DIR)
+        ) cfg.settings.STORAGE_FS_DIR;
+        ProtectHome = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        CapabilityBoundingSet = [ "" ];
+        DeviceAllow = [ "" ];
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+          "~@resources"
+        ];
+        # AF_UNIX for a local PostgreSQL socket.
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall (
+      lib.optional (listenPort != null) listenPort
+    );
+  };
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b76170e0e6e9..19b5be847455 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1904,6 +1904,7 @@ in
   teleports = runTest ./teleports.nix;
   temporal = runTest ./temporal.nix;
   terminal-emulators = handleTest ./terminal-emulators.nix { };
+  terraform-backend = runTest ./terraform-backend.nix;
   test-containers-bittorrent = runTest ./test-containers-bittorrent.nix;
   thanos = runTest ./thanos.nix;
   thelounge = runTest ./thelounge.nix;
diff --git a/nixos/tests/terraform-backend.nix b/nixos/tests/terraform-backend.nix
new file mode 100644
index 000000000000..b0b3f59b3dea
--- /dev/null
+++ b/nixos/tests/terraform-backend.nix
@@ -0,0 +1,219 @@
+{ lib, pkgs, ... }:
+let
+  kmsKeyFile = "/var/lib/terraform-backend-kms/kms-key";
+
+  baoAddr = "http://127.0.0.1:8200";
+
+  stateUrl = "http://127.0.0.1:8080/state/testproject/main";
+
+  # The `jwt` auth backend compares the `terraform-backend.project` and
+  # `terraform-backend.state` claims of the token against the requested state, so the
+  # `tf-other` token is a valid token that must not open `testproject`.
+  roles = {
+    tf = "testproject";
+    tf-other = "otherproject";
+  };
+
+  # The `default` policy of OpenBao does not grant the token endpoint.
+  tokenPolicy = pkgs.writeText "terraform-backend-token.hcl" (
+    lib.concatStrings (
+      lib.mapAttrsToList (role: _: ''
+        path "identity/oidc/token/${role}" {
+          capabilities = ["read"]
+        }
+      '') roles
+    )
+  );
+
+  mainTf = pkgs.writeText "main.tf" ''
+    terraform {
+      required_providers {
+        random = {
+          source = "hashicorp/random"
+        }
+      }
+
+      backend "http" {}
+    }
+
+    resource "random_password" "test" {
+      length = 42
+    }
+
+    output "value" {
+      value     = random_password.test.result
+      sensitive = true
+    }
+  '';
+in
+{
+  name = "terraform-backend";
+  meta.maintainers = with lib.maintainers; [ kiara ];
+
+  nodes.machine = {
+    services.openbao = {
+      enable = true;
+
+      settings = {
+        listener.default = {
+          type = "tcp";
+          address = "127.0.0.1:8200";
+          tls_disable = true;
+        };
+
+        api_addr = baoAddr;
+
+        storage.file.path = "/var/lib/openbao";
+      };
+    };
+
+    environment.variables = {
+      BAO_ADDR = baoAddr;
+      BAO_FORMAT = "json";
+    };
+
+    services.terraform-backend = {
+      enable = true;
+      inherit kmsKeyFile;
+
+      settings = {
+        # The `jwt` backend takes the issuer from this address.
+        VAULT_ADDR = baoAddr;
+
+        # The `basic` backend accepts every password, so this makes `jwt` the only way
+        # in, and the test can show that a `basic` request is refused.
+        AUTH_BASIC_ENABLED = false;
+      };
+    };
+
+    # The key is written at runtime, as a secret manager would do it, so the service
+    # cannot start at boot.
+    systemd.services.terraform-backend.wantedBy = lib.mkForce [ ];
+
+    environment.systemPackages = [
+      (pkgs.opentofu.withPlugins (p: [ p.hashicorp_random ]))
+      pkgs.curl
+    ];
+  };
+
+  testScript = ''
+    import json
+    import shlex
+
+    def tofu(directory, token, command):
+        env = " ".join(
+            [
+                "HOME=/tmp",
+                "TF_IN_AUTOMATION=1",
+                "TF_HTTP_ADDRESS=${stateUrl}",
+                "TF_HTTP_LOCK_ADDRESS=${stateUrl}",
+                "TF_HTTP_UNLOCK_ADDRESS=${stateUrl}",
+                "TF_HTTP_USERNAME=jwt",
+                "TF_HTTP_PASSWORD=" + shlex.quote(token),
+            ]
+        )
+        return machine.succeed(f"cd {directory} && env {env} tofu {command}")
+
+    def state_status(user, secret):
+        # Reports the HTTP status, so that a refusal is told apart from an empty state.
+        return machine.succeed(
+            "curl -s -o /dev/null -w '%{http_code}' -u "
+            + shlex.quote(f"{user}:{secret}")
+            + " ${stateUrl}"
+        ).strip()
+
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("openbao initializes and unseals"):
+        machine.wait_for_unit("openbao.service")
+        machine.wait_for_open_port(8200)
+        init = json.loads(machine.succeed("bao operator init -key-shares=1 -key-threshold=1"))
+        machine.succeed(f"bao operator unseal {init['unseal_keys_b64'][0]}")
+        machine.succeed(f"bao login {init['root_token']}")
+
+    with subtest("openbao issues terraform-backend tokens to an entity"):
+        machine.succeed("bao write identity/oidc/key/tf allowed_client_ids=terraform-backend")
+
+        for role, project in ${builtins.toJSON roles}.items():
+            # OpenBao reads the template for `{{ ... }}` sequences, so two closing
+            # braces next to each other are an unbalanced sequence to it.
+            template = json.dumps(
+                {"terraform-backend": {"project": project, "state": "main"}}
+            ).replace("}}", "} }")
+            machine.succeed(
+                f"bao write identity/oidc/role/{role} key=tf client_id=terraform-backend"
+                f" ttl=1h template={shlex.quote(template)}"
+            )
+
+        machine.succeed("bao policy write terraform-backend ${tokenPolicy}")
+
+        # The token endpoint needs an entity. A token of the `userpass` user gets one
+        # through an alias on that mount.
+        machine.succeed("bao auth enable userpass")
+        accessor = json.loads(machine.succeed("bao auth list"))["userpass/"]["accessor"]
+        machine.succeed(
+            "bao write auth/userpass/users/tfuser password=tfpassword"
+            " token_policies=terraform-backend"
+        )
+        entity = json.loads(machine.succeed("bao write identity/entity name=tfclient"))
+        machine.succeed(
+            f"bao write identity/entity-alias name=tfuser"
+            f" canonical_id={entity['data']['id']} mount_accessor={accessor}"
+        )
+
+        machine.succeed("bao login -method=userpass username=tfuser password=tfpassword")
+        tokens = {
+            role: json.loads(machine.succeed(f"bao read identity/oidc/token/{role}"))["data"]["token"]
+            for role in ${builtins.toJSON (lib.attrNames roles)}
+        }
+
+    with subtest("the service starts with a key written at runtime"):
+        machine.succeed(
+            "head -c 32 /dev/urandom | base64 -w0"
+            " | install -D -m 0400 /dev/stdin ${kmsKeyFile}"
+        )
+        machine.succeed("systemctl start terraform-backend.service")
+        machine.wait_for_unit("terraform-backend.service")
+        machine.wait_for_open_port(8080)
+        machine.wait_for_open_port(8081)
+
+    with subtest("health and metrics endpoints respond"):
+        machine.succeed("curl --fail http://127.0.0.1:8080/health")
+        machine.succeed("curl --fail http://127.0.0.1:8081/metrics | grep tfbackend_backend_info")
+
+    with subtest("opentofu can write state with a token from openbao"):
+        machine.succeed("mkdir -p /tmp/tf && cp ${mainTf} /tmp/tf/main.tf")
+        tofu("/tmp/tf", tokens["tf"], "init -no-color")
+        tofu("/tmp/tf", tokens["tf"], "apply -auto-approve -no-color")
+        secret = tofu("/tmp/tf", tokens["tf"], "output -raw value").strip()
+        machine.succeed("ls -A /var/lib/terraform-backend/states | grep .")
+
+    with subtest("state is encrypted at rest"):
+        # The grep below must be able to hit. `tofu state pull` gives the plain text that
+        # the client sent, so a hit there proves that the secret is in the state verbatim,
+        # that the shell quoting is correct, and that the value is not empty.
+        assert len(secret) == 42, f"unexpected secret {secret!r}"
+        assert '"' not in secret and "\\" not in secret, f"secret needs escaping: {secret!r}"
+        tofu("/tmp/tf", tokens["tf"], "state pull > /tmp/plain.json")
+        machine.succeed(f"grep -F -- {shlex.quote(secret)} /tmp/plain.json")
+        machine.fail(
+            f"grep -r --text -F -- {shlex.quote(secret)} /var/lib/terraform-backend/states/"
+        )
+
+    with subtest("state can be read back into a fresh working directory"):
+        machine.succeed("mkdir -p /tmp/tf2 && cp ${mainTf} /tmp/tf2/main.tf")
+        tofu("/tmp/tf2", tokens["tf"], "init -no-color")
+        read_back = tofu("/tmp/tf2", tokens["tf"], "output -raw value").strip()
+        assert read_back == secret, f"read back {read_back!r}, expected {secret!r}"
+
+    with subtest("only a token that claims the state can read it"):
+        # The first check is the positive control: the same request with the right token
+        # reaches the state, so a refusal below is the claims and not the request.
+        assert state_status("jwt", tokens["tf"]) == "200"
+        assert state_status("jwt", tokens["tf-other"]) == "403"
+        assert state_status("basic", "correct-horse-battery-staple") == "403"
+
+    with subtest("state can be destroyed"):
+        tofu("/tmp/tf", tokens["tf"], "destroy -auto-approve -no-color")
+  '';
+}
diff --git a/pkgs/by-name/te/terraform-backend/package.nix b/pkgs/by-name/te/terraform-backend/package.nix
index fea44a984712..f2b4f3689fa8 100644
--- a/pkgs/by-name/te/terraform-backend/package.nix
+++ b/pkgs/by-name/te/terraform-backend/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
 }:
 
 buildGoModule (finalAttrs: {
@@ -29,6 +30,10 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    nixos = nixosTests.terraform-backend;
+  };
+
   meta = {
     description = "State backend server which implements the Terraform HTTP backend API with pluggable modules for authentication, storage, locking and state encryption";
     homepage = "https://github.com/nimbolus/terraform-backend";
