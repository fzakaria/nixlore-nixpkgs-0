From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] nixos/television: use pre-generated completions with keybindings
Date: Sun, 14 Dec 2025 03:00:56 +0000
Message-ID: <470595.patch.6d0f63344e65@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/6d0f63344e655c6c20f7cf2114c92fefdc23e84e
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/television.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/television.nix b/nixos/modules/programs/television.nix
index 1989df2b925b..51685f04d733 100644
--- a/nixos/modules/programs/television.nix
+++ b/nixos/modules/programs/television.nix
@@ -7,7 +7,6 @@
 let
   inherit (lib.options) mkEnableOption mkPackageOption;
   inherit (lib.modules) mkIf;
-  inherit (lib.meta) getExe;
 
   cfg = config.programs.television;
 in
@@ -26,13 +25,13 @@ in
 
     programs = {
       zsh.interactiveShellInit = mkIf cfg.enableZshIntegration ''
-        eval "$(${getExe cfg.package} init zsh)"
+        source ${cfg.package}/share/television/completion.zsh
       '';
       bash.interactiveShellInit = mkIf cfg.enableBashIntegration ''
-        eval "$(${getExe cfg.package} init bash)"
+        source ${cfg.package}/share/television/completion.bash
       '';
       fish.interactiveShellInit = mkIf cfg.enableFishIntegration ''
-        ${getExe cfg.package} init fish | source
+        source ${cfg.package}/share/television/completion.fish
       '';
     };
 
