From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/llama-cpp: support models-preset
Date: Thu, 05 Feb 2026 21:51:16 +0000
Message-ID: <487436.patch.676d8fc1bc1f@nixpkgs.nixlore.dev>
In-Reply-To: <487436@nixpkgs.nixlore.dev>
References: <487436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487436/commits/676d8fc1bc1ff02f35392ba26577236d06c68838
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new options allows specifying --models-preset via Nix.
---
 nixos/modules/services/misc/llama-cpp.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index df9538d5137c..fdf306ab5256 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -8,6 +8,12 @@
 
 let
   cfg = config.services.llama-cpp;
+
+  modelsPresetFile =
+    if cfg.modelsPreset != null then
+      pkgs.writeText "llama-models.ini" (lib.generators.toINI { } cfg.modelsPreset)
+    else
+      null;
 in
 {
 
@@ -32,6 +38,32 @@ in
         default = null;
       };
 
+      modelsPreset = lib.mkOption {
+        type = lib.types.nullOr (lib.types.attrsOf lib.types.attrs);
+        default = null;
+        description = ''
+          Models preset configuration as a Nix attribute set.
+          This is converted to an INI file and passed to llama-server via --model-preset.
+          See llama-server documentation for available options.
+        '';
+        example = lib.literalExpression ''
+          {
+            "Qwen3-Coder-Next" = {
+              hf-repo = "unsloth/Qwen3-Coder-Next-GGUF";
+              hf-file = "Qwen3-Coder-Next-UD-Q4_K_XL.gguf";
+              alias = "unsloth/Qwen3-Coder-Next";
+              fit = "on";
+              seed = "3407";
+              temp = "1.0";
+              top-p = "0.95";
+              min-p = "0.01";
+              top-k = "40";
+              jinja = "on";
+            };
+          }
+        '';
+      };
+
       extraFlags = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         description = "Extra flags passed to llama-cpp-server.";
@@ -97,6 +129,10 @@ in
               "--models-dir"
               cfg.modelsDir
             ]
+            ++ lib.optionals (cfg.modelsPreset != null) [
+              "--models-preset"
+              modelsPresetFile
+            ]
             ++ cfg.extraFlags;
           in
           "${cfg.package}/bin/llama-server ${utils.escapeSystemdExecArgs args}";
