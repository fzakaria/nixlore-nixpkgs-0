From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: add modelLoader (draft)
Date: Sun, 12 Jul 2026 15:01:54 +0000
Message-ID: <541069.patch.3be3fb33c035@nixpkgs.nixlore.dev>
In-Reply-To: <541069@nixpkgs.nixlore.dev>
References: <541069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541069/commits/3be3fb33c035519eaf493b048151ae6097a47c46
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 70 +++++++++++++++++++++--
 nixos/tests/web-servers/llama-swap.nix    | 26 +++++++++
 2 files changed, 91 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 80a6ab17b0ce..b2af254cfcd0 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -44,6 +44,41 @@ in
 
       package = lib.mkPackageOption pkgs "llama-cpp" { };
 
+      modelLoader = {
+        enable = lib.mkEnableOption "the llama.cpp model loader";
+
+        models = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ ];
+          example = [
+            "bartowski/Llama-3.2-1B-Instruct-GGUF:Q4_K_M"
+            "ggml-org/gemma-3-1b-it-GGUF"
+          ];
+          description = ''
+            Models to download using llama.cpp before the services listed in
+            {option}`services.llama-cpp.modelLoader.wantedBy` start.
+
+            Models use llama.cpp's `<user>/<model>[:quant]` Hugging Face format
+            and are stored in {file}`/var/cache/llama-cpp`. The quantization is
+            optional and defaults to `Q4_K_M` when available. The model loader
+            does not require {option}`services.llama-cpp.enable`.
+          '';
+        };
+
+        wantedBy = lib.mkOption {
+          type = lib.types.listOf lib.types.str;
+          default = [ "llama-cpp.service" ];
+          example = [
+            "llama-cpp.service"
+            "llama-swap.service"
+          ];
+          description = ''
+            Systemd units that pull in `llama-cpp-model-loader.service` and wait
+            for the configured models to be downloaded before starting.
+          '';
+        };
+      };
+
       settings = lib.mkOption {
         type = lib.types.submodule {
           freeformType = lib.types.attrs;
@@ -100,8 +135,8 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
-    systemd.services.llama-cpp = {
+  config = {
+    systemd.services.llama-cpp = lib.mkIf cfg.enable {
       description = "llama.cpp HTTP server";
       wants = [ "network.target" ];
       after = [ "network.target" ];
@@ -124,8 +159,10 @@ in
         DynamicUser = true;
         StateDirectory = "llama-cpp";
         CacheDirectory = "llama-cpp";
-        WorkingDirectory = "/var/lib/llama-cpp";
-        Environment = [ "LLAMA_CACHE=/var/cache/llama-cpp" ];
+        WorkingDirectory = "/var/lib/${config.systemd.services.llama-cpp.serviceConfig.StateDirectory}";
+        Environment = [
+          "LLAMA_CACHE=/var/cache/${config.systemd.services.llama-cpp.serviceConfig.CacheDirectory}"
+        ];
 
         AmbientCapabilities = [ "" ];
         CapabilityBoundingSet = [ "" ];
@@ -164,7 +201,30 @@ in
       };
     };
 
-    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.settings.port;
+    systemd.services.llama-cpp-model-loader = lib.mkIf cfg.modelLoader.enable {
+      description = "Download llama.cpp models";
+      wantedBy = cfg.modelLoader.wantedBy;
+      before = cfg.modelLoader.wantedBy;
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      script = lib.concatMapStringsSep "\n" (
+        model: "${lib.getExe cfg.package} download --hf-repo ${lib.escapeShellArg model}"
+      ) cfg.modelLoader.models;
+
+      serviceConfig = {
+        Type = "oneshot";
+        DynamicUser = true;
+        CacheDirectory = "llama-cpp";
+        Environment = [
+          "LLAMA_CACHE=/var/cache/${config.systemd.services.llama-cpp-model-loader.serviceConfig.CacheDirectory}"
+        ];
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.enable (
+      lib.optional cfg.openFirewall cfg.settings.port
+    );
   };
 
   meta.maintainers = with lib.maintainers; [
diff --git a/nixos/tests/web-servers/llama-swap.nix b/nixos/tests/web-servers/llama-swap.nix
index 90766b74c1ed..fc15de7f8dfe 100644
--- a/nixos/tests/web-servers/llama-swap.nix
+++ b/nixos/tests/web-servers/llama-swap.nix
@@ -27,6 +27,13 @@ let
   # check if we can use smollm2-135m taking either globally allowUnfree or
   # explicit allow with predicate
   useSmollm2-135m = pkgs.config.allowUnfree || allowUnfreePredicate smollm2-135m;
+
+  llama-downloader = pkgs.writeShellScriptBin "llama" ''
+    if [ "$1" != download ] || [ "$2" != --hf-repo ]; then
+      exit 1
+    fi
+    printf '%s\n' "$3" >> "$LLAMA_CACHE/downloads"
+  '';
 in
 {
   name = "llama-swap";
@@ -44,6 +51,7 @@ in
 
         services.llama-swap = {
           enable = true;
+          useLlamaCppCacheDir = true;
           settings =
             # config for basic tests
             if !useSmollm2-135m then
@@ -95,6 +103,19 @@ in
                 };
               };
         };
+
+        services.llama-cpp = {
+          package = llama-downloader;
+          modelLoader = {
+            enable = true;
+            models = [
+              "example/model-one:Q4_K_M"
+              ""
+              "example/model-two"
+            ];
+            wantedBy = [ "llama-swap.service" ];
+          };
+        };
       };
   };
 
@@ -126,6 +147,11 @@ in
       machine.wait_for_unit('llama-swap')
       machine.wait_for_open_port(8080)
 
+      with subtest('downloads configured models before llama-swap without enabling llama-cpp'):
+          downloads = machine.succeed('cat /var/cache/llama-cpp/downloads').splitlines()
+          assert downloads == ['example/model-one:Q4_K_M', 'example/model-two'], downloads
+          machine.fail('systemctl is-enabled llama-cpp.service')
+
       with subtest('check is serving ui'):
         machine.succeed('curl --fail http:/localhost:8080/ui/')
 
