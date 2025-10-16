From: "Julian Jacobi" <julian.jacobi@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add fastnetmon_web_api systemd service
Date: Thu, 16 Oct 2025 11:44:02 +0000
Message-ID: <452563.patch.342436c5f8ed@nixpkgs.nixlore.dev>
In-Reply-To: <452563@nixpkgs.nixlore.dev>
References: <452563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452563/commits/342436c5f8ed7712baff9906f08300958fae2619
X-GitHub-Login: JulianJacobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/fastnetmon-advanced.nix        | 27 +++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
index c57b5a6b6600..5a74757197e9 100644
--- a/nixos/modules/services/networking/fastnetmon-advanced.nix
+++ b/nixos/modules/services/networking/fastnetmon-advanced.nix
@@ -70,6 +70,8 @@ in
   options.services.fastnetmon-advanced = with lib; {
     enable = mkEnableOption "the fastnetmon-advanced DDoS Protection daemon";
 
+    enableWebApi = mkEnableOption "the fastnetmon-advanced DDoS Protection web API daemon";
+
     settings = mkOption {
       description = ''
         Extra configuration options to declaratively load into FastNetMon Advanced.
@@ -170,6 +172,31 @@ in
         };
       };
 
+      systemd.services.fastnetmon_web_api = lib.mkIf cfg.enableWebApi {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "fastnetmon.service" ];
+        unitConfig = {
+          # Disable logic which shuts service when we do too many restarts
+          # We do restarts from sudo fcli commit and it's expected that we may have many restarts
+          # Details: https://github.com/systemd/systemd/issues/2416
+          StartLimitInterval = 0;
+        };
+        serviceConfig = {
+          ExecStart = "${pkgs.fastnetmon-advanced}/bin/fcli";
+
+          Restart = "on-failure";
+          RestartSec = "5s";
+        };
+        environment = {
+          HTTP_API_MODE = "on";
+          API_HOST = "127.0.0.1";
+        };
+      };
+
+      systemd.tmpfiles.rules = lib.mkIf cfg.enableWebApi [
+        "d /var/log/fastnetmon 0755 root root"
+      ];
+
       security.polkit.enable = true;
       security.polkit.extraConfig = ''
         polkit.addRule(function(action, subject) {
