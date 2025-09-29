From: "Markus Grimm" <grimm@magazino.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Allow disabling the sudoers rule of SSM
Date: Mon, 29 Sep 2025 09:46:39 +0000
Message-ID: <447125.patch.3793f1c53b3c@nixpkgs.nixlore.dev>
In-Reply-To: <447125@nixpkgs.nixlore.dev>
References: <447125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447125/commits/3793f1c53b3c82b44b60fb2620a9358912559b97
X-GitHub-Login: mgrrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/amazon-ssm-agent.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/amazon-ssm-agent.nix b/nixos/modules/services/misc/amazon-ssm-agent.nix
index e95bea72c7d7..ebfd7f39ae12 100644
--- a/nixos/modules/services/misc/amazon-ssm-agent.nix
+++ b/nixos/modules/services/misc/amazon-ssm-agent.nix
@@ -43,6 +43,7 @@ in
 
   options.services.amazon-ssm-agent = {
     enable = lib.mkEnableOption "Amazon SSM agent";
+    disableSudoersRule = lib.mkEnableOption "Whether to disable automatic generation of sudoers entry";
     package = lib.mkPackageOption pkgs "amazon-ssm-agent" { };
   };
 
@@ -74,8 +75,10 @@ in
 
     # Add user that Session Manager needs, and give it sudo.
     # This is consistent with Amazon Linux 2 images.
-    security.sudo.extraRules = [ sudoRule ];
-    security.sudo-rs.extraRules = [ sudoRule ];
+    security = lib.mkIf (!cfg.disableSudoersRule) {
+      sudo.extraRules = [ sudoRule ];
+      sudo-rs.extraRules = [ sudoRule ];
+    };
 
     # On Amazon Linux 2 images, the ssm-user user is pretty much a
     # normal user with its own group. We do the same.
