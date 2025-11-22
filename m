From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/programs/fish: cleanup formatting
Date: Sat, 22 Nov 2025 18:31:33 +0000
Message-ID: <464063.patch.713857fff6a5@nixpkgs.nixlore.dev>
In-Reply-To: <464063@nixpkgs.nixlore.dev>
References: <464063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464063/commits/713857fff6a57661fca973a5a3a72b8a66e41b62
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index b6d523d52f57..288e2875586d 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -7,7 +7,6 @@
 
 let
   cfge = config.environment;
-
   cfg = config.programs.fish;
 
   fishAbbrs = lib.concatStringsSep "\n" (
@@ -21,9 +20,7 @@ let
   );
 
   envShellInit = pkgs.writeText "shellInit" cfge.shellInit;
-
   envLoginShellInit = pkgs.writeText "loginShellInit" cfge.loginShellInit;
-
   envInteractiveShellInit = pkgs.writeText "interactiveShellInit" cfge.interactiveShellInit;
 
   # Need to use --no-config to prevent fish_indent from trying to read from config
@@ -52,7 +49,6 @@ let
     pkgs.runCommandLocal "${name}.fish" {
       nativeBuildInputs = [ pkgs.babelfish ];
     } "babelfish < ${path} > $out;";
-
 in
 {
   options = {
