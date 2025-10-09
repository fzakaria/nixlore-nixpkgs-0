From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] nixos/selfoss: move dir creation out of start script
Date: Thu, 09 Oct 2025 10:01:55 +0000
Message-ID: <450232.patch.dc4cd904b590@nixpkgs.nixlore.dev>
In-Reply-To: <450232@nixpkgs.nixlore.dev>
References: <450232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450232/commits/dc4cd904b5904808276d6e54df1c9aad9399bbaf
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/selfoss.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
index 6c1d4a0f46e5..14dc44f911ed 100644
--- a/nixos/modules/services/web-apps/selfoss.nix
+++ b/nixos/modules/services/web-apps/selfoss.nix
@@ -140,11 +140,13 @@ in
     };
 
     systemd.services.selfoss-config = {
-      serviceConfig.Type = "oneshot";
+      serviceConfig = {
+        Type = "oneshot";
+        StateDirectory = [ (baseNameOf dataDir) ];
+        StateDirectoryMode = "0755";
+        WorkingDirectory = dataDir;
+      };
       script = ''
-        mkdir -m 755 -p ${dataDir}
-        cd ${dataDir}
-
         # Delete all but the "data" folder
         ls | grep -v data | while read line; do rm -rf $line; done || true
 
@@ -164,6 +166,7 @@ in
     systemd.services.selfoss-update = {
       serviceConfig = {
         ExecStart = "${pkgs.php83}/bin/php ${dataDir}/cliupdate.php";
+        StateDirectory = [ (baseNameOf dataDir) ];
         User = "${cfg.user}";
       };
       startAt = "hourly";
