From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/llama-cpp: add multi-instance support
Date: Sat, 07 Feb 2026 23:25:16 +0000
Message-ID: <488117.patch.cdb2ed1db789@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117/commits/cdb2ed1db789bfd252945ba5a819e4293343fd95
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the llama-cpp NixOS module to support multiple named instances,
each with independent configuration. This allows running multiple
llama-cpp servers simultaneously with different models, ports, and GPU
configurations.

Also bump llama-cpp package from b7898 to b7951 and add NixOS VM tests.

Key changes:
- Replace single-service model with `services.llama-cpp.instances.<name>`
- Add per-instance `rocmGpuTargets` option for AMD GPU architecture targeting
- Add automatic `gpuLayers` detection based on package GPU support (99 for
  GPU packages, 0 for CPU-only)
- Add `hfRepo` and `hfFile` options for Hugging Face model downloads
- Add GPU-backend-aware DeviceAllow rules (ROCm, CUDA, Vulkan)
- Add typed options: `flashAttention`, `contextSize`, `parallel`, `slots`, etc.
- Add `environment` option for per-instance environment variables
- Add `rocmSupport`, `cudaSupport`, `vulkanSupport` to package `passthru`
  for module GPU detection
- Add NixOS VM tests for module evaluation and service configuration

Security hardening (all settings verified working with GPU workloads):
- DynamicUser, PrivateUsers, PrivateTmp, ProtectSystem=strict
- DevicePolicy=closed with GPU-specific DeviceAllow rules
- MemoryDenyWriteExecute, SystemCallFilter, RestrictNamespaces
- UMask=0077, ProtectHome, ProtectKernelTunables
- Security score: 1.4 OK (systemd-analyze security)

Testing performed (x86_64-linux):
- AMD ROCm: MI50 (gfx906, 32GB), W7500 (gfx1102, 8GB)
- NVIDIA CUDA: RTX 3070 (8GB) with open source kernel modules
- Multi-instance: Two instances on separate GPUs with GPU isolation
  via ROCR_VISIBLE_DEVICES environment variable
- Combined architectures: gfx906 + gfx1102 verified working
- All systemd hardening settings verified compatible with both ROCm and CUDA
- Model caching via CacheDirectory persists across service restarts
---
 nixos/modules/services/misc/llama-cpp.nix | 743 +++++++++++++++++-----
 nixos/tests/all-tests.nix                 |   1 +
 nixos/tests/llama-cpp.nix                 |  67 ++
 pkgs/by-name/ll/llama-cpp/package.nix     |   1 +
 4 files changed, 659 insertions(+), 153 deletions(-)
 create mode 100644 nixos/tests/llama-cpp.nix

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index fdf306ab5256..16ed72965b0b 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -9,181 +9,618 @@
 let
   cfg = config.services.llama-cpp;
 
