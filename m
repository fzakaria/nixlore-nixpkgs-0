From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/isolate: add a readonly finalPackage option for config wrapper
Date: Sun, 27 Sep 2026 00:09:20 +0000
Message-ID: <567288.patch.462e436821f5@nixpkgs.nixlore.dev>
In-Reply-To: <567288@nixpkgs.nixlore.dev>
References: <567288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567288/commits/462e436821f55f03547567ea3475c5dadea90616
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easy to create security wrappers around isolate if someone doesn't want to run everything with sudo
---
 nixos/modules/security/isolate.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/isolate.nix b/nixos/modules/security/isolate.nix
index 38582281b588..5060d43b9d61 100644
--- a/nixos/modules/security/isolate.nix
+++ b/nixos/modules/security/isolate.nix
@@ -40,6 +40,8 @@ let
       wrapProgram $out/bin/isolate-cg-keeper \
         --set ISOLATE_CONFIG_FILE ${configFile}
     '';
+
+    meta = cfg.package.meta;
   };
 in
 {
@@ -50,6 +52,14 @@ in
 
     package = mkPackageOption pkgs "isolate" { };
 
+    finalPackage = mkOption {
+      type = types.package;
+      readOnly = true;
+      description = ''
+        The final isolate package with the generated configuration applied.
+      '';
+    };
+
     boxRoot = mkOption {
       type = types.path;
       default = "/var/lib/isolate/boxes";
@@ -121,8 +131,10 @@ in
   };
 
   config = mkIf cfg.enable {
+    security.isolate.finalPackage = isolate;
+
     environment.systemPackages = [
-      isolate
+      cfg.finalPackage
     ];
 
     systemd.services.isolate = {
@@ -131,7 +143,7 @@ in
       documentation = [ "man:isolate(1)" ];
       serviceConfig = {
         Type = "notify";
-        ExecStart = "${isolate}/bin/isolate-cg-keeper";
+        ExecStart = lib.getExe' cfg.finalPackage "isolate-cg-keeper";
         Slice = "isolate.slice";
         Delegate = true;
       };
