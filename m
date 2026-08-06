From: "mr-kitten25565" <albert.novakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/llama-swap: add declarative backends.llama-cpp option
Date: Thu, 06 Aug 2026 18:01:08 +0000
Message-ID: <549947.patch.311f6368b005@nixpkgs.nixlore.dev>
In-Reply-To: <549947@nixpkgs.nixlore.dev>
References: <549947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549947/commits/311f6368b005cb52df38b60e7ba58404738261ee
X-GitHub-Login: mr-kitten25565
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `services.llama-swap.backends.llama-cpp`, a declarative way to
define llama-swap models whose `cmd` is generated from llama-server
CLI flags instead of being written by hand.

* `settings`: freeform attrset of llama-server long-form flags
  (without dashes). Backend-level values act as defaults for all
  models; per-model `settings` override them.
* `swapSettings`: llama-swap model keys (`ttl`, `aliases`, `env`, …).
* `package` (default `pkgs.llama-cpp`) and `extraFlags` escape hatch.

Generated models are merged into `settings.models`, so hand-written
`cmd` entries and declarative backends can be used together.
Assertions guard the reserved `cmd`, `port` and `host` keys, since
llama-swap injects `--port ''${PORT}` on the generated command.

Option structure aligns with the llama-cpp module after #528626.
Extends the NixOS test to cover inherited settings, per-model
overrides, and `swapSettings.aliases`.
---
 .../services/networking/llama-swap.nix        | 247 +++++++++++++++++-
 nixos/tests/web-servers/llama-swap.nix        |  52 +++-
 2 files changed, 289 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index b68c1b650c93..ab0bc75374b1 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -7,7 +7,106 @@
 let
   cfg = config.services.llama-swap;
   settingsFormat = pkgs.formats.yaml { };