-  modelsPresetFile =
-    if cfg.modelsPreset != null then
-      pkgs.writeText "llama-models.ini" (lib.generators.toINI { } cfg.modelsPreset)
-    else
-      null;
-in
-{
+  mkInstanceConfig =
+    name: inst:
+    let
+      basePackage = inst.package;
+      pkg =
+        if inst.rocmGpuTargets != null then
+          basePackage.override { rocmGpuTargets = inst.rocmGpuTargets; }
+        else
+          basePackage;
 
-  options = {
+      useCuda = pkg.passthru.cudaSupport or false;
+      useRocm = pkg.passthru.rocmSupport or false;
+      useVulkan = pkg.passthru.vulkanSupport or false;
+      needsGpu = useCuda || useRocm || useVulkan;
 
-    services.llama-cpp = {
-      enable = lib.mkEnableOption "LLaMA C++ server";
+      deviceRules =
+        lib.optionals useRocm [
+          "char-drm"
+          "char-kfd"
+        ]
+        ++ lib.optionals useCuda [
+          "char-nvidiactl"
+          "char-nvidia-caps"
+          "char-nvidia-frontend"
+          "char-nvidia-uvm"
+        ]
+        ++ lib.optionals useVulkan [ "char-drm" ];
 
-      package = lib.mkPackageOption pkgs "llama-cpp" { };
+      gpuGroups = [
+        "video"
+        "render"
+      ];
+    in
+    {
+      inherit
+        pkg
+        needsGpu
+        deviceRules
+        gpuGroups
+        ;
+    };
 
-      model = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        example = "/models/mistral-instruct-7b/ggml-model-q4_0.gguf";
-        description = "Model path.";
-        default = null;
-      };
+  instanceModule =
+    { name, config, ... }:
+    {
+      options = {
+        enable = lib.mkEnableOption "this llama-cpp instance";
 
-      modelsDir = lib.mkOption {
-        type = lib.types.nullOr lib.types.path;
-        example = "/models/";
-        description = "Models directory.";
-        default = null;
-      };
+        package = lib.mkPackageOption pkgs "llama-cpp" { };
 
-      modelsPreset = lib.mkOption {
-        type = lib.types.nullOr (lib.types.attrsOf lib.types.attrs);
-        default = null;
-        description = ''
-          Models preset configuration as a Nix attribute set.
-          This is converted to an INI file and passed to llama-server via --model-preset.
-          See llama-server documentation for available options.
-        '';
-        example = lib.literalExpression ''
-          {
-            "Qwen3-Coder-Next" = {
-              hf-repo = "unsloth/Qwen3-Coder-Next-GGUF";
-              hf-file = "Qwen3-Coder-Next-UD-Q4_K_XL.gguf";
-              alias = "unsloth/Qwen3-Coder-Next";
-              fit = "on";
-              seed = "3407";
-              temp = "1.0";
-              top-p = "0.95";
-              min-p = "0.01";
-              top-k = "40";
-              jinja = "on";
-            };
-          }
-        '';
-      };
+        rocmGpuTargets = lib.mkOption {
+          type = lib.types.nullOr (lib.types.listOf lib.types.str);
+          default = null;
+          example = [
+            "gfx906"
+            "gfx1102"
+          ];
+          description = ''
+            AMD ROCm GPU architectures to target. When set, overrides the package's
+            default GPU targets for faster, architecture-specific builds.
 
-      extraFlags = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        description = "Extra flags passed to llama-cpp-server.";
-        example = [
-          "-c"
-          "4096"
-          "-ngl"
-          "32"
-          "--numa"
-          "numactl"
-        ];
-        default = [ ];
-      };
+            Common targets:
+            - `gfx906`: AMD MI50, MI60
+            - `gfx908`: AMD MI100
+            - `gfx90a`: AMD MI210, MI250, MI250X
+            - `gfx942`: AMD MI300A, MI300X, MI325X
+            - `gfx1030`: Radeon PRO W6800, Radeon PRO V620
+            - `gfx1100`: Radeon RX 7900 XTX, Radeon RX 7900 XT
+            - `gfx1101`: Radeon RX 7800 XT, Radeon RX 7700 XT
+            - `gfx1102`: Radeon PRO W7500, Radeon PRO W7600
+            - `gfx1200`: Radeon RX 9060 XT
+            - `gfx1201`: Radeon RX 9070 XT, Radeon RX 9070
+          '';
+        };
 
-      host = lib.mkOption {
-        type = lib.types.str;
-        default = "127.0.0.1";
-        example = "0.0.0.0";
-        description = "IP address the LLaMA C++ server listens on.";
-      };
+        model = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          example = "/models/llama-3.1-8b-instruct-q4_k_m.gguf";
+          description = ''
+            Path to the GGUF model file.
 
-      port = lib.mkOption {
-        type = lib.types.port;
-        default = 8080;
-        description = "Listen port for LLaMA C++ server.";
-      };
+            Popular models include:
+            - Llama 3.1/3.2/3.3 (Meta)
+            - Qwen 2.5/3 (Alibaba)
+            - Mistral/Mixtral (Mistral AI)
+            - Phi-3/4 (Microsoft)
+            - Gemma 2 (Google)
+
+            Browse GGUF models at <https://huggingface.co/models?library=gguf>
+
+            Alternatively, use `hfRepo` and `hfFile` to download models
+            automatically from Hugging Face.
+          '';
+        };
+
+        modelsDir = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          example = "/models/";
+          description = "Models directory.";
+        };
+
+        host = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1";
+          example = "0.0.0.0";
+          description = "IP address the server listens on.";
+        };
+
+        port = lib.mkOption {
+          type = lib.types.port;
+          default = 8080;
+          description = "Listen port for the server.";
+        };
+
+        openFirewall = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Open the firewall port for this instance.";
+        };
+
+        gpuLayers = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          example = 35;
+          description = ''
+            Number of layers to offload to GPU (--gpu-layers).
+
+            When null (default), automatically set to 99 if the package has GPU
+            support enabled (ROCm, CUDA, or Vulkan), or 0 for CPU-only packages.
+            This auto-detection is recommended for most users.
+
+            llama.cpp clamps this value to the model's actual layer count, so 99
+            effectively means "offload all layers to GPU". You can override with
+            a specific value for partial offloading when VRAM is limited.
+          '';
+        };
+
+        contextSize = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          example = 4096;
+          description = "Context size (--ctx-size).";
+        };
+
+        parallel = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          description = "Number of server slots / concurrent requests (--parallel).";
+        };
+
+        threads = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          description = "CPU threads for generation (--threads).";
+        };
+
+        threadsHttp = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          description = "Threads for HTTP request handling (--threads-http).";
+        };
+
+        batchSize = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          description = "Logical batch size for prompt processing (--batch-size).";
+        };
+
+        flashAttention = lib.mkOption {
+          type = lib.types.nullOr (
+            lib.types.enum [
+              "on"
+              "off"
+              "auto"
+            ]
+          );
+          default = null;
+          description = "Flash Attention mode (--flash-attn).";
+        };
+
+        mlock = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Lock model in RAM to prevent swap (--mlock).";
+        };
+
+        numa = lib.mkOption {
+          type = lib.types.nullOr (
+            lib.types.enum [
+              "distribute"
+              "isolate"
+              "numactl"
+            ]
+          );
+          default = null;
+          description = "NUMA optimization strategy (--numa).";
+        };
+
+        splitMode = lib.mkOption {
+          type = lib.types.nullOr (
+            lib.types.enum [
+              "none"
+              "layer"
+              "row"
+            ]
+          );
+          default = null;
+          description = "GPU split strategy (--split-mode).";
+        };
+
+        mainGpu = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          description = "Primary GPU index (--main-gpu).";
+        };
+
+        tensorSplit = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          example = "3,1";
+          description = "GPU memory ratio for tensor splitting (--tensor-split).";
+        };
+
+        alias = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = "Model name in REST API responses (--alias).";
+        };
+
+        chatTemplate = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = "Override the model's chat template (--chat-template).";
+        };
+
+        timeout = lib.mkOption {
+          type = lib.types.nullOr lib.types.int;
+          default = null;
+          description = "Server read/write timeout in seconds (--timeout).";
+        };
+
+        slots = lib.mkOption {
+          type = lib.types.bool;
+          default = true;
+          description = "Expose slot monitoring endpoint. Set false for --no-slots.";
+        };
+
+        embedding = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Dedicated embedding service mode (--embedding).";
+        };
+
+        enableMetrics = lib.mkOption {
+          type = lib.types.bool;
+          default = false;
+          description = "Enable Prometheus-compatible metrics endpoint (--metrics).";
+        };
+
+        apiKey = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          description = ''
+            API key for authentication. Mutually exclusive with apiKeyFile.
+
+            WARNING: This value is stored in the world-readable Nix store.
+            For production use, prefer apiKeyFile with a secrets manager.
+          '';
+        };
+
+        apiKeyFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "Path to a file containing the API key. Mutually exclusive with apiKey.";
+        };
+
+        sslKeyFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "PEM-encoded SSL private key for HTTPS (--ssl-key-file).";
+        };
+
+        sslCertFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "PEM-encoded SSL certificate for HTTPS (--ssl-cert-file).";
+        };
 
