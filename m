From: "Weathercold" <weathercold.scr@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: add modular service and test
Date: Sat, 24 Oct 2026 08:20:15 +0000
Message-ID: <578206.patch.2d4ec57bbf27@nixpkgs.nixlore.dev>
In-Reply-To: <578206@nixpkgs.nixlore.dev>
References: <578206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578206/commits/2d4ec57bbf27e78d77dcd3f93879cc7d338381f5
X-GitHub-Login: Weathercold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../misc/documentation/modular-services.nix   |   1 +
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/vllm-modular.nix                  |  66 +++++++
 pkgs/by-name/vl/vllm/package.nix              |  13 +-
 pkgs/by-name/vl/vllm/service.nix              | 179 ++++++++++++++++++
 6 files changed, 261 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/vllm-modular.nix
 create mode 100644 pkgs/by-name/vl/vllm/service.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3d4ebebccdc4..5a941295bbb1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -62,6 +62,8 @@
 
 - [RomM](https://romm.app/), a self-hosted ROM manager and player. Available as [services.romm](#opt-services.romm.enable).
 
+- [vLLM](https://vllm.ai), a high-performance AI inference engine. Available as a modular service at pkgs.vllm.services.default.
+
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
 
 - [Renderdoc](https://renderdoc.org/), a graphics debugger for Vulkan, D3D11, D3D12, OpenGL, and OpenGL ES. Available as [programs.renderdoc](#opt-programs.renderdoc.enable).
diff --git a/nixos/modules/misc/documentation/modular-services.nix b/nixos/modules/misc/documentation/modular-services.nix
index 639e11ab6292..4971ce701401 100644
--- a/nixos/modules/misc/documentation/modular-services.nix
+++ b/nixos/modules/misc/documentation/modular-services.nix
@@ -29,6 +29,7 @@ let
       "<imports = [ pkgs.php.services.default ]>" = fakeSubmodule pkgs.php.services.default;
       "<imports = [ pkgs.snid.services.default ]>" = fakeSubmodule pkgs.snid.services.default;
       "<imports = [ pkgs.trailbase.services.default ]>" = fakeSubmodule pkgs.trailbase.services.default;
+      "<imports = [ pkgs.vllm.services.default ]>" = fakeSubmodule pkgs.vllm.services.default;
     };
   };
 in
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 38c82878339c..57dcf4915e9e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2008,6 +2008,7 @@ in
     _module.args.package = pkgsLinux.vinyl-cache_9;
   };
   virtualbox = handleTestOn [ "x86_64-linux" ] ./virtualbox.nix { };
+  vllm-modular = runTest ./vllm-modular.nix;
   vm-variant = handleTest ./vm-variant.nix { };
   vnstat = runTest ./vnstat.nix;
   vscode-remote-ssh = handleTestOn [ "x86_64-linux" ] ./vscode-remote-ssh.nix { };