-  configFile = settingsFormat.generate "config.yaml" cfg.settings;
+
+  settingsValueType = lib.types.oneOf [
+    lib.types.bool
+    lib.types.int
+    lib.types.float
+    lib.types.str
+    lib.types.path
+  ];
+
+  # Convert a settings attrset to llama-server CLI arguments.
+  # Uses lib.cli.toCommandLine with explicitBool = false so:
+  #   true  → --flag
+  #   false → (omitted)
+  # This matches llama-server's convention where negation is done via
+  # --no-flag (e.g. settings."no-webui" = true → --no-webui).
+  settingsToFlags =
+    settings:
+    lib.cli.toCommandLine (optionName: {
+      option = "--${optionName}";
+      sep = null;
+      explicitBool = false;
+    }) settings;
+
+  # This is extracted here so it can be reused when setting global and model specific settings
+  sharedOptions = {
+    package = lib.mkOption {
+      type = lib.types.package;
+      defaultText = lib.literalExpression "pkgs.llama-cpp";
+      description = ''
+        The llama-cpp package to use.
+      '';
+    };
+
+    extraFlags = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "--verbose" ];
+      description = ''
+        Extra `llama-server` CLI flags appended after the generated
+        arguments. Escape hatch for flags that should not live in
+        {option}`settings`.
+      '';
+    };
+
+    swapSettings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+      };
+      default = { };
+      example = {
+        ttl = 300;
+        aliases = [ "llama-fallback" ];
+        env = [ "CUDA_VISIBLE_DEVICES=0" ];
+      };
+      description = ''
+        Extra llama-swap model keys (`ttl`, `aliases`, `env`, `description`,
+        `filters`, `metadata`, `concurrencyLimit`, …). Merged into
+        {option}`settings.models.<name>`.
+
+        `cmd` is generated and cannot be set here.
+      '';
+    };
+  };
+
+  # This freeform `settings` option is used when setting global and model specific settings.
+  # Keys are llama-server long-form CLI flag names (without leading dashes).
+  settingsOption =
+    description:
+    lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = lib.types.attrsOf (lib.types.nullOr settingsValueType);
+      };
+      default = { };
+      inherit description;
+    };
+
+  generatedModels = lib.mapAttrs (
+    _: modelCfg:
+    let
+      # Merge backend-level and model-level settings. Model-level values
+      # (normal priority 1000) win over backend-level mkDefault (1200).
+      mergedSettings = cfg.backends.llama-cpp.settings // modelCfg.settings;
+      args =
+        settingsToFlags mergedSettings
+        ++ [
+          "--port"
+          "\${PORT}"
+        ]
+        ++ modelCfg.extraFlags;
+    in
+    cfg.backends.llama-cpp.swapSettings
+    // modelCfg.swapSettings
+    // {
+      cmd = "${lib.getExe' modelCfg.package "llama-server"} ${lib.escapeShellArgs args}";
+    }
+  ) cfg.backends.llama-cpp.models;
+
+  configFile = settingsFormat.generate "config.yaml" (
+    lib.recursiveUpdate cfg.settings { models = (cfg.settings.models or { }) // generatedModels; }
+  );
 in
 {
   options.services.llama-swap = {
@@ -81,21 +180,117 @@ in
           healthCheckTimeout = 60;
           models = {
             "some-model" = {
-              cmd = "''${llama-server} --port ''${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0 --no-webui";
+              cmd = "''${llama-server} --port ''${PORT} -m /var/lib/llama-cpp/models/some-model.gguf -ngl 0";
               aliases = [
                 "the-best"
               ];
             };
-            "other-model" = {
-              proxy = "http://127.0.0.1:5555";
-              cmd = "''${llama-server} --port 5555 -m /var/lib/llama-cpp/models/other-model.gguf -ngl 0 -c 4096 -np 4 --no-webui";
-              concurrencyLimit = 4;
-            };
           };
         };
       '';
+      default = { };
+    };
+
+    backends.llama-cpp = lib.mkOption {
+      description = ''
+        Declarative llama.cpp backend configuration.
+
+        {option}`settings` is a freeform attrset of llama-server CLI flags
+        (without leading dashes). Backend-level values become defaults for all
+        models; per-model {option}`models.<name>.settings` override them.
+
+        Each model is launched as:
+
+        `llama-server <flags from settings> --port ''${PORT}`
+
+        so llama-swap can inject the listen port. Do not set `port` or `host`
+        in {option}`settings` — they are reserved.
+
+        Generated models are merged into {option}`settings.models`, so raw
+        `cmd` entries and declarative backends can be used together.
+
+        Use {option}`swapSettings` for llama-swap model-level options like
+        `ttl`, `aliases`, `env`, etc.
+      '';
+      example = lib.literalExpression ''
+        {
+          # Backend-level defaults
+          settings = {
+            "n-gpu-layers" = 99;
+            "threads" = 4;
+          };
+
+          swapSettings.ttl = 300;
+
+          models = {
+            qwen = {
+              settings = {
+                model = "./models/qwen3.gguf";
+                "ctx-size" = 32768;
+              };
+            };
+            llama = {
+              settings.model = "./models/llama3.gguf";
+              # inherits n-gpu-layers and threads from above
+              swapSettings.aliases = [ "llama-fallback" ];
+            };
+          };
+        }
+      '';
+      type = lib.types.submodule (
+        { config, ... }:
+        let
+          # Push global settings into each model at mkDefault priority
+          # Explicit per-model assignments win.
+          backendNixDefaults = {
+            package = lib.mkDefault config.package;
+            extraFlags = lib.mkDefault config.extraFlags;
+          };
+        in
+        {
+          options = sharedOptions // {
+            settings = settingsOption ''
+              Global llama-server CLI flags. Keys are long-form flag
+              names without dashes. These become defaults for all
+              models.
+
+              Bool values map to flags: `true` → `--flag`, `false` →
+              (omitted). Use negated flag names for `--no-...` flags
+              (e.g. `no-webui = true;` → `--no-webui`).
+            '';
+
+            models = lib.mkOption {
+              default = { };
+              description = ''
+                Individual model definitions. Each attribute becomes a
+                llama-swap model whose `cmd` is generated from
+                {option}`settings`.
+              '';
+              type = lib.types.attrsOf (
+                lib.types.submodule {
+                  options = sharedOptions // {
+                    settings = settingsOption ''
+                      Per-model llama-server CLI flags. Overrides
+                      {option}`backends.llama-cpp.settings`.
+                    '';
+                  };
+
+                  config = backendNixDefaults;
+                }
+              );
+            };
+          };
+
+          # Backend-level defaults
+          config = {
+            package = lib.mkDefault pkgs.llama-cpp;
+          };
+        }
+      );
+      default = { };
     };
   };
