From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] WIP: module changes for cygwin compatibility
Date: Tue, 30 Sep 2025 16:23:36 +0000
Message-ID: <447520.patch.e99eb7954707@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/e99eb7954707fcee25a840f071cb6cc9d7173e1e
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix                 | 6 +++++-
 nixos/modules/system/boot/systemd.nix          | 6 +++++-
 nixos/modules/system/boot/systemd/tmpfiles.nix | 2 +-
 nixos/modules/system/boot/systemd/user.nix     | 2 +-
 4 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 176a8e4c79eb..243ee343db82 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1656,6 +1656,10 @@ in
 
   options = {
 
+    security.pam.enable = lib.mkEnableOption "enable pam" // {
+      default = true;
+    };
+
     security.pam.package = lib.mkPackageOption pkgs "pam" { };
 
     security.pam.loginLimits = lib.mkOption {
@@ -2277,7 +2281,7 @@ in
 
   ###### implementation
 
-  config = {
+  config = lib.mkIf config.security.pam.enable {
     assertions = [
       {
         assertion = config.users.motd == "" || config.users.motdFile == null;
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 7a606afcdd9d..f76c6860f697 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -240,6 +240,10 @@ in
 
   options.systemd = {
 
+    enable = mkEnableOption "enable systemd" // {
+      default = true;
+    };
+
     package = mkPackageOption pkgs "systemd" { };
 
     enableStrictShellChecks = mkEnableOption "" // {
@@ -484,7 +488,7 @@ in
 
   ###### implementation
 
-  config = {
+  config = mkIf cfg.enable {
 
     warnings =
       let
diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 12eca48f945d..8b34ba7cf28d 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -192,7 +192,7 @@ in
     };
   };
 
-  config = {
+  config = lib.mkIf config.systemd.enable {
     warnings =
       let
         paths = lib.filter (path: path != null && lib.hasPrefix "/etc/tmpfiles.d/" path) (
diff --git a/nixos/modules/system/boot/systemd/user.nix b/nixos/modules/system/boot/systemd/user.nix
index d9a9631fba92..f9f52cc64036 100644
--- a/nixos/modules/system/boot/systemd/user.nix
+++ b/nixos/modules/system/boot/systemd/user.nix
@@ -191,7 +191,7 @@ in
     };
   };
 
-  config = {
+  config = lib.mkIf config.systemd.enable {
     systemd.additionalUpstreamSystemUnits = [
       "user.slice"
     ];
