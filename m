From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/influxdb: rename default config section: cluster -> coordinator
Date: Sun, 18 Jan 2026 15:45:07 +0000
Message-ID: <481350.patch.33a06a6ff32b@nixpkgs.nixlore.dev>
In-Reply-To: <481350@nixpkgs.nixlore.dev>
References: <481350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481350/commits/33a06a6ff32bbcbf9b21e14cc3c7188afca965ac
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Influxdb currently gives the following warning on every start:

```
deprecated config option [cluster] replaced with [coordinator]; [cluster] will not be supported in a future release
```

Fix this by renaming the cluster section accordingly.

Removed the `shard-writer-timeout` setting. It seems to have been a thing in v0.9 but has been missing in the manual from v1.0 on.

Added an assertion because influxdb won't start if both sections are present.
---
 nixos/modules/services/databases/influxdb.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/databases/influxdb.nix b/nixos/modules/services/databases/influxdb.nix
index bb07dd16bb58..626960f8fb74 100644
--- a/nixos/modules/services/databases/influxdb.nix
+++ b/nixos/modules/services/databases/influxdb.nix
@@ -69,8 +69,7 @@ in
                 wal-partition-flush-delay = "2s";
               };
 
-              cluster = mkAllOptionDefault {
-                shard-writer-timeout = "5s";
+              coordinator = mkAllOptionDefault {
                 write-timeout = "5s";
               };
 
@@ -157,6 +156,13 @@ in
 
   config = lib.mkIf config.services.influxdb.enable {
 
+    assertions = [
+      {
+        assertion = !(cfg.settings ? cluster);
+        message = "services.influxdb.settings.cluster was renamed to services.influxdb.settings.coordinator";
+      }
+    ];
+
     systemd.tmpfiles.rules = [
       "d '${cfg.dataDir}' 0770 ${cfg.user} ${cfg.group} - -"
     ];