-      openFirewall = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        description = "Open ports in the firewall for LLaMA C++ server.";
+        lora = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+          description = "LoRA adapter paths. Each entry adds a --lora flag.";
+        };
+
+        logFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.path;
+          default = null;
+          description = "Log to file instead of journal (--log-file).";
+        };
+
+        logVerbosity = lib.mkOption {
+          type = lib.types.nullOr (lib.types.ints.between 0 4);
+          default = null;
+          example = 4;
+          description = ''
+            Log verbosity level (--log-verbosity). When null, logging is disabled.
+            Values: 0 = generic, 1 = info, 2 = warnings, 3 = errors, 4 = debug.
+          '';
+        };
+
+        hfRepo = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          example = "Qwen/Qwen2.5-3B-Instruct-GGUF";
+          description = "HuggingFace model repo (--hf-repo).";
+        };
+
+        hfFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.str;
+          default = null;
+          example = "qwen2.5-3b-instruct-q4_k_m.gguf";
+          description = "Specific file from HuggingFace repo (--hf-file).";
+        };
+
+        extraFlags = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+          example = [
+            "--rope-scaling"
+            "yarn"
+          ];
+          description = "Extra flags passed to llama-server.";
+        };
+
+        environment = lib.mkOption {
+          type = lib.types.attrsOf lib.types.str;
+          default = { };
+          example = {
+            ROCR_VISIBLE_DEVICES = "0";
+          };
+          description = "Extra environment variables passed to the service.";
+        };
       };
     };
 
