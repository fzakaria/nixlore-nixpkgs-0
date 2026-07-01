From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ollama: rename services.ollama.models to modelsDir
Date: Wed, 01 Jul 2026 19:40:30 +0000
Message-ID: <537550.patch.9306bd0932bf@nixpkgs.nixlore.dev>
In-Reply-To: <537550@nixpkgs.nixlore.dev>
References: <537550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537550/commits/9306bd0932bfabb948442b02de24967ae5629249
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was ambigious with loadModels
---
 nixos/modules/services/misc/ollama.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index bc1693f1902e..3ce42646a64d 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -37,6 +37,18 @@ in
       "ollama"
       "acceleration"
     ] "Set `services.ollama.package` to one of `pkgs.ollama[,-vulkan,-rocm,-cuda,-cpu]` instead.")
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "ollama"
+        "models"
+      ]
+      [
+        "services"
+        "ollama"
+        "modelsDir"
+      ]
+    )
   ];
 
   options = {
@@ -91,7 +103,7 @@ in
           The home directory that the ollama service is started in.
         '';
       };
-      models = lib.mkOption {
+      modelsDir = lib.mkOption {
         type = types.str;
         default = "${cfg.home}/models";
         defaultText = "\${config.services.ollama.home}/models";
@@ -207,7 +219,7 @@ in
         cfg.environmentVariables
         // {
           HOME = cfg.home;
-          OLLAMA_MODELS = cfg.models;
+          OLLAMA_MODELS = cfg.modelsDir;
           OLLAMA_HOST = "${cfg.host}:${toString cfg.port}";
         }
         // lib.optionalAttrs (cfg.rocmOverrideGfx != null) {
@@ -226,7 +238,7 @@ in
           StateDirectory = [ "ollama" ];
           ReadWritePaths = [
             cfg.home
-            cfg.models
+            cfg.modelsDir
           ];
 
           CapabilityBoundingSet = [ "" ];
