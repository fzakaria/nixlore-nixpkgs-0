From: "TheSast" <27977196+TheSast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nano: refactor EDITOR out of nixos/environment
Date: Thu, 20 Nov 2025 22:04:00 +0000
Message-ID: <463568.patch.464644d598f3@nixpkgs.nixlore.dev>
In-Reply-To: <463568@nixpkgs.nixlore.dev>
References: <463568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463568/commits/464644d598f3b945c848bbdfe39fa44952775963
X-GitHub-Login: TheSast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/environment.nix |  1 -
 nixos/modules/programs/nano.nix        | 14 +++++++++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index a19320059160..5c2661da0edf 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -16,7 +16,6 @@ in
 
     environment.variables = {
       NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
-      EDITOR = lib.mkDefault "nano";
     };
 
     environment.profiles = lib.mkAfter [
diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
index 2b92d01b1b1c..9b164a0c4149 100644
--- a/nixos/modules/programs/nano.nix
+++ b/nixos/modules/programs/nano.nix
@@ -16,6 +16,11 @@ in
         default = true;
       };
 
+      defaultEditor = lib.mkEnableOption "nano as the default editor" // {
+        default = cfg.enable;
+        defaultText = lib.literalExpression "config.programs.nano.enable";
+      };
+
       package = lib.mkPackageOption pkgs "nano" { };
 
       nanorc = lib.mkOption {
@@ -40,7 +45,13 @@ in
     };
   };
 
-  config = lib.mkIf cfg.enable {
+  config = lib.mkIf (cfg.enable || cfg.defaultEditor) {
+    assertions = [
+      {
+        assertion = cfg.defaultEditor -> cfg.enable;
+        message = "{option}`programs.nano.defaultEditor` requires {option}`programs.nano.enable` to be set to true.";
+      }
+    ];
     environment = {
       etc.nanorc.text =
         (lib.optionalString cfg.syntaxHighlight ''
@@ -50,6 +61,7 @@ in
         '')
         + cfg.nanorc;
       systemPackages = [ cfg.package ];
+      variables.EDITOR = lib.mkIf cfg.defaultEditor (lib.mkDefault "nano");
       pathsToLink = [ "/share/nano" ];
     };
   };
