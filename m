From: "Luana" <luana@luana.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/actual: Allow for user and group setting
Date: Fri, 12 Dec 2025 21:47:23 +0000
Message-ID: <470256.patch.3a535dc67f4e@nixpkgs.nixlore.dev>
In-Reply-To: <470256@nixpkgs.nixlore.dev>
References: <470256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470256/commits/3a535dc67f4e2f8d18eb33332aa96315b5512f88
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/actual.nix | 39 +++++++++++++++++++---
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/actual.nix b/nixos/modules/services/web-apps/actual.nix
index 29180036af9f..f51b0c9a0dba 100644
--- a/nixos/modules/services/web-apps/actual.nix
+++ b/nixos/modules/services/web-apps/actual.nix
@@ -31,6 +31,26 @@ in
       description = "Whether to open the firewall for the specified port.";
     };
 
+    user = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        User account under which Actual runs.
+
+        If null is specified (default), a temporary user will be created by systemd. Otherwise won't be automatically created by the service.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        Group account under which Actual runs.
+
+        If null is specified (default), a temporary user will be created by systemd. Otherwise won't be automatically created by the service.
+      '';
+    };
+
     settings = mkOption {
       default = { };
       description = ''
@@ -101,9 +121,6 @@ in
 
       serviceConfig = {
         ExecStart = getExe cfg.package;
-        DynamicUser = true;
-        User = "actual";
-        Group = "actual";
         StateDirectory = "actual";
         RuntimeDirectory = "actual";
         WorkingDirectory = cfg.settings.dataDir;
@@ -146,7 +163,21 @@ in
           "@pkey"
         ];
         UMask = "0077";
-      };
+      }
+      // (
+        if cfg.user != null then
+          {
+            DynamicUser = false;
+            Group = cfg.group;
+            User = cfg.user;
+          }
+        else
+          {
+            DynamicUser = true;
+            User = "actual";
+            Group = "actual";
+          }
+      );
     };
   };
 
