From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/llama-cpp: restore modelsPreset option for backward compatibility
Date: Sat, 07 Feb 2026 23:25:20 +0000
Message-ID: <488117.patch.ce6a1289479a@nixpkgs.nixlore.dev>
In-Reply-To: <488117@nixpkgs.nixlore.dev>
References: <488117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488117/commits/ce6a1289479a862686680a15f40f141e94bcb527
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

modelsPreset was incorrectly handled via mkRemovedOptionModule, but it
is an active feature on master used for multi-model router mode.
Restore it as a proper instance option with mkRenamedOptionModule,
matching all other legacy options.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 nixos/modules/services/misc/llama-cpp.nix | 31 +++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 912d81dad491..95e3153de4d4 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -134,6 +134,27 @@ let
           description = "Models directory.";
         };
 
+        modelsPreset = lib.mkOption {
+          type = lib.types.nullOr (lib.types.attrsOf lib.types.attrs);
+          default = null;
+          description = ''
+            Models preset configuration as a Nix attribute set.
+            This is converted to an INI file and passed to llama-server via --models-preset.
+            See llama-server documentation for available options.
+          '';
+          example = lib.literalExpression ''
+            {
+              "Qwen3-Coder-Next" = {
+                hf-repo = "unsloth/Qwen3-Coder-Next-GGUF";
+                hf-file = "Qwen3-Coder-Next-UD-Q4_K_XL.gguf";
+                alias = "unsloth/Qwen3-Coder-Next";
+                fit = "on";
+                jinja = "on";
+              };
+            }
+          '';
+        };
+
         host = lib.mkOption {
           type = lib.types.str;
           default = "127.0.0.1";
@@ -570,8 +591,9 @@ in
       [ "services" "llama-cpp" "openFirewall" ]
       [ "services" "llama-cpp" "instances" "" "openFirewall" ]
     )
-    (lib.mkRemovedOptionModule [ "services" "llama-cpp" "modelsPreset" ]
-      "services.llama-cpp.modelsPreset has been removed. Use services.llama-cpp.instances.<name>.extraFlags with --models-preset instead."
+    (lib.mkRenamedOptionModule
+      [ "services" "llama-cpp" "modelsPreset" ]
+      [ "services" "llama-cpp" "instances" "" "modelsPreset" ]
     )
   ];
 
@@ -705,6 +727,10 @@ in
                     hf-repo = inst.hfRepo;
                     hf-file = inst.hfFile;
                   };
+              modelsPresetArgs = lib.optionals (inst.modelsPreset != null) [
+                "--models-preset"
+                (pkgs.writeText "llama-models-${name}.ini" (lib.generators.toINI { } inst.modelsPreset))
+              ];
             in
             utils.escapeSystemdExecArgs (
               [ (lib.getExe' pkg "llama-server") ]
@@ -718,6 +744,7 @@ in
                   [ "--log-disable" ]
               )
               ++ flagArgs
+              ++ modelsPresetArgs
               ++ inst.extraFlags
             );
 
