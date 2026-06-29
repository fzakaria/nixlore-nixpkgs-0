From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/nix-daemon: Add daemon.enable option and assertions
Date: Mon, 29 Jun 2026 16:32:42 +0000
Message-ID: <536721.patch.80958945e2c2@nixpkgs.nixlore.dev>
In-Reply-To: <536721@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721/commits/80958945e2c297deba63401858401acf914acfe2
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/lix.nix               | 11 ++++++++++-
 nixos/modules/services/system/nix-daemon.nix | 19 ++++++++++++++++++-
 2 files changed, 28 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
index d08a70a00510..4c8da7e994ce 100644
--- a/nixos/modules/programs/lix.nix
+++ b/nixos/modules/programs/lix.nix
@@ -32,7 +32,16 @@ let
 in
 
 {
-  config = lib.mkIf (cfg.enable && nixPackage.pname == "lix") {
+  config = lib.mkIf (cfg.daemon.enable && nixPackage.pname == "lix") {
+    assertions = [
+      {
+        assertion = cfg.enable;
+        message = ''
+          Enabling the Lix Daemon requires also enabling Nix (config.nix.enable = true).
+        '';
+      }
+    ];
+
     # Require the tun kernel module for pasta, can be disabled if pasta is not used.
     boot.kernelModules.tun = lib.mkDefault true;
 
diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index bc489a738d4c..ee9dfdec898a 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -146,6 +146,15 @@ in
 
     nix = {
 
+      daemon.enable = lib.mkOption {
+        type = lib.types.bool;
+        default = config.nix.enable;
+        defaultText = lib.literalExpression "config.nix.enable";
+        description = ''
+          Whether to enable the Nix Daemon.
+        '';
+      };
+
       daemonUser = lib.mkOption {
         type = lib.types.str;
         default = "root";
@@ -249,7 +258,15 @@ in
 
   ###### implementation
 
-  config = lib.mkIf (cfg.enable && nixPackage.pname != "lix") {
+  config = lib.mkIf (cfg.daemon.enable && nixPackage.pname != "lix") {
+    assertions = [
+      {
+        assertion = cfg.enable;
+        message = ''
+          Enabling the Nix Daemon requires also enabling Nix (config.nix.enable = true).
+        '';
+      }
+    ];
 
     systemd.packages = [ nixPackage ];
 
