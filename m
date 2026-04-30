From: "Julius Foitzik" <info@accountr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/step-ca: add flag to enable debug logging
Date: Thu, 30 Apr 2026 14:25:01 +0000
Message-ID: <515081.patch.c9ee3ae76441@nixpkgs.nixlore.dev>
In-Reply-To: <515081@nixpkgs.nixlore.dev>
References: <515081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515081/commits/c9ee3ae76441294b31d8db524fb1297a9295bbb3
X-GitHub-Login: daemonfire300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow to conventiently enable debug logs (https://smallstep.com/docs/step-ca/configuration/#environment-variables) via service module.
---
 nixos/modules/services/security/step-ca.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index d92900b7220b..7888a6e416b5 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -16,6 +16,15 @@ in
       enable = lib.mkEnableOption "the smallstep certificate authority server";
       openFirewall = lib.mkEnableOption "opening the certificate authority server port";
       package = lib.mkPackageOption pkgs "step-ca" { };
+      enableDebugLog = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        example = true;
+        description = ''
+          Sets the environment variable to run step-ca with debug logging by adding `STEPDEBUG = "1"` to
+          {option}`systemd.step-ca.environment`.
+        '';
+      };
       address = lib.mkOption {
         type = lib.types.str;
         example = "127.0.0.1";
@@ -93,6 +102,9 @@ in
         unitConfig = {
           ConditionFileNotEmpty = ""; # override upstream
         };
+        environment = lib.mkIf (cfg.enableDebugLog) {
+          STEPDEBUG = "1";
+        };
         serviceConfig = {
           Type = "notify";
           User = "step-ca";
