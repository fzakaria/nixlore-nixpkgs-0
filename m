From: "Markus Grimm" <grimm@magazino.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Avoid double negation
Date: Mon, 29 Sep 2025 09:46:40 +0000
Message-ID: <447125.patch.ed75ae95a837@nixpkgs.nixlore.dev>
In-Reply-To: <447125@nixpkgs.nixlore.dev>
References: <447125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447125/commits/ed75ae95a837a31d2cfb13eab7ead6be1c29d58c
X-GitHub-Login: mgrrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/amazon-ssm-agent.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/amazon-ssm-agent.nix b/nixos/modules/services/misc/amazon-ssm-agent.nix
index ebfd7f39ae12..97e2e64aed8b 100644
--- a/nixos/modules/services/misc/amazon-ssm-agent.nix
+++ b/nixos/modules/services/misc/amazon-ssm-agent.nix
@@ -43,7 +43,11 @@ in
 
   options.services.amazon-ssm-agent = {
     enable = lib.mkEnableOption "Amazon SSM agent";
-    disableSudoersRule = lib.mkEnableOption "Whether to disable automatic generation of sudoers entry";
+    enableSudoersRule = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = "automatic generation of sudoers entry";
+    };
     package = lib.mkPackageOption pkgs "amazon-ssm-agent" { };
   };
 
@@ -75,7 +79,7 @@ in
 
     # Add user that Session Manager needs, and give it sudo.
     # This is consistent with Amazon Linux 2 images.
-    security = lib.mkIf (!cfg.disableSudoersRule) {
+    security = lib.mkIf cfg.enableSudoersRule {
       sudo.extraRules = [ sudoRule ];
       sudo-rs.extraRules = [ sudoRule ];
     };
