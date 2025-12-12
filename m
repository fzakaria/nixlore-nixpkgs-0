From: "Luana" <luana@luana.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/actual: Refactor dataDir so it's user-modifiable
Date: Fri, 12 Dec 2025 21:47:22 +0000
Message-ID: <470256.patch.e506f4feb927@nixpkgs.nixlore.dev>
In-Reply-To: <470256@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256/commits/e506f4feb927374c8322ae4c77e9a66b2676a485
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/actual.nix | 40 ++++++++++++++++++----
 1 file changed, 33 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index 0e0bd29c4236..29180036af9f 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -17,7 +17,6 @@ let
     ;
 
   cfg = config.services.actual;
-  dataDir = "/var/lib/actual";
 
   formatType = pkgs.formats.json { };
 in
@@ -53,12 +52,34 @@ in
             description = "The port to listen on";
             default = 3000;
           };
-        };
 
-        config = {
-          serverFiles = mkDefault "${dataDir}/server-files";
-          userFiles = mkDefault "${dataDir}/user-files";
-          dataDir = mkDefault dataDir;
+          dataDir = lib.mkOption {
+            type = lib.types.str;
+            default = "/var/lib/actual";
+            description = ''
+              Directory under which Actual runs and saves its data.
+
+              Changing this after you already have a working instance may make Actual fail to start, even if you move all files in the data dir. If migration is needed, refer to [this comment](https://github.com/actualbudget/actual/issues/3957#issuecomment-2567076794) for a fix.
+            '';
+          };
+
+          serverFiles = lib.mkOption {
+            type = lib.types.str;
+            default = "${cfg.settings.dataDir}/server-files";
+            defaultText = "\${cfg.settings.dataDir}/server-files";
+            description = ''
+              The server will put an account.sqlite file in this directory, which will contain the (hashed) server password, a list of all the budget files the server knows about, and the active session token (along with anything else the server may want to store in the future).
+            '';
+          };
+
+          userFiles = lib.mkOption {
+            type = lib.types.str;
+            default = "${cfg.settings.dataDir}/user-files";
+            defaultText = "\${cfg.settings.dataDir}/user-files";
+            description = ''
+              The server will put all the budget files in this directory as binary blobs.
+            '';
+          };
         };
       };
     };
@@ -85,7 +106,7 @@ in
         Group = "actual";
         StateDirectory = "actual";
         RuntimeDirectory = "actual";
-        WorkingDirectory = dataDir;
+        WorkingDirectory = cfg.settings.dataDir;
         LimitNOFILE = "1048576";
         PrivateTmp = true;
         PrivateDevices = true;
@@ -107,6 +128,11 @@ in
         ProtectProc = "invisible";
         ProcSubset = "pid";
         ProtectSystem = "strict";
+        ReadWritePaths = [
+          cfg.settings.dataDir
+          cfg.settings.serverFiles
+          cfg.settings.userFiles
+        ];
         RestrictAddressFamilies = [
           "AF_INET"
           "AF_INET6"
