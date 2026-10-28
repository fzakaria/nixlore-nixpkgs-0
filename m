From: "TheSast" <27977196+TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/less: refactor PAGER out of nixos/environment
Date: Wed, 28 Oct 2026 20:58:14 +0000
Message-ID: <580229.patch.20eadd4c60de@nixpkgs.nixlore.dev>
In-Reply-To: <580229@nixpkgs.nixlore.dev>
References: <580229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580229/commits/20eadd4c60de5532333ba33d6a629dadaafdc38a
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/environment.nix |  6 ------
 nixos/modules/programs/less.nix        | 21 +++++++++++++++++----
 2 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index 698c61764f4f..a19320059160 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -16,15 +16,9 @@ in
 
     environment.variables = {
       NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
-      # note: many programs exec() this directly, so default options for less must not
-      # be specified here; do so in the default value of programs.less.envVariables instead
-      PAGER = lib.mkDefault "less";
       EDITOR = lib.mkDefault "nano";
     };
 
-    # since we set PAGER to this above, make sure it's installed
-    programs.less.enable = true;
-
     environment.profiles = lib.mkAfter [
       "/nix/var/nix/profiles/default"
       "/run/current-system/sw"
diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
index 57db01bfab61..c3ecbf11b875 100644
--- a/nixos/modules/programs/less.nix
+++ b/nixos/modules/programs/less.nix
@@ -40,9 +40,14 @@ in
 
     programs.less = {
 
-      # note that environment.nix sets PAGER=less, and
-      # therefore also enables this module
-      enable = lib.mkEnableOption "less, a file pager";
+      enable = lib.mkEnableOption "less, a file pager" // {
+        default = true;
+      };
+
+      defaultPager = lib.mkEnableOption "less as the default pager" // {
+        default = cfg.enable;
+        defaultText = lib.literalExpression "config.programs.less.enable";
+      };
 
       package = lib.mkPackageOption pkgs "less" { };
 
@@ -119,11 +124,12 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
+  config = lib.mkIf (cfg.enable || cfg.defaultPager) {
 
     environment.systemPackages = [ cfg.package ];
 
     environment.variables = {
+      PAGER = lib.mkIf cfg.defaultPager (lib.mkOverride 900 "less");
       LESSKEYIN_SYSTEM = toString lessKey;
     }
     // lib.optionalAttrs (cfg.lessopen != null) {
@@ -133,6 +139,13 @@ in
       LESSCLOSE = cfg.lessclose;
     };
 
+    assertions = [
+      {
+        assertion = cfg.defaultPager -> cfg.enable;
+        message = "{option}`programs.less.defaultPager` requires {option}`programs.less.enable` to be set to true.";
+      }
+    ];
+
     warnings =
       lib.optional
         (cfg.clearDefaultCommands && (builtins.all (x: x != "quit") (builtins.attrValues cfg.commands)))
