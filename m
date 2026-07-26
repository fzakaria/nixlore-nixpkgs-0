From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/authelia: Only check assertions on enabled instances
Date: Sun, 26 Jul 2026 07:22:13 +0000
Message-ID: <545867.patch.340342443b6c@nixpkgs.nixlore.dev>
In-Reply-To: <545867@nixpkgs.nixlore.dev>
References: <545867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545867/commits/340342443b6cb9d0f9fda50e6dd9efe26b0f69bc
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/authelia.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index 5fe0d6bc23e3..d116424cc93b 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -457,11 +457,11 @@ in
           group = instance.group;
         };
       };
-      instances = lib.attrValues cfg.instances;
+      enabledInstances = lib.filterAttrs (name: instance: instance.enable) cfg.instances;
     in
     {
       assertions = lib.flatten (
-        lib.flip lib.mapAttrsToList cfg.instances (
+        lib.flip lib.mapAttrsToList enabledInstances (
           name: instance: [
             {
               assertion =
@@ -482,15 +482,12 @@ in
       );
 
       systemd.services = lib.mkMerge (
-        map (
-          instance:
-          lib.mkIf instance.enable {
-            ${autheliaName instance.name} = mkInstanceServiceConfig instance;
-          }
-        ) instances
+        map (instance: {
+          ${autheliaName instance.name} = mkInstanceServiceConfig instance;
+        }) (lib.attrValues enabledInstances)
       );
       users = lib.mkMerge (
-        map (instance: lib.mkIf instance.enable (mkInstanceUsersConfig instance)) instances
+        map (instance: (mkInstanceUsersConfig instance)) (lib.attrValues enabledInstances)
       );
     };
 
