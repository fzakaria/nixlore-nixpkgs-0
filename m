From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gitlab: configure database metadata for GCR 4.40 compatability
Date: Fri, 31 Jul 2026 15:28:10 +0000
Message-ID: <547800.patch.4345bf477328@nixpkgs.nixlore.dev>
In-Reply-To: <547800@nixpkgs.nixlore.dev>
References: <547800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547800/commits/4345bf4773285a9354d1c041716e6402e48c0dcb
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds defaults and some behavior for gitlab-container-registry
4.40 compatability. This version enables the database metadata backend
per default (with `database.enabled = "prefer"`). We cannot really do
this in our stable NixOS release, as it would require adding a new
PostgreSQL database and then migrate the PostgreSQL user for this datbase
with the 26.05 -> 26.11 migration.

GitLab still supports the 'old' filesystem metadata storage for a while,
so we can go forward with:
  1) disable database metadata by default
  2) allow users to enable this, but don't offer an easy option path
     including database connection defaults
  3) Add the correct systemd options for GCR when a user enables database.

This is a (very) partial backport of 3f015b9124423c494e7c658536e94709919fe6c2

Not-cherry-picked-because: Breaking change in other commit. GitLab 19 update still required as 18 is EOL.
---
 .../modules/services/misc/gitlab/default.nix  | 36 ++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab/default.nix b/nixos/modules/services/misc/gitlab/default.nix
index 2a2105d76112..1a383ac208b9 100644
--- a/nixos/modules/services/misc/gitlab/default.nix
+++ b/nixos/modules/services/misc/gitlab/default.nix
@@ -1359,10 +1359,30 @@ in
     };
 
     # Ensure Docker Registry launches after the certificate generation job
-    systemd.services.docker-registry = optionalAttrs cfg.registry.enable {
-      wants = [ "gitlab-registry-cert.service" ];
-      after = [ "gitlab-registry-cert.service" ];
-    };
+    systemd.services.docker-registry =
+      let
+        registryCfg = config.services.dockerRegistry;
+        enableDatabase =
+          registryCfg.extraConfig.database.enabled == true
+          || registryCfg.extraConfig.database.enabled == "prefer";
+        enableDatabaseLocally = enableDatabase && registryCfg.extraConfig.database.host == "";
+      in
+      optionalAttrs (cfg.registry.enable) (
+        lib.mkMerge [
+          {
+            wants = [ "gitlab-registry-cert.service" ];
+            after = [ "gitlab-registry-cert.service" ];
+          }
+          (optionalAttrs enableDatabaseLocally {
+            after = [ "postgresql.target" ];
+            requires = [ "postgresql.target" ];
+          })
+          (optionalAttrs enableDatabase {
+            preStart = "${lib.getExe registryCfg.package} database migrate up --skip-post-deployment ${registryCfg.configFile}";
+            postStart = "${lib.getExe registryCfg.package} database migrate up ${registryCfg.configFile}";
+          })
+        ]
+      );
 
     # Enable Docker Registry, if GitLab-Container Registry is enabled
     services.dockerRegistry = optionalAttrs cfg.registry.enable {
@@ -1377,6 +1397,14 @@ in
           issuer = cfg.registry.issuer;
           rootcertbundle = cfg.registry.certFile;
         };
+        # This defaults to `true` since gitlab-contianer-registry 4.40 (primarily introduced with GitLab 19.0).
+        # We do not support the automatic database setup on NixOS 26.05 because of the difference of the system user
+        # GitLab Container Registry runs with.
+        # We also don't provide convinient database settings as the interfaces changes quite a lot with NixOS 26.11.
+        # However, we support enabling this option, set the correct systemd dependencies, but the user needs to to the
+        # DB setup themself.
+        # We cannot use lib.mkDefault here, because services.dockerRegistry.extraConfig is just an attrset
+        database.enabled = false;
       };
     };
 