diff --git a/nixos/tests/vllm-modular.nix b/nixos/tests/vllm-modular.nix
new file mode 100644
index 000000000000..9f534d2fe201
--- /dev/null
+++ b/nixos/tests/vllm-modular.nix
@@ -0,0 +1,66 @@
+{ lib, ... }:
+let
+  # vLLM is marked as broken, and testing it requires downloading model
+  fakeVllm =
+    pkgs:
+    pkgs.writeShellApplication {
+      name = "vllm";
+      text = "exit 0";
+    };
+in
+{
+  _class = "nixosTest";
+
+  name = "vllm-modular";
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      system.services.vllm = {
+        imports = [ pkgs.vllm.services.default ];
+        vllm = {
+          package = lib.mkForce (fakeVllm pkgs);
+          settings = {
+            listen = "127.0.0.1";
+            port = 8080;
+          };
+        };
+      };
+
+      networking.firewall.allowedTCPPorts = [ 8080 ];
+    };
+
+  nodes.noSettings =
+    { pkgs, ... }:
+    {
+      system.services.vllm = {
+        imports = [ pkgs.vllm.services.default ];
+        vllm = {
+          package = lib.mkForce (fakeVllm pkgs);
+          settings = null;
+        };
+      };
+    };
+
+  testScript = ''
+    start_all()
+
+    machine.wait_for_unit("multi-user.target")
+    noSettings.wait_for_unit("multi-user.target")
+
+    # Test config
+    machine.succeed("test -f /etc/system-services/vllm/config.yaml")
+    machine.succeed("grep -q '\"host\":\"127.0.0.1\"' /etc/system-services/vllm/config.yaml")
+    machine.succeed("grep -q '\"port\":8080' /etc/system-services/vllm/config.yaml")
+
+    # Test command flags
+    machine.succeed("systemctl cat vllm.service | grep -F -- '--config'")
+    machine.succeed("systemctl cat vllm.service | grep -F -- '/etc/system-services/vllm/config.yaml'")
+
+    # Test absence of config nad command flags when settings = null
+    noSettings.fail("test -e /etc/system-services/vllm/config.yaml")
+    noSettings.fail("systemctl cat vllm.service | grep -F -- '--config'")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ weathercold ];
+}
diff --git a/pkgs/by-name/vl/vllm/package.nix b/pkgs/by-name/vl/vllm/package.nix
index 8c0df0ff4473..391e7056fcf3 100644
--- a/pkgs/by-name/vl/vllm/package.nix
+++ b/pkgs/by-name/vl/vllm/package.nix
@@ -1 +1,12 @@
-{ python313Packages }: with python313Packages; toPythonApplication vllm
+{ lib, python313Packages }:
+with python313Packages;
+(toPythonApplication vllm).overrideAttrs (
+  finalAttrs: prevAttrs: {
+    passthru = prevAttrs.passthru or { } // {
+      services.default = {
+        imports = [ (lib.modules.importApply ./service.nix { }) ];
+        vllm.package = finalAttrs.finalPackage;
+      };
+    };
+  }
+)
diff --git a/pkgs/by-name/vl/vllm/service.nix b/pkgs/by-name/vl/vllm/service.nix
new file mode 100644
index 000000000000..5ea2a1b721f5
--- /dev/null
+++ b/pkgs/by-name/vl/vllm/service.nix
@@ -0,0 +1,179 @@
+# Non-module dependencies (`importApply`)
+{ }:
+
+# Service module
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (builtins) toJSON;
+  inherit (lib)
+    maintainers
+    types
+    mkOption
+    mkIf
+    optionalAttrs
+    getExe'
+    ;
+  cfg = config.vllm;
+in
+{
+  _class = "service";
+
+  options.vllm = {
+    package = mkOption {
+      type = types.package;
+      description = "Package to use for vLLM.";
+      defaultText = "The vLLM package that provided this module.";
+    };
+
+    settings = mkOption {
+      type =
+        with types;
+        nullOr (submodule {
+          freeformType = attrs;
+          options = {
+            host = mkOption {
+              type = singleLineStr;
+              default = "127.0.0.1";
+              example = "0.0.0.0";
+              description = "IP address on which the server should listen on.";
+            };
+            port = mkOption {
+              type = port;
+              default = 8000;
+              example = 8080;
+              description = "Port on which the server should listen on.";
+            };
+          };
+        });
+      default = null;
+      example = {
+        host = "0.0.0.0";
+        port = 8080;
+        enable-sleep-mode = true;
+        model = "Foo/Bar";
+        max-model-len = "252k";
+        override-generation-config = {
+          temperature = 0.6;
+          top_k = 20;
+          top_p = 0.95;
+        };
+        enable-auto-tool-choice = true;
+        tool-call-parser = "bar";
+        reasoning-parser = "baz";
+        speculative-config = {
+          method = "mtp";
+          num_speculative_tokens = 3;
+        };
+      };
+      description = ''
+        Settings passed to vLLM as a YAML config file.
+
+        See <https://docs.vllm.ai/en/latest/cli/serve> for the full list of options.
+      '';
+    };
+
+    dataDir = mkOption {
+      type = types.path;
+      default = "/var/lib/vllm";
+      description = ''
+        Directory holding the vLLM state.
+
+        When set to `/var/lib/vllm`, it is created by the unit's `StateDirectory`.
+        Otherwise, you have to create the directory yourself, e.g. via systemd-tmpfiles.
+      '';
+    };
+
+    cacheDir = mkOption {
+      type = types.path;
+      default = "/var/cache/vllm";
+      description = ''
+        Directory holding the cache of torchinductor and triton because their
+        cache directories must be mounted without noexec.
+
+        When set to `/var/cache/vllm`, it is created by the unit's `CacheDirectory`.
+        Otherwise, you have to create the directory yourself, e.g. via systemd-tmpfiles.
+      '';
+    };
+  };
+
+  config = {
+    process = {
+      argv = [
+        (getExe' cfg.package "vllm") # Handle python env as package
+        "serve"
+      ];
+      flags."--config" = mkIf (cfg.settings != null) config.configData."config.yaml".path;
+    };
+    # YAML 1.2 is a superset of JSON
+    configData."config.yaml" = {
+      enable = cfg.settings != null;
+      text = toJSON cfg.settings;
+    };
+  }
+  // optionalAttrs (options ? systemd) {
+    systemd.service = {
+      description = "vLLM HTTP server";
+      wants = [ "network.target" ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      # Many libraries like huggingface and AITER expect HOME to be available.
+      # It's infeasible to set specific path variables for all of them
+      environment = {
+        HOME = cfg.dataDir;
+        TORCHINDUCTOR_CACHE_DIR = "${cfg.cacheDir}/torchinductor";
+        TRITON_CACHE_DIR = "${cfg.cacheDir}/triton";
+      };
+
+      serviceConfig = {
+        Restart = "on-failure";
+        RestartSec = 300;
+
+        DynamicUser = true;
+        CacheDirectory = mkIf (cfg.cacheDir == "/var/cache/vllm") "vllm";
+        StateDirectory = mkIf (cfg.dataDir == "/var/lib/vllm") "vllm";
+
+        # Most hardening settings copied verbatim from llama-cpp, except:
+        # - ProcSubset must be "all" to fix missing /proc/meminfo
+        # - RestrictAddressFamilies must be unset to fix no address family support
+        AmbientCapabilities = [ "" ];
+        CapabilityBoundingSet = [ "" ];
+        # Fix torchinductor and triton cache dirs being noexec
+        ExecPaths = [ cfg.cacheDir ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = false;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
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
+
+  meta.maintainers = with maintainers; [ weathercold ];
+}
