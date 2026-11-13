From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: use mkEnableOption for nixos options that manually do basically the same (1)
Date: Fri, 13 Nov 2026 19:52:29 +0000
Message-ID: <587816.patch.3a63bce3a8cd@nixpkgs.nixlore.dev>
In-Reply-To: <587816@nixpkgs.nixlore.dev>
References: <587816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587816/commits/3a63bce3a8cd6d8a36f75574c178eb7560a994c6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some of them don't change at all, others only get a . added to the end of the description

reproduce with:
```fish
for file in (rg -U 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable [^"]*";)){4}\s+\}' nixos/modules --files-with-matches)
    sd -A 'mkOption \{\s+(\s*(type = ((with )?(lib\.)?types(\.|; ))bool;|default = false;|example = true;|description = "Whether to enable ([^"]*)";)){4}\s+\}' 'mkEnableOption "$7"' $file
    sd 'mkEnableOption "(.*[^.]+)\."' 'mkEnableOption "$1"' $file
end
```
---
 nixos/modules/services/games/pumpkin.nix      | 21 +++----------------
 nixos/modules/services/mail/postfix.nix       |  7 +------
 .../services/web-apps/libretranslate.nix      |  7 +------
 3 files changed, 5 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
index 115ef8a3ca8e..89a45aa3266b 100644
--- a/nixos/modules/services/games/pumpkin.nix
+++ b/nixos/modules/services/games/pumpkin.nix
@@ -458,19 +458,9 @@ in
             };
 
             proxy = {
-              enabled = lib.mkOption {
-                type = lib.types.bool;
-                default = false;
-                description = "Whether to enable proxy (Velocity/BungeeCord) support.";
-                example = true;
-              };
+              enabled = lib.mkEnableOption "proxy (Velocity/BungeeCord) support";
               velocity = {
-                enabled = lib.mkOption {
-                  type = lib.types.bool;
-                  default = false;
-                  description = "Whether to enable the Velocity modern forwarding protocol.";
-                  example = true;
-                };
+                enabled = lib.mkEnableOption "the Velocity modern forwarding protocol";
                 secretFile = lib.mkOption {
                   type = lib.types.nullOr lib.types.path;
                   default = null;
@@ -484,12 +474,7 @@ in
                   example = "/run/secrets/pumpkin-velocity-secret";
                 };
               };
-              bungeecord.enabled = lib.mkOption {
-                type = lib.types.bool;
-                default = false;
-                description = "Whether to enable BungeeCord IP forwarding.";
-                example = true;
-              };
+              bungeecord.enabled = lib.mkEnableOption "BungeeCord IP forwarding";
             };
 
             lan_broadcast.enabled = lib.mkOption {
diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index cfc6a08895d1..c146e900ccd6 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -833,12 +833,7 @@ in
         description = "Extra lines to append to the generated master.cf file.";
       };
 
-      enableHeaderChecks = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        example = true;
-        description = "Whether to enable postfix header checks";
-      };
+      enableHeaderChecks = lib.mkEnableOption "postfix header checks";
 
       headerChecks = lib.mkOption {
         type = lib.types.listOf (lib.types.submodule headerCheckOptions);
diff --git a/nixos/modules/services/web-apps/libretranslate.nix b/nixos/modules/services/web-apps/libretranslate.nix
index b243f42e8100..a874aef1be8f 100644
--- a/nixos/modules/services/web-apps/libretranslate.nix
+++ b/nixos/modules/services/web-apps/libretranslate.nix
@@ -63,12 +63,7 @@ in
         description = "Set number of threads.";
       };
 
-      enableApiKeys = lib.mkOption {
-        type = lib.types.bool;
-        default = false;
-        example = true;
-        description = "Whether to enable the API keys database.";
-      };
+      enableApiKeys = lib.mkEnableOption "the API keys database";
 
       disableWebUI = lib.mkOption {
         type = lib.types.bool;
