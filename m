From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/starship: add enable*Integration options
Date: Thu, 03 Sep 2026 13:53:10 +0000
Message-ID: <559536.patch.8b5117321a56@nixpkgs.nixlore.dev>
In-Reply-To: <559536@nixpkgs.nixlore.dev>
References: <559536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559536/commits/8b5117321a56ad09413d78a5245108b814f9045a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/starship.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
index b23471d2529f..46166690724d 100644
--- a/nixos/modules/programs/starship.nix
+++ b/nixos/modules/programs/starship.nix
@@ -38,6 +38,19 @@ in
 
     package = lib.mkPackageOption pkgs "starship" { };
 
+    enableBashIntegration = lib.mkEnableOption "Bash integration" // {
+      default = true;
+    };
+    enableFishIntegration = lib.mkEnableOption "Fish integration" // {
+      default = true;
+    };
+    enableZshIntegration = lib.mkEnableOption "zsh integration" // {
+      default = true;
+    };
+    enableXonshIntegration = lib.mkEnableOption "Xonsh integration" // {
+      default = true;
+    };
+
     interactiveOnly =
       lib.mkEnableOption ''
         starship only when the shell is interactive.
@@ -110,7 +123,7 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
-    programs.bash.${initOption} = ''
+    programs.bash.${initOption} = lib.mkIf cfg.enableBashIntegration ''
       if [[ $TERM != "dumb" ]]; then
         # don't set STARSHIP_CONFIG automatically if there's a user-specified
         # config file.  starship appears to use a hardcoded config location
@@ -123,7 +136,7 @@ in
       fi
     '';
 
-    programs.fish.${initOption} = ''
+    programs.fish.${initOption} = lib.mkIf cfg.enableFishIntegration ''
       if test "$TERM" != "dumb"
         # don't set STARSHIP_CONFIG automatically if there's a user-specified
         # config file.  starship appears to use a hardcoded config location
@@ -148,7 +161,7 @@ in
       end
     '';
 
-    programs.zsh.${initOption} = ''
+    programs.zsh.${initOption} = lib.mkIf cfg.enableZshIntegration ''
       if [[ $TERM != "dumb" ]]; then
         # don't set STARSHIP_CONFIG automatically if there's a user-specified
         # config file.  starship appears to use a hardcoded config location
@@ -162,7 +175,7 @@ in
     '';
 
     # use `config` instead of `${initOption}` because `programs.xonsh` doesn't have `shellInit` or `promptInit`
-    programs.xonsh.config = ''
+    programs.xonsh.config = lib.mkIf cfg.enableXonshIntegration ''
       if $TERM != "dumb":
         # don't set STARSHIP_CONFIG automatically if there's a user-specified
         # config file.  starship appears to use a hardcoded config location
