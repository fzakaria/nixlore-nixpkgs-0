From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/influxdb: use `mkIf`s rather than `optionalAttrs`
Date: Mon, 26 Jan 2026 21:23:28 +0000
Message-ID: <484156.patch.5772a253ed40@nixpkgs.nixlore.dev>
In-Reply-To: <484156@nixpkgs.nixlore.dev>
References: <484156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484156/commits/5772a253ed4045386b1ec3e32cf6c95f30e23895
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/influxdb.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index 6af19beedf70..045eb4d95d1d 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -188,7 +188,7 @@ in
         '';
     };
 
-    users.users = lib.optionalAttrs (cfg.user == "influxdb") {
+    users.users = lib.mkIf (cfg.user == "influxdb") {
       influxdb = {
         uid = config.ids.uids.influxdb;
         group = "influxdb";
@@ -196,7 +196,7 @@ in
       };
     };
 
-    users.groups = lib.optionalAttrs (cfg.group == "influxdb") {
+    users.groups = lib.mkIf (cfg.group == "influxdb") {
       influxdb.gid = config.ids.gids.influxdb;
     };
   };
