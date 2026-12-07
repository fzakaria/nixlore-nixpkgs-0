From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp.services.default: init
Date: Mon, 07 Dec 2026 06:18:28 +0000
Message-ID: <598624.patch.3b7977c2d879@nixpkgs.nixlore.dev>
In-Reply-To: <598624@nixpkgs.nixlore.dev>
References: <598624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598624/commits/3b7977c2d8791d53dddfd405ef5a4ecb462fa688
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../misc/documentation/modular-services.nix   |   1 +
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/llama-cpp-modular.nix             |  81 ++++++++++
 pkgs/by-name/ll/llama-cpp/package.nix         |  10 +-
 pkgs/by-name/ll/llama-cpp/service.nix         | 153 ++++++++++++++++++
 5 files changed, 245 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/llama-cpp-modular.nix
 create mode 100644 pkgs/by-name/ll/llama-cpp/service.nix

diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 639e11ab6292..397aa5960557 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -26,6 +26,7 @@ let
       "<imports = [ pkgs.ghostunnel.services.default ]>" = fakeSubmodule pkgs.ghostunnel.services.default;
       "<imports = [ pkgs.git-pages.services.default ]>" = fakeSubmodule pkgs.git-pages.services.default;
       "<imports = [ pkgs.ktls-utils.services.default ]>" = fakeSubmodule pkgs.ktls-utils.services.default;
+      "<imports = [ pkgs.llama-cpp.services.default ]>" = fakeSubmodule pkgs.llama-cpp.services.default;
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
       "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
       "<imports = [ pkgs.trailbase.services.default ]>" = fakeSubmodule pkgs.trailbase.services.default;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index bc3348b0be30..4b9ed0215f99 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1064,6 +1064,7 @@ in
   lix = runTest ./lix.nix;
   lk-jwt-service = runTest ./matrix/lk-jwt-service.nix;
   llama-cpp = runTest ./llama-cpp.nix;
+  llama-cpp-modular = runTest ./llama-cpp-modular.nix;
   llama-swap = import ./web-servers/llama-swap.nix {
     inherit pkgs runTest;
   };
