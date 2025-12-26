From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: add netdata to system path
Date: Fri, 26 Dec 2025 03:11:56 +0000
Message-ID: <474234.patch.24dfc7b41ca3@nixpkgs.nixlore.dev>
In-Reply-To: <474234@nixpkgs.nixlore.dev>
References: <474234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474234/commits/24dfc7b41ca3b8896d41413766ba059fe204f3c7
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 6c53a3bb8315..6f107a2fd5b8 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -266,8 +266,17 @@ in
     services.netdata.configDir.".opt-out-from-anonymous-statistics" = lib.mkIf (
       !cfg.enableAnalyticsReporting
     ) (pkgs.writeText ".opt-out-from-anonymous-statistics" "");
-    environment.etc."netdata/netdata.conf".source = configFile;
-    environment.etc."netdata/conf.d".source = configDirectory;
+
+    environment = {
+      etc = {
+        "netdata/netdata.conf".source = configFile;
+        "netdata/conf.d".source = configDirectory;
+      };
+
+      systemPackages = [
+        cfg.package
+      ];
+    };
 
     systemd.tmpfiles.settings = lib.mkIf cfg.package.withNdsudo {
       "95-netdata-ndsudo" = {
