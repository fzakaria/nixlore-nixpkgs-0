From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/power-management: add bootCommands option and adjust examples
Date: Tue, 30 Sep 2025 09:13:39 +0000
Message-ID: <447426.patch.59aab770201b@nixpkgs.nixlore.dev>
In-Reply-To: <447426@nixpkgs.nixlore.dev>
References: <447426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447426/commits/59aab770201ba9f1a7ca00213834b3a4caff649e
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add new bootCommands option:
  - runs the specified commands once after boot
  - runs before powerUpCommands
- adjusted some example commands to avoid duplicates
---
 nixos/modules/config/power-management.nix | 27 ++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/power-management.nix b/nixos/modules/config/power-management.nix
index 8fc4e5329591..47b3ad908f0a 100644
--- a/nixos/modules/config/power-management.nix
+++ b/nixos/modules/config/power-management.nix
@@ -25,6 +25,9 @@ in
       resumeCommands = lib.mkOption {
         type = lib.types.lines;
         default = "";
+        example = lib.literalExpression ''
+          "''${pkgs.util-linux}/bin/rfkill unblock all"
+        '';
         description = "Commands executed after the system resumes from suspend-to-RAM.";
       };
 
@@ -32,7 +35,7 @@ in
         type = lib.types.lines;
         default = "";
         example = lib.literalExpression ''
-          "''${pkgs.hdparm}/sbin/hdparm -B 255 /dev/sda"
+          "''${pkgs.powertop}/bin/powertop --auto-tune"
         '';
         description = ''
           Commands executed when the machine powers up.  That is,
@@ -54,6 +57,18 @@ in
         '';
       };
 
+      bootCommands = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        example = lib.literalExpression ''
+          "''${pkgs.networkmanager}/bin/nmcli radio wifi on"
+        '';
+        description = ''
+          Commands executed only once after initial boot.
+          These commands are executed before `powerUpCommands`.
+        '';
+      };
+
     };
 
   };
@@ -120,19 +135,21 @@ in
         unitConfig.DefaultDependencies = false;
       };
 
+      # Service executed after boot
       post-boot = {
-        description = "Post-boot Actions";
+        description = "Post-Boot Actions";
         # It's not well defined at what point in the bootup sequence this should run
         # we should eventually just remove this.
         wantedBy = [ "multi-user.target" ];
         restartIfChanged = false;
+        script = ''
+          ${cfg.bootCommands}
+          ${cfg.powerUpCommands}
+        '';
         serviceConfig = {
           Type = "oneshot";
           RemainAfterExit = true;
         };
-        script = ''
-          ${cfg.powerUpCommands}
-        '';
       };
     };
 
