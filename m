From: "eveeifyeve" <kbkk7250@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: lib.services: init `process.runtimeDirectory`
Date: Fri, 21 Aug 2026 18:27:52 +0000
Message-ID: <555154.patch.2c155e851a8d@nixpkgs.nixlore.dev>
In-Reply-To: <555154@nixpkgs.nixlore.dev>
References: <555154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555154/commits/2c155e851a8d362e7b476463320624d4cd5b28e2
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/services/service.nix | 60 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index 20d74e1793b2..55071fbcfa39 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -37,6 +37,62 @@ let
       def // { value = lib.mkOrder unadornedFlagPriority def.value.content; }
     else
       def;
+
+  directoryType = types.nullOr (types.submodule {
+    options = {
+      path = mkOption {
+        type = types.str;
+        description = "Relative underlying service manager runtime directory path.";
+      };
+
+      # NOTE: probably want to be aware of https://github.com/NixOS/nixpkgs/issues/545287
+      user = mkOption {
+        type = types.bool;
+        default = false;
+        description = "The user that owns this directory.";
+      };
+      group = mkOption {
+        type = types.bool;
+        default = false;
+        description = "The group that owns this directory";
+      };
+
+      createOnStartup = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Creates the directory on process startup.";
+      };
+
+      removeOnShutdown = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Removes the directory upon process shutdown.";
+      };
+
+      cleanupInterval = mkOption {
+        type = types.nullOr (
+          types.submodule {
+            options = lib.genAttrs [
+              "secconds"
+              "minutes"
+              "hours"
+              "days"
+              "weeks"
+            ] (
+                name:
+                mkOption {
+                  type = types.int;
+                  default = 0;
+                  description = "Cleanup interval in ${name}.";
+                }
+              );
+          }
+        );
+        default = null;
+        description = "How often to clean up the directory when process is running. Set to null to disable.";
+      };
+    };
+  });
 in
 {
   # https://nixos.org/manual/nixos/unstable/#modular-services
@@ -188,6 +244,10 @@ in
           Command used for reloading in the underlying service manager to reload.
         '';
       };
+
+      runtimeDirectory = mkOption {
+        type = directoryType
+      };
     };
 
     notificationProtocol = mkOption {