diff --git a/nixos/tests/llama-cpp-modular.nix b/nixos/tests/llama-cpp-modular.nix
new file mode 100644
index 000000000000..c974aa349a58
--- /dev/null
+++ b/nixos/tests/llama-cpp-modular.nix
@@ -0,0 +1,81 @@
+{ lib, ... }:
+{
+  _class = "nixosTest";
+
+  name = "llama-cpp-modular";
+  meta.maintainers = with lib.maintainers; [ randomizedcoder ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      instance = settings: {
+        imports = [ pkgs.llama-cpp.services.default ];
+        llama-cpp.settings = {
+          model = pkgs.fetchurl {
+            url = "https://huggingface.co/ggml-org/models-moved/resolve/499bc8821c6b12b4e53c5bffcb21ec206f212d81/tinyllamas/stories260K.gguf";
+            hash = "sha256-Jwy6G9UQn0LQM1D2BAYCRWBGTbFzwOOH2R8EJtO9JW0=";
+          };
+          threads = 1;
+        }
+        // settings;
+      };
+    in
+    {
+      system.services = {
+        llama-one = instance {
+          port = 8081;
+          alias = "model-one";
+          temp = 0.25;
+        };
+        llama-two = instance {
+          port = 8082;
+          alias = "model-two";
+          temp = 0.75;
+        };
+      };
+    };
+
+  testScript = ''
+    import json
+
+    instances = [
+        ("llama-one", 8081, "model-one", 0.25),
+        ("llama-two", 8082, "model-two", 0.75),
+    ]
+
+
+    def get(port: int, path: str, args: str = ""):
+        return json.loads(
+            machine.succeed(f"curl --fail --silent {args} http://localhost:{port}{path}")
+        )
+
+
+    def complete(port: int) -> int:
+        body = json.dumps({"prompt": "Once upon a time", "n_predict": 8})
+        return get(port, "/completion", f"--json '{body}'")["tokens_predicted"]
+
+
+    for unit, port, alias, temp in instances:
+        machine.wait_for_unit(unit)
+        machine.wait_until_succeeds(f"curl --fail http://localhost:{port}/health")
+
+        with subtest(f"{unit} uses its own settings"):
+            t.assertEqual(get(port, "/v1/models")["data"][0]["id"], alias)
+            params = get(port, "/props")["default_generation_settings"]["params"]
+            t.assertAlmostEqual(params["temperature"], temp)
+
+        with subtest(f"{unit} has its own state and cache"):
+            pid = machine.succeed(f"systemctl show --property MainPID --value {unit}").strip()
+            environ = machine.succeed(f"tr '\\0' '\\n' < /proc/{pid}/environ").splitlines()
+            t.assertIn(f"STATE_DIRECTORY=/var/lib/{unit}", environ)
+            t.assertIn(f"LLAMA_CACHE=/var/cache/{unit}", environ)
+
+        with subtest(f"{unit} generates text"):
+            t.assertEqual(complete(port), 8)
+
+    with subtest("one instance keeps running when the other stops"):
+        machine.systemctl("stop llama-one")
+        machine.wait_for_closed_port(8081)
+        t.assertEqual(complete(8082), 8)
+  '';
+}
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index d6c224f821ea..5fa919dcf694 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -273,7 +273,15 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.updateScript = ./update.sh;
-  passthru.tests.nixos = nixosTests.llama-cpp;
+  passthru.tests = {
+    nixos = nixosTests.llama-cpp;
+    modular-service = nixosTests.llama-cpp-modular;
+  };
+
+  passthru.services.default = {
+    imports = [ (lib.modules.importApply ./service.nix { }) ];
+    llama-cpp.package = finalAttrs.finalPackage;
+  };
 
   meta = {
     description =
diff --git a/pkgs/by-name/ll/llama-cpp/service.nix b/pkgs/by-name/ll/llama-cpp/service.nix
new file mode 100644
index 000000000000..375354778714
--- /dev/null
+++ b/pkgs/by-name/ll/llama-cpp/service.nix
@@ -0,0 +1,153 @@
+# Non-module dependencies (`importApply`)
+{ }:
+
+# Service module
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+let
+  cfg = config.llama-cpp;
+in
+{
+  # https://nixos.org/manual/nixos/unstable/#modular-services
+  _class = "service";
+
+  meta.maintainers = with lib.maintainers; [ randomizedcoder ];
+
+  options.llama-cpp = {
+    package = lib.mkOption {
+      type = lib.types.package;
+      defaultText = lib.literalMD "The package that provided this module.";
+      description = "The llama-cpp package to use.";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = with lib.types; attrsOf anything;
+
+        options = {
+          host = lib.mkOption {
+            type = lib.types.str;
+            default = "127.0.0.1";
+            example = "0.0.0.0";
+            description = "IP address on which the server should listen.";
+          };
+
+          port = lib.mkOption {
+            type = lib.types.port;
+            default = 8080;
+            description = ''
+              Port on which the server should listen. Each instance needs its
+              own port.
+            '';
+          };
+        };
+      };
+      default = { };
+      example = {
+        port = 8081;
+        model = "/mnt/llms/model.gguf";
+        ctx-size = 32768;
+        temp = 0.6;
+        flash-attn = "on";
+      };
+      description = ''
+        Command-line arguments for `llama-server`.
+
+        See <https://github.com/ggml-org/llama.cpp/blob/master/tools/server/README.md>
+        for the full list of options.
+
+        ::: {.note}
+        To load models on demand, or to choose a GPU for each model, a single
+        instance in router mode is usually enough: leave `model` unset and use
+        `models-dir` or `models-preset`. Use several instances to give each its
+        own package, resource limits, or start and stop control.
+        :::
+      '';
+    };
+  };
+
+  config = {
+    process.argv = [
+      (lib.getExe' cfg.package "llama-server")
+    ];
+
+    process.flagFormat = name: {
+      option =
+        if lib.hasPrefix "-" name then
+          name
+        else if lib.stringLength name > 1 then
+          "--${name}"
+        else
+          "-${name}";
+      sep = null;
+      explicitBool = false;
+    };
+
+    # A list repeats the flag. Floats are not a valid `process.flags` type.
+    process.flags = lib.concatLists (
+      lib.mapAttrsToList (
+        name: values:
+        map (value: { ${name} = if lib.isFloat value then toString value else value; }) (lib.toList values)
+      ) cfg.settings
+    );
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    # Keep in sync with nixos/modules/services/misc/llama-cpp.nix
+    systemd.service = {
+      description = "llama.cpp HTTP server";
+      after = [ "network.target" ];
+
+      environment.LLAMA_CACHE = "%C/%N";
+
+      serviceConfig = {
+        Restart = "on-failure";
+        RestartSec = 300;
+
+        # %N is the unit name, so that instances do not share state.
+        DynamicUser = true;
+        StateDirectory = "%N";
+        CacheDirectory = "%N";
+        WorkingDirectory = "%S/%N";
+
+        AmbientCapabilities = [ "" ];
+        CapabilityBoundingSet = [ "" ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = false; # Required for GPU support.
+        PrivateMounts = true;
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
+        SystemCallArchitectures = "native";
+        SystemCallErrorNumber = "EPERM";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+      };
+    };
+  };
+}
