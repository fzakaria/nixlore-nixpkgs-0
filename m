From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/direnv: remove obsolete finalPackage
Date: Thu, 01 Jan 2026 19:12:09 +0000
Message-ID: <475992.patch.26a640f83da2@nixpkgs.nixlore.dev>
In-Reply-To: <475992@nixpkgs.nixlore.dev>
References: <475992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475992/commits/26a640f83da2790452018b0de54d5ef01db1f663
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

direnv doesn't ship with a fish config anymore, which makes the
finalPackage option obsolete.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/programs/direnv.nix | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index 2be2059bcca3..fc8c52824090 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -16,6 +16,11 @@ let
   format = pkgs.formats.toml { };
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "programs" "direnv" "finalPackage" ]
+      "programs.direnv.finalPackage has been removed now, as its value is identical to programs.direnv.package."
+    )
+  ];
   options.programs.direnv = {
 
     enable = lib.mkEnableOption ''
@@ -26,12 +31,6 @@ in
 
     package = lib.mkPackageOption pkgs "direnv" { };
 
-    finalPackage = lib.mkOption {
-      type = lib.types.package;
-      readOnly = true;
-      description = "The wrapped direnv package.";
-    };
-
     enableBashIntegration = enabledOption ''
       Bash integration
     '';
@@ -100,15 +99,6 @@ in
   config = lib.mkIf cfg.enable {
     programs = {
       direnv = {
-        finalPackage = pkgs.symlinkJoin {
-          inherit (cfg.package) name;
-          paths = [ cfg.package ];
-          # direnv has a fish library which automatically sources direnv for some reason
-          postBuild = ''
-            rm -rf "$out/share/fish"
-          '';
-          meta.mainProgram = "direnv";
-        };
         settings = lib.mkIf cfg.silent {
           global = {
             log_format = lib.mkDefault "-";
@@ -119,7 +109,7 @@ in
 
       zsh.interactiveShellInit = lib.mkIf cfg.enableZshIntegration ''
         if ${lib.boolToString cfg.loadInNixShell} || printenv PATH | grep -vqc '/nix/store'; then
-          eval "$(${lib.getExe cfg.finalPackage} hook zsh)"
+          eval "$(${lib.getExe cfg.package} hook zsh)"
         fi
       '';
 
@@ -127,13 +117,13 @@ in
       #$IN_NIX_SHELL for "nix-shell"
       bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ''
         if ${lib.boolToString cfg.loadInNixShell} || [ -z "$IN_NIX_SHELL$NIX_GCROOT$(printenv PATH | grep '/nix/store')" ] ; then
-          eval "$(${lib.getExe cfg.finalPackage} hook bash)"
+          eval "$(${lib.getExe cfg.package} hook bash)"
         fi
       '';
 
       fish.interactiveShellInit = lib.mkIf cfg.enableFishIntegration ''
         if ${lib.boolToString cfg.loadInNixShell}; or printenv PATH | grep -vqc '/nix/store';
-          ${lib.getExe cfg.finalPackage} hook fish | source
+          ${lib.getExe cfg.package} hook fish | source
         end
       '';
 
@@ -153,7 +143,7 @@ in
 
     environment = {
       systemPackages = [
-        cfg.finalPackage
+        cfg.package
       ];
 
       variables.DIRENV_CONFIG = "/etc/direnv";
