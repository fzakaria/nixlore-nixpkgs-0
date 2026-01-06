From: "agentelement" <agentelement@agentelement.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llama-cpp: add support for --models-dir flag
Date: Tue, 06 Jan 2026 23:34:14 +0000
Message-ID: <477593.patch.d05f1a02a1dc@nixpkgs.nixlore.dev>
In-Reply-To: <477593@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593/commits/d05f1a02a1dc5c2dca139f9e05aa41a371dcd026
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 25 +++++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index fbbd8125db36..82c92f99afd6 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -19,11 +19,17 @@ in
       package = lib.mkPackageOption pkgs "llama-cpp" { };
 
       model = lib.mkOption {
-        type = lib.types.path;
+        type = lib.types.nullOr lib.types.path;
         example = "/models/mistral-instruct-7b/ggml-model-q4_0.gguf";
         description = "Model path.";
       };
 
+      modelsDir = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        example = "/models/";
+        description = "Models directory.";
+      };
+
       extraFlags = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         description = "Extra flags passed to llama-cpp-server.";
@@ -61,6 +67,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    # Enforce that either model or modelDir is set
+    assertions = [
+      {
+        assertion = cfg.model != null || cfg.modelsDir != null;
+        message = "services.llama-cpp: Either 'model' or 'modelDir' must be set.";
+      }
+    ];
 
     systemd.services.llama-cpp = {
       description = "LLaMA C++ server";
@@ -70,7 +83,15 @@ in
       serviceConfig = {
         Type = "idle";
         KillSignal = "SIGINT";
-        ExecStart = "${cfg.package}/bin/llama-server --log-disable --host ${cfg.host} --port ${toString cfg.port} -m ${cfg.model} ${utils.escapeSystemdExecArgs cfg.extraFlags}";
+        ExecStart = let
+          args = [
+            "--host" cfg.host
+            "--port" (toString cfg.port)
+          ]
+          ++ lib.optionals (cfg.model != null) [ "-m" cfg.model ]
+          ++ lib.optionals (cfg.modelsDir != null) [ "--models-dir" cfg.modelsDir ]
+          ++ cfg.extraFlags;
+        in "${cfg.package}/bin/llama-server ${utils.escapeSystemdExecArgs args}";
         Restart = "on-failure";
         RestartSec = 300;
 
