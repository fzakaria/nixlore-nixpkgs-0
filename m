From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/config/sysfs: run treefmt
Date: Mon, 22 Sep 2025 05:03:08 +0000
Message-ID: <445143.patch.e57161284326@nixpkgs.nixlore.dev>
In-Reply-To: <445143@nixpkgs.nixlore.dev>
References: <445143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445143/commits/e571612843268339b6ef7146b4300f9cc8d2b01a
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked from commit f96d58f0c8c9fead0b818fb4034c99baefd80c76)
---
 nixos/modules/config/sysfs.nix | 41 +++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/config/sysfs.nix b/nixos/modules/config/sysfs.nix
index 7be2070684b2..a8cb283c5d0c 100644
--- a/nixos/modules/config/sysfs.nix
+++ b/nixos/modules/config/sysfs.nix
@@ -191,27 +191,26 @@ in
 
   config = lib.mkIf (cfg != { }) {
     systemd = {
-      paths =
-        {
-          "nixos-sysfs@" = {
-            description = "/%I attribute watcher";
-            pathConfig.PathExistsGlob = "/%I";
-            unitConfig.DefaultDependencies = false;
-          };
-        }
-        // listToAttrs (
-          mapAttrsToListRecursive (
-            p: v:
-            if v == null then
-              [ ]
-            else
-              nameValuePair "nixos-sysfs@${escapeSystemdPath (mkPath p)}" {
-                overrideStrategy = "asDropin";
-                wantedBy = [ "sysinit.target" ];
-                before = [ "sysinit.target" ];
-              }
-          ) cfg
-        );
+      paths = {
+        "nixos-sysfs@" = {
+          description = "/%I attribute watcher";
+          pathConfig.PathExistsGlob = "/%I";
+          unitConfig.DefaultDependencies = false;
+        };
+      }
+      // listToAttrs (
+        mapAttrsToListRecursive (
+          p: v:
+          if v == null then
+            [ ]
+          else
+            nameValuePair "nixos-sysfs@${escapeSystemdPath (mkPath p)}" {
+              overrideStrategy = "asDropin";
+              wantedBy = [ "sysinit.target" ];
+              before = [ "sysinit.target" ];
+            }
+        ) cfg
+      );
 
       services."nixos-sysfs@" = {
         description = "/%I attribute setter";
