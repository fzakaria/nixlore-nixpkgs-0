From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/displayManager: interpolate option paths in docs + errors
Date: Tue, 02 Jun 2026 17:45:18 +0000
Message-ID: <527225.patch.a3a6ad305ffb@nixpkgs.nixlore.dev>
In-Reply-To: <527225@nixpkgs.nixlore.dev>
References: <527225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527225/commits/a3a6ad305ffb21328c8e4bc1a8a46e7d6b856d37
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 418db90e7cc6..e3eb882ec2f8 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -1,5 +1,6 @@
 {
   config,
+  options,
   lib,
   pkgs,
   ...
@@ -7,6 +8,7 @@
 
 let
   cfg = config.services.displayManager;
+  opts = options.services.displayManager;
 
   installedSessions =
     pkgs.runCommand "desktops"
@@ -79,7 +81,7 @@ in
                 default = config.user != null;
                 defaultText = lib.literalExpression "config.${options.user} != null";
                 description = ''
-                  Automatically log in as {option}`autoLogin.user`.
+                  Automatically log in as {option}`${options.user}`.
                 '';
               };
 
@@ -185,14 +187,14 @@ in
       {
         assertion = cfg.autoLogin.enable -> cfg.autoLogin.user != null;
         message = ''
-          services.displayManager.autoLogin.enable requires services.displayManager.autoLogin.user to be set
+          `${opts.autoLogin}.enable` requires `${opts.autoLogin}.user` to be set
         '';
       }
       {
         assertion = cfg.defaultSession == null || lib.elem cfg.defaultSession cfg.sessionData.sessionNames;
         message = ''
           Default graphical session, '${toString cfg.defaultSession}', not found.
-          Valid names for 'services.displayManager.defaultSession' are:
+          Valid names for `${opts.defaultSession}` are:
             ${lib.concatStringsSep "\n    " cfg.sessionData.sessionNames}
         '';
       }
