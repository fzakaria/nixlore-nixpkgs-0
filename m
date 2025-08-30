From: "flakeuser" <2792697+Jdogzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/photoprism: add run config options
Date: Sat, 30 Aug 2025 01:32:05 +0000
Message-ID: <438467.patch.af4ba50fbfc4@nixpkgs.nixlore.dev>
In-Reply-To: <438467@nixpkgs.nixlore.dev>
References: <438467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438467/commits/af4ba50fbfc4c1abee31db65754c701aed777e95
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/photoprism.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
index cb10d64bed7e..3dc86699e547 100644
--- a/nixos/modules/services/web-apps/photoprism.nix
+++ b/nixos/modules/services/web-apps/photoprism.nix
@@ -81,6 +81,18 @@ in
       '';
     };
 
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "photoprism";
+      description = "User under which photoprism runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "photoprism";
+      description = "Group under which photoprism runs.";
+    };
+
     package = lib.mkPackageOption pkgs "photoprism" { };
 
     settings = lib.mkOption {
@@ -102,11 +114,11 @@ in
 
       serviceConfig = {
         Restart = "on-failure";
-        User = "photoprism";
-        Group = "photoprism";
+        User = cfg.user;
+        Group = cfg.group;
         DynamicUser = true;
         StateDirectory = "photoprism";
-        WorkingDirectory = "/var/lib/photoprism";
+        WorkingDirectory = cfg.storagePath;
         RuntimeDirectory = "photoprism";
         ReadWritePaths = [
           cfg.originalsPath