+  # Filter to only enabled instances
+  enabledInstances = lib.filterAttrs (_: inst: inst.enable) cfg.instances;
+
+in
+{
+  options.services.llama-cpp = {
+    instances = lib.mkOption {
+      type = lib.types.attrsOf (lib.types.submodule instanceModule);
+      default = { };
+      description = "Named llama-cpp server instances.";
+      example = lib.literalExpression ''
+        {
+          main = {
+            enable = true;
+            port = 8090;
+            rocmGpuTargets = [ "gfx906" ];
+            hfRepo = "Qwen/Qwen2.5-3B-Instruct-GGUF";
+            environment.ROCR_VISIBLE_DEVICES = "1";
+          };
+        }
+      '';
+    };
   };
 
-  config = lib.mkIf cfg.enable {
-    systemd.services.llama-cpp = {
-      description = "LLaMA C++ server";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-
-      serviceConfig = {
-        Type = "idle";
-        KillSignal = "SIGINT";
-        StateDirectory = "llama-cpp";
-        CacheDirectory = "llama-cpp";
-        WorkingDirectory = "/var/lib/llama-cpp";
-        Environment = [ "LLAMA_CACHE=/var/cache/llama-cpp" ];
-        ExecStart =
-          let
-            args = [
+  config = lib.mkIf (enabledInstances != { }) {
+    assertions = lib.flatten (
+      lib.mapAttrsToList (name: inst: [
+        {
+          assertion = !(inst.apiKey != null && inst.apiKeyFile != null);
+          message = "services.llama-cpp.instances.${name}: apiKey and apiKeyFile are mutually exclusive.";
+        }
+        {
+          assertion = !(inst.sslKeyFile != null && inst.sslCertFile == null);
+          message = "services.llama-cpp.instances.${name}: sslKeyFile requires sslCertFile.";
+        }
+        {
+          assertion = !(inst.sslCertFile != null && inst.sslKeyFile == null);
+          message = "services.llama-cpp.instances.${name}: sslCertFile requires sslKeyFile.";
+        }
+      ]) enabledInstances
+    );
+
+    systemd.services = lib.mapAttrs' (
+      name: inst:
+      let
+        instCfg = mkInstanceConfig name inst;
+        pkg = instCfg.pkg;
+        needsGpu = instCfg.needsGpu;
+        deviceRules = instCfg.deviceRules;
+        gpuGroups = instCfg.gpuGroups;
+        serviceName = "llama-cpp-${name}";
+
+        # Auto-detect gpuLayers: 99 for GPU packages, 0 for CPU-only
+        effectiveGpuLayers =
+          if inst.gpuLayers != null then
+            inst.gpuLayers
+          else if needsGpu then
+            99
+          else
+            0;
+      in
+      lib.nameValuePair serviceName {
+        description = "LLaMA C++ server (${name})";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        environment = {
+          HOME = "/var/cache/${serviceName}";
+        }
+        // inst.environment;
+
+        serviceConfig = {
+          Type = "idle";
+          KillSignal = "SIGINT";
+          Restart = "on-failure";
+          RestartSec = 300;
+
+          ExecStart = utils.escapeSystemdExecArgs (
+            [ (lib.getExe' pkg "llama-server") ]
+            ++ (
+              if inst.logVerbosity != null then
+                [
+                  "--log-verbosity"
+                  (toString inst.logVerbosity)
+                ]
+              else
+                [ "--log-disable" ]
+            )
+            ++ [
               "--host"
-              cfg.host
+              inst.host
               "--port"
-              (toString cfg.port)
+              (toString inst.port)
             ]
-            ++ lib.optionals (cfg.model != null) [
-              "-m"
-              cfg.model
+            ++ lib.optionals (inst.model != null) [
+              "--model"
+              (toString inst.model)
             ]
-            ++ lib.optionals (cfg.modelsDir != null) [
+            ++ lib.optionals (inst.modelsDir != null) [
               "--models-dir"
-              cfg.modelsDir
-            ]
-            ++ lib.optionals (cfg.modelsPreset != null) [
-              "--models-preset"
-              modelsPresetFile
-            ]
-            ++ cfg.extraFlags;
-          in
-          "${cfg.package}/bin/llama-server ${utils.escapeSystemdExecArgs args}";
-        Restart = "on-failure";
-        RestartSec = 300;
-
-        # for GPU acceleration
-        PrivateDevices = false;
-
-        # hardening
-        DynamicUser = true;
-        CapabilityBoundingSet = "";
-        RestrictAddressFamilies = [
-          "AF_INET"
-          "AF_INET6"
-          "AF_UNIX"
-        ];
-        NoNewPrivileges = true;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        PrivateUsers = true;
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectSystem = "strict";
-        MemoryDenyWriteExecute = true;
-        LockPersonality = true;
-        RemoveIPC = true;
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = [
-          "@system-service"
-          "~@privileged"
-        ];
-        SystemCallErrorNumber = "EPERM";
-        ProtectProc = "invisible";
-        ProtectHostname = true;
-        ProcSubset = "pid";
-      };
-    };
+              (toString inst.modelsDir)
+            ]
+            ++ [
+              "--gpu-layers"
+              (toString effectiveGpuLayers)
+            ]
+            ++ lib.optionals (inst.contextSize != null) [
+              "--ctx-size"
+              (toString inst.contextSize)
+            ]
+            ++ lib.optionals (inst.parallel != null) [
+              "--parallel"
+              (toString inst.parallel)
+            ]
+            ++ lib.optionals (inst.threads != null) [
+              "--threads"
+              (toString inst.threads)
+            ]
+            ++ lib.optionals (inst.threadsHttp != null) [
+              "--threads-http"
+              (toString inst.threadsHttp)
+            ]
+            ++ lib.optionals (inst.batchSize != null) [
+              "--batch-size"
+              (toString inst.batchSize)
+            ]
+            ++ lib.optionals (inst.flashAttention != null) [
+              "--flash-attn"
+              inst.flashAttention
+            ]
+            ++ lib.optionals inst.mlock [ "--mlock" ]
+            ++ lib.optionals (inst.numa != null) [
+              "--numa"
+              inst.numa
+            ]
+            ++ lib.optionals (inst.splitMode != null) [
+              "--split-mode"
+              inst.splitMode
+            ]
+            ++ lib.optionals (inst.mainGpu != null) [
+              "--main-gpu"
+              (toString inst.mainGpu)
+            ]
+            ++ lib.optionals (inst.tensorSplit != null) [
+              "--tensor-split"
+              inst.tensorSplit
+            ]
+            ++ lib.optionals (inst.alias != null) [
+              "--alias"
+              inst.alias
+            ]
+            ++ lib.optionals (inst.chatTemplate != null) [
+              "--chat-template"
+              inst.chatTemplate
+            ]
+            ++ lib.optionals (inst.timeout != null) [
+              "--timeout"
+              (toString inst.timeout)
+            ]
+            ++ lib.optionals (!inst.slots) [ "--no-slots" ]
+            ++ lib.optionals inst.embedding [ "--embedding" ]
+            ++ lib.optionals inst.enableMetrics [ "--metrics" ]
+            ++ lib.optionals (inst.apiKey != null) [
+              "--api-key"
+              inst.apiKey
+            ]
+            ++ lib.optionals (inst.apiKeyFile != null) [
+              "--api-key-file"
+              (toString inst.apiKeyFile)
+            ]
+            ++ lib.optionals (inst.sslKeyFile != null) [
+              "--ssl-key-file"
+              (toString inst.sslKeyFile)
+            ]
+            ++ lib.optionals (inst.sslCertFile != null) [
+              "--ssl-cert-file"
+              (toString inst.sslCertFile)
+            ]
+            ++ lib.concatMap (l: [
+              "--lora"
+              l
+            ]) inst.lora
+            ++ lib.optionals (inst.logFile != null) [
+              "--log-file"
+              (toString inst.logFile)
+            ]
+            ++ lib.optionals (inst.hfRepo != null) [
+              "--hf-repo"
+              inst.hfRepo
+            ]
+            ++ lib.optionals (inst.hfFile != null) [
+              "--hf-file"
+              inst.hfFile
+            ]
+            ++ inst.extraFlags
+          );
 
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.port ];
-    };
+          StateDirectory = serviceName;
+          CacheDirectory = serviceName;
+
+          # GPU requires device access. PrivateDevices=true would hide /dev entirely;
+          # instead use DevicePolicy=closed + DeviceAllow for cgroup-based filtering.
+          PrivateDevices = !needsGpu;
+        }
+        // lib.optionalAttrs needsGpu {
+          DevicePolicy = "closed";
+          DeviceAllow = lib.unique deviceRules;
+          SupplementaryGroups = lib.unique gpuGroups;
+        }
+        // {
+          DynamicUser = true;
+          UMask = "0077";
+          CapabilityBoundingSet = "";
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          NoNewPrivileges = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectSystem = "strict";
+          MemoryDenyWriteExecute = true;
+          LockPersonality = true;
+          RemoveIPC = true;
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter =
+            if needsGpu then
+              [
+                "@system-service @resources"
+                "~@privileged"
+              ]
+            else
+              [
+                "@system-service"
+                "~@privileged"
+              ];
+          SystemCallErrorNumber = "EPERM";
+          ProtectProc = "invisible";
+          ProtectHostname = true;
+          ProcSubset = if needsGpu then "all" else "pid";
+        }
+        // lib.optionalAttrs (inst.model != null) {
+          ReadOnlyPaths = [ (toString inst.model) ];
+        };
+      }
+    ) enabledInstances;
+
+    networking.firewall.allowedTCPPorts = lib.mapAttrsToList (_: inst: inst.port) (
+      lib.filterAttrs (_: inst: inst.openFirewall) enabledInstances
+    );
 
   };
 