+
   config = lib.mkIf cfg.enable {
     assertions = [
       {
@@ -106,7 +301,38 @@ in
         assertion = cfg.tls.enable -> cfg.tls.keyFile != null;
         message = "Please provide a private key to use for TLS encryption.";
       }
-    ];
+      {
+        assertion = !(cfg.backends.llama-cpp.swapSettings ? cmd);
+        message = ''
+          services.llama-swap.backends.llama-cpp.swapSettings.cmd is reserved;
+          the command is generated from settings.
+        '';
+      }
+      {
+        assertion = !(cfg.backends.llama-cpp.settings ? port || cfg.backends.llama-cpp.settings ? host);
+        message = ''
+          services.llama-swap.backends.llama-cpp.settings must not set 'port' or 'host'.
+          llama-swap injects --port ''${PORT} on the generated command.
+        '';
+      }
+    ]
+    ++ lib.mapAttrsToList (name: modelCfg: {
+      assertion = !(modelCfg.swapSettings ? cmd);
+      message = ''
+        services.llama-swap.backends.llama-cpp.models.${name}.swapSettings.cmd
+        is reserved; the command is generated from settings. Use
+        services.llama-swap.settings.models.${name}.cmd for a fully hand-written
+        backend instead.
+      '';
+    }) cfg.backends.llama-cpp.models
+    ++ lib.mapAttrsToList (name: modelCfg: {
+      assertion = !(modelCfg.settings ? port || modelCfg.settings ? host);
+      message = ''
+        services.llama-swap.backends.llama-cpp.models.${name}.settings must not
+        set 'port' or 'host'. llama-swap injects --port ''${PORT} on the
+        generated command.
+      '';
+    }) cfg.backends.llama-cpp.models;
 
     systemd.services.llama-swap = {
       description = "Model swapping for LLaMA C++ Server (or any local OpenAPI compatible server)";
@@ -176,7 +402,10 @@ in
         WorkingDirectory = "/tmp";
       };
     };
-    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.port ]; };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
   };
 
   meta.maintainers = with lib.maintainers; [
diff --git a/nixos/tests/web-servers/llama-swap.nix b/nixos/tests/web-servers/llama-swap.nix
index 1e80f6ab233c..2de016890053 100644
--- a/nixos/tests/web-servers/llama-swap.nix
+++ b/nixos/tests/web-servers/llama-swap.nix
@@ -91,6 +91,34 @@ let
                           cmd = "${llama-server} --port 5802 -m ${smollm2-135m} --alias smollm2-group-2 --no-webui --temp 0.2 --top-k 9 -c 1024";
                         };
                       };
+                      # Declarative backend test: proving settings.models and backends
+                      # merge, and that inheritance + override work.
+                      backends.llama-cpp = {
+                        # Backend-level defaults inherited by all models
+                        settings = {
+                          temp = 0.2;
+                          "top-k" = 9;
+                        };
+
+                        models = {
+                          "smollm2-declarative" = {
+                            settings = {
+                              model = smollm2-135m;
+                              "ctx-size" = 1024;
+                            };
+                            swapSettings.aliases = [ "smollm2-decl-alias" ];
+                          };
+                          # This model overrides the inherited temp and uses the
+                          # default ctx-size.
+                          "smollm2-declarative-override" = {
+                            settings = {
+                              model = smollm2-135m;
+                              temp = 0.5;
+                            };
+                          };
+                        };
+                      };
+
                       groups = {
                         "standalone" = {
                           swap = true;
@@ -144,7 +172,7 @@ let
           ''
           + lib.optionalString withUI ''
             with subtest('check is serving ui'):
-              machine.succeed('curl --fail http:/localhost:8080/ui/')
+              machine.succeed('curl --fail http://localhost:8080/ui/')
 
           ''
           + ''
@@ -155,6 +183,28 @@ let
           ''
           + lib.optionalString useSmollm2-135m ''
             # extended tests using SmolLM2
+            with subtest('check declarative backends are registered'):
+              models = get_json('/v1/models')
+              model_ids = [m['id'] for m in models['data']]
+              assert 'smollm2-declarative' in model_ids, f'declarative backend not in models: {model_ids}'
+              assert 'smollm2-declarative-override' in model_ids, f'declarative override backend not in models: {model_ids}'
+
+            with subtest('check declarative backend alias'):
+              models = get_json('/v1/models')
+              model_ids = [m['id'] for m in models['data']]
+              assert 'smollm2-decl-alias' in model_ids, f'declarative alias not in models: {model_ids}'
+
+            with subtest('check declarative settings are applied to generated cmd'):
+              exec_start = machine.succeed('systemctl show llama-swap -p ExecStart --value')
+              config_path = exec_start.split('--config=')[1].split()[0]
+              config = machine.succeed(f'cat {config_path}')
+              # inherited backend defaults: temp 0.2 and top-k 9, plus ctx-size 1024
+              assert '--temp 0.2' in config, f'inherited temp not in generated cmd: {config}'
+              assert '--top-k 9' in config, f'inherited top-k not in generated cmd: {config}'
+              assert '--ctx-size 1024' in config, f'ctx-size not in generated cmd: {config}'
+              # model-level override wins over the inherited temp
+              assert '--temp 0.5' in config, f'overridden temp not in generated cmd: {config}'
+
             with subtest('check `/running` for preloaded smollm2'):
               machine.wait_until_succeeds('curl --silent --fail http://localhost:8080/running | grep "smollm2"')
               running_response = get_json('/running')
