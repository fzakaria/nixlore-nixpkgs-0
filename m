From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/displayManager: improve defaultSession error
Date: Tue, 02 Jun 2026 17:45:19 +0000
Message-ID: <527225.patch.860db540f81d@nixpkgs.nixlore.dev>
In-Reply-To: <527225@nixpkgs.nixlore.dev>
References: <527225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527225/commits/860db540f81d7adf60d51f6453c804df2a34b670
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index e3eb882ec2f8..20261704b488 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -10,6 +10,8 @@ let
   cfg = config.services.displayManager;
   opts = options.services.displayManager;
 
+  toPretty = lib.generators.toPretty { };
+
   installedSessions =
     pkgs.runCommand "desktops"
       {
@@ -193,9 +195,9 @@ in
       {
         assertion = cfg.defaultSession == null || lib.elem cfg.defaultSession cfg.sessionData.sessionNames;
         message = ''
-          Default graphical session, '${toString cfg.defaultSession}', not found.
+          Default graphical session, ${toPretty cfg.defaultSession}, not found. Definitions:${lib.options.showDefs opts.defaultSession.definitionsWithLocations}.
           Valid names for `${opts.defaultSession}` are:
-            ${lib.concatStringsSep "\n    " cfg.sessionData.sessionNames}
+              ${lib.concatMapStringsSep "\n    " toPretty cfg.sessionData.sessionNames}
         '';
       }
     ];