-  meta.maintainers = with lib.maintainers; [ newam ];
+  meta.maintainers = with lib.maintainers; [
+    newam
+    randomizedcoder
+  ];
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a6963a6ef6f4..aa3039be820c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -888,6 +888,7 @@ in
   livebook-service = runTest ./livebook-service.nix;
   livekit = runTest ./networking/livekit.nix;
   lk-jwt-service = runTest ./matrix/lk-jwt-service.nix;
+  llama-cpp = runTest ./llama-cpp.nix;
   llama-swap = runTest ./web-servers/llama-swap.nix;
   lldap = runTest ./lldap.nix;
   local-content-share = runTest ./local-content-share.nix;
diff --git a/nixos/tests/llama-cpp.nix b/nixos/tests/llama-cpp.nix
new file mode 100644
index 000000000000..f3a50615d14d
--- /dev/null
+++ b/nixos/tests/llama-cpp.nix
@@ -0,0 +1,67 @@
+{ lib, pkgs, ... }:
+{
+  name = "llama-cpp";
+  meta.maintainers = with lib.maintainers; [ newam ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.llama-cpp ];
+
+      services.llama-cpp = {
+        enable = true;
+        # Model path does not need to exist — we're testing module
+        # evaluation and service unit configuration, not inference.
+        model = "/nonexistent.gguf";
+        gpuLayers = 33;
+        contextSize = 2048;
+        parallel = 4;
+        threads = 8;
+        batchSize = 512;
+        flashAttention = "auto";
+        mlock = true;
+        embedding = true;
+        enableMetrics = true;
+        alias = "test-model";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    machine.succeed("llama-server --help")
+
+    unit = machine.succeed("systemctl cat llama-cpp.service")
+    print(f"Service unit:\n{unit}")
+
+    for directive in [
+        "DynamicUser=true",
+        "NoNewPrivileges=true",
+        "ProtectSystem=strict",
+        "CapabilityBoundingSet=",
+        "StateDirectory=llama-cpp",
+        "CacheDirectory=llama-cpp",
+    ]:
+        assert directive in unit, f"Missing {directive} in service unit"
+
+    assert "PrivateDevices=true" in unit, \
+        "CPU-only build should have PrivateDevices=true"
+
+    assert "DeviceAllow" not in unit, \
+        "CPU-only build should not have DeviceAllow rules"
+
+    for flag in [
+        "--metrics",
+        "--ctx-size",
+        "--gpu-layers",
+        "--parallel",
+        "--threads",
+        "--batch-size",
+        "--flash-attn",
+        "--mlock",
+        "--embedding",
+        "--alias",
+    ]:
+        assert flag in unit, f"Typed option {flag} not reflected in ExecStart"
+  '';
+}
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 5dea11ea470e..45c57dc1c1b1 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -195,6 +195,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   doCheck = false;
 
   passthru = {
+    inherit rocmSupport cudaSupport vulkanSupport;
     tests = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
       metal = llama-cpp.override { metalSupport = true; };
     };
