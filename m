From: "Wolfgang" <mail@weirdrescue.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosspoint-sync: init at d35a853
Date: Sat, 26 Sep 2026 09:19:45 +0000
Message-ID: <567110.patch.3783e2e86ab4@nixpkgs.nixlore.dev>
In-Reply-To: <567110@nixpkgs.nixlore.dev>
References: <567110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567110/commits/3783e2e86ab458e0f5a46eba2510ccf0664457e2
X-GitHub-Login: notthebee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/crosspoint-sync.nix     | 194 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/crosspoint-sync.nix               | 116 +++++++++++
 pkgs/by-name/cr/crosspoint-sync/package.nix   |  71 +++++++
 5 files changed, 383 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/crosspoint-sync.nix
 create mode 100644 nixos/tests/crosspoint-sync.nix
 create mode 100644 pkgs/by-name/cr/crosspoint-sync/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..4d11c8d7b557 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1690,6 +1690,7 @@
   ./services/web-apps/commafeed.nix
   ./services/web-apps/convos.nix
   ./services/web-apps/cook-cli.nix
+  ./services/web-apps/crosspoint-sync.nix
   ./services/web-apps/cryptpad.nix
   ./services/web-apps/dashy.nix
   ./services/web-apps/davis.nix
diff --git a/nixos/modules/services/web-apps/crosspoint-sync.nix b/nixos/modules/services/web-apps/crosspoint-sync.nix
new file mode 100644
index 000000000000..38125aa25f4d
--- /dev/null
+++ b/nixos/modules/services/web-apps/crosspoint-sync.nix
@@ -0,0 +1,194 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.crosspoint-sync;
+
+  stateDir = "/var/lib/crosspoint-sync";
+  databaseDir = builtins.dirOf cfg.settings.DATABASE_PATH;
+
+  environment = lib.mapAttrs (
+    _: value: if lib.isBool value then lib.boolToString value else toString value
+  ) (lib.filterAttrs (_: value: value != null) cfg.settings);
+in
+
+{
+  meta.maintainers = with lib.maintainers; [ notthebee ];
+
+  options.services.crosspoint-sync = {
+    enable = lib.mkEnableOption "crosspoint-sync, a KOSync-compatible sync server for CrossPoint and KOReader e-readers";
+
+    package = lib.mkPackageOption pkgs "crosspoint-sync" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall for [](#opt-services.crosspoint-sync.settings.PORT).";
+    };
+
+    settings = lib.mkOption {
+      description = ''
+        Environment variables used to configure crosspoint-sync.
+        See <https://github.com/crosspoint-reader/crosspoint-sync#configuration> for the full list.
+
+        Secrets such as `TOKEN_ENC_KEY` do not belong here, as they would end up
+        world-readable in the Nix store; use
+        [](#opt-services.crosspoint-sync.environmentFiles) instead.
+      '';
+      example = {
+        REGISTRATION_DISABLED = true;
+        CORS_ORIGINS = "https://reader.example.com";
+      };
+
+      type = lib.types.submodule {
+        freeformType =
+          with lib.types;
+          attrsOf (
+            nullOr (oneOf [
+              str
+              int
+              bool
+            ])
+          );
+
+        options = {
+          PORT = lib.mkOption {
+            type = lib.types.port;
+            default = 8080;
+            description = "Port to listen on.";
+          };
+
+          DATABASE_PATH = lib.mkOption {
+            type = lib.types.path;
+            default = "${stateDir}/crosspoint.db";
+            description = ''
+              Path of the SQLite database. Missing parent directories are
+              created on startup. When pointing this outside of
+              `${stateDir}`, the directory is made writable for the service
+              automatically.
+            '';
+          };
+
+          REGISTRATION_DISABLED = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Whether to refuse new account registrations. Enable this on a
+              private instance once your accounts exist.
+            '';
+          };
+
+          AUTH_RATE_LIMIT_PER_MINUTE = lib.mkOption {
+            type = lib.types.ints.unsigned;
+            default = 30;
+            description = "Per-IP registration attempts allowed per minute. Set to `0` to disable rate limiting.";
+          };
+
+          TRUST_PROXY = lib.mkOption {
+            type = lib.types.bool;
+            default = false;
+            description = ''
+              Whether to trust the `X-Forwarded-Proto` header of an incoming
+              request. Only enable this when direct access to the service is
+              blocked and a reverse proxy in front of it overwrites any
+              client-supplied value of that header.
+            '';
+          };
+
+          CORS_ORIGINS = lib.mkOption {
+            type = lib.types.nullOr lib.types.commas;
+            default = null;
+            example = "https://reader.example.com,https://notes.example.com";
+            description = ''
+              Comma-separated list of origins allowed to call the sync API from
+              a browser. `null` allows any origin, which is safe because the
+              API authenticates with headers rather than cookies.
+            '';
+          };
+        };
+      };
+    };
+
+    environmentFiles = lib.mkOption {
+      type = lib.types.listOf lib.types.path;
+      default = [ ];
+      example = [ "/run/secrets/crosspoint-sync.env" ];
+      description = ''
+        Files to load environment variables from, in addition to
+        [](#opt-services.crosspoint-sync.settings). Use this to keep secrets
+        out of the Nix store, most notably `TOKEN_ENC_KEY`, which enables the
+        external service connectors and encrypts the stored connector
+        credentials at rest.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.crosspoint-sync = {
+      description = "KOSync-compatible sync server for CrossPoint and KOReader e-readers";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+
+      inherit environment;
+
+      serviceConfig = {
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+
+        DynamicUser = true;
+        StateDirectory = "crosspoint-sync";
+        WorkingDirectory = stateDir;
+        EnvironmentFile = cfg.environmentFiles;
+        ReadWritePaths = lib.optional (!lib.hasPrefix stateDir databaseDir) databaseDir;
+
+        # hardening
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = [ "" ];
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        # V8 needs to write to executable memory pages for its JIT.
+        MemoryDenyWriteExecute = false;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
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
+        SocketBindAllow = "tcp:${toString cfg.settings.PORT}";
+        SocketBindDeny = "any";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service @pkey"
+          "~@privileged @resources"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.settings.PORT ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..551aaba73012 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -520,6 +520,7 @@ in
   };
   coturn = runTest ./coturn.nix;
   couchdb = runTest ./couchdb.nix;
+  crosspoint-sync = runTest ./crosspoint-sync.nix;
   credentials-fwcfg = runTest {
     imports = [ ./credentials.nix ];
     _module.args.mechanism = "fw_cfg";
diff --git a/nixos/tests/crosspoint-sync.nix b/nixos/tests/crosspoint-sync.nix
new file mode 100644
index 000000000000..92b57d5fe0e6
--- /dev/null
+++ b/nixos/tests/crosspoint-sync.nix
@@ -0,0 +1,116 @@
+{ lib, ... }:
+
+let
+  port = 8080;
+  # MD5 of "hunter2" - the form the kosync protocol puts on the wire.
+  passwordHash = "2ab96390c7dbe3439de74d0c9b0b1767";
+  document = "8bf28b7b1c1e51b4dcdd7f0f2f4bbdcb";
+in
+
+{
+  name = "crosspoint-sync";
+  meta.maintainers = with lib.maintainers; [ notthebee ];
+
+  nodes = {
+    machine = {
+      services.crosspoint-sync = {
+        enable = true;
+        settings.PORT = port;
+        environmentFiles = [
+          (builtins.toFile "crosspoint-sync.env" ''
+            TOKEN_ENC_KEY=0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef
+          '')
+        ];
+      };
+    };
+
+    private = {
+      services.crosspoint-sync = {
+        enable = true;
+        settings = {
+          PORT = port;
+          REGISTRATION_DISABLED = true;
+        };
+      };
+    };
+  };
+
+  testScript = ''
+    import json
+    import shlex
+
+    port = ${toString port}
+    auth = "-H 'x-auth-user: nixos' -H 'x-auth-key: ${passwordHash}'"
+
+
+    def post(node, path, body, flags=""):
+        return node.succeed(
+            f"curl -sS {flags} -X POST http://localhost:{port}{path}"
+            " -H 'content-type: application/json'"
+            f" -d {shlex.quote(json.dumps(body))}"
+        )
+
+
+    start_all()
+
+    for node in (machine, private):
+        node.wait_for_unit("crosspoint-sync.service")
+        node.wait_for_open_port(port)
+
+    with subtest("serves the health endpoint"):
+        health = json.loads(machine.succeed(f"curl -sSf http://localhost:{port}/healthz"))
+        assert health["status"] == "ok", health
+
+    with subtest("the secret from the environment file enables connectors"):
+        machine.wait_until_succeeds(
+            "journalctl -u crosspoint-sync.service | grep -F '\"connectors\":\"enabled\"'"
+        )
+
+    with subtest("registers an account and authenticates with it"):
+        created = json.loads(
+            post(machine, "/users/create", {"username": "nixos", "password": "${passwordHash}"}, "-f")
+        )
+        assert created["username"] == "nixos", created
+
+        authorized = json.loads(
+            machine.succeed(f"curl -sSf http://localhost:{port}/users/auth {auth}")
+        )
+        assert authorized["authorized"] == "OK", authorized
+
+    with subtest("stores and returns reading progress"):
+        machine.succeed(
+            f"curl -sSf -X PUT http://localhost:{port}/syncs/progress {auth}"
+            " -H 'content-type: application/json'"
+            f""" -d {shlex.quote(json.dumps({
+                "document": "${document}",
+                "progress": "/body/DocFragment[3]",
+                "percentage": 0.42,
+                "device": "nixos-test",
+                "device_id": "nixos-test-1",
+            }))}"""
+        )
+
+        progress = json.loads(
+            machine.succeed(f"curl -sSf http://localhost:{port}/syncs/progress/${document} {auth}")
+        )
+        assert progress["percentage"] == 0.42, progress
+        assert progress["progress"] == "/body/DocFragment[3]", progress
+        assert progress["device"] == "nixos-test", progress
+
+    with subtest("keeps its database across restarts"):
+        machine.succeed("test -f /var/lib/crosspoint-sync/crosspoint.db")
+        machine.systemctl("restart crosspoint-sync.service")
+        machine.wait_for_open_port(port)
+
+        progress = json.loads(
+            machine.succeed(f"curl -sSf http://localhost:{port}/syncs/progress/${document} {auth}")
+        )
+        assert progress["percentage"] == 0.42, progress
+
+    with subtest("honours REGISTRATION_DISABLED"):
+        refused = json.loads(
+            post(private, "/users/create", {"username": "nixos", "password": "${passwordHash}"})
+        )
+        assert refused["code"] == 2003, refused
+  '';
+}
diff --git a/pkgs/by-name/cr/crosspoint-sync/package.nix b/pkgs/by-name/cr/crosspoint-sync/package.nix
new file mode 100644
index 000000000000..97de8e91f4c8
--- /dev/null
+++ b/pkgs/by-name/cr/crosspoint-sync/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs_24,
+  nixosTests,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "crosspoint-sync";
+  version = "d35a853";
+
+  src = fetchFromGitHub {
+    owner = "crosspoint-reader";
+    repo = "crosspoint-sync";
+    rev = "d35a8531520eafa832574e8c860d1deedcb72e37";
+    hash = "sha256-iMDC2AGIGDowkL7RRSWFCSWEgekYxdPblq4Ve+36MME=";
+  };
+
+  npmDepsHash = "sha256-kn3etI5vqGfPs+tsIGpNYqWcVJ8je/zBaPiUJKbYQTg=";
+
+  # Upstream requires node:sqlite, which is only stable from Node 24 on.
+  nodejs = nodejs_24;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # dist/ is gitignored, so the default `npm pack` installer would ship the
+  # TypeScript sources without the compiled output. Install the layout the
+  # server expects instead: it resolves migrations/, assets/ and extension/
+  # relative to dist/, exactly as the upstream image lays them out.
+  installPhase = ''
+    runHook preInstall
+
+    npm prune --omit=dev --no-save $npmFlags "''${npmFlagsArray[@]}"
+    # Pruned dev dependencies leave their scope directories behind.
+    find node_modules -maxdepth 1 -type d -empty -delete
+
+    mkdir -p $out/lib/crosspoint-sync
+    cp -r dist migrations assets extension node_modules package.json $out/lib/crosspoint-sync/
+
+    makeWrapper ${lib.getExe nodejs_24} $out/bin/crosspoint-sync \
+      --add-flags $out/lib/crosspoint-sync/dist/index.js \
+      --set-default NODE_ENV production
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) crosspoint-sync; };
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+  };
+
+  meta = {
+    description = "KOSync-compatible sync server for CrossPoint/CrossInk and KOReader e-readers";
+    longDescription = ''
+      A self-hostable sync server for CrossPoint / CrossInk e-readers and any
+      KOReader device. It speaks the stock kosync protocol, stores reading
+      progress per device, and additionally syncs bookmarks, clippings and
+      reading statistics. Optional connectors push reading state to external
+      services such as Hardcover, Micro.blog, Audiobookshelf and Readwise.
+    '';
+    homepage = "https://github.com/crosspoint-reader/crosspoint-sync";
+    license = lib.licenses.mit;
+    mainProgram = "crosspoint-sync";
+    maintainers = with lib.maintainers; [ notthebee ];
+  };
+})
