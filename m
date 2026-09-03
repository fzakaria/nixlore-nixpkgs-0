From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/llama-swap: now validate config by default
Date: Thu, 03 Sep 2026 16:02:43 +0000
Message-ID: <559567.patch.ea72f70542c4@nixpkgs.nixlore.dev>
In-Reply-To: <559567@nixpkgs.nixlore.dev>
References: <559567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559567/commits/ea72f70542c46d9649af4e4d273eb914240e2685
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful for the `matrix` feature which is easy to get wrong and break
startup.
---
 .../services/networking/llama-swap.nix        | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index b68c1b650c93..0a838afd155f 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -7,7 +7,29 @@
 let
   cfg = config.services.llama-swap;
   settingsFormat = pkgs.formats.yaml { };
-  configFile = settingsFormat.generate "config.yaml" cfg.settings;
+  unvalidatedConfigFile = settingsFormat.generate "llama-swap-config.yaml" cfg.settings;
+
+  # similar to writeNginxConfig
+  validateLlamaSwapConfig =
+    file:
+    pkgs.runCommandLocal "llama-swap-validated-config.yaml"
+      {
+        inherit file;
+        __structuredAttrs = true;
+        nativeBuildInputs = [
+          cfg.package
+        ];
+      } # sh
+      ''
+        llama-swap -validate -config $file
+        cp $file $out
+      '';
+
+  configFile =
+    if cfg.validateConfigFile then
+      validateLlamaSwapConfig unvalidatedConfigFile
+    else
+      unvalidatedConfigFile;
 in
 {
   options.services.llama-swap = {
@@ -15,6 +37,10 @@ in
 
     package = lib.mkPackageOption pkgs "llama-swap" { };
 
+    validateConfigFile = lib.mkEnableOption "validating configuration with `llama-swap -validate`" // {
+      default = true;
+    };
+
     listenAddress = lib.mkOption {
       type = lib.types.str;
       default = "localhost";
