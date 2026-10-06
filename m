From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/37] azure-cli: 2.90.0 -> 2.91.0
Date: Tue, 06 Oct 2026 09:05:08 +0000
Message-ID: <570816.patch.8dcc37e97f27@nixpkgs.nixlore.dev>
In-Reply-To: <570816@nixpkgs.nixlore.dev>
References: <570816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570816/commits/8dcc37e97f278c8e0691fcab84428e7134b6fc11
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/package.nix         |  6 +++--
 pkgs/by-name/az/azure-cli/python-packages.nix | 23 +++++++++----------
 2 files changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 073405f4724f..d2dcbe674b93 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.90.0";
+  version = "2.91.0";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
     tag = "azure-cli-${version}";
-    hash = "sha256-JPeOZCRJKXuGpofkXzfNfEBvPfey7/fiYxnUA4zuowk=";
+    hash = "sha256-wZG9yWDgAk+7wNBUU5bmmkna2f8TmH+Fo7NX0UbPcCQ=";
   };
 
   # put packages that needs to be overridden in the py package scope
@@ -216,6 +216,7 @@ py.pkgs.toPythonApplication (
         azure-mgmt-rdbms
         azure-mgmt-mysqlflexibleservers
         azure-mgmt-recoveryservicesbackup
+        # azure-mgmt-recoveryservicesbackup-passivestamp is merged into azure-mgmt-recoveryservicesbackup
         azure-mgmt-recoveryservices
         azure-mgmt-redhatopenshift
         azure-mgmt-redis
@@ -373,6 +374,7 @@ py.pkgs.toPythonApplication (
       "azure.mgmt.rdbms"
       "azure.mgmt.recoveryservices"
       "azure.mgmt.recoveryservicesbackup"
+      "azure.mgmt.recoveryservicesbackup.passivestamp"
       "azure.mgmt.redis"
       "azure.mgmt.resource"
       "azure.mgmt.resource.deployments"
diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 55df255f748c..5b13d293a9fa 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -222,6 +222,17 @@ let
         doCheck = false;
       };
 
+      # passivestamp subpackage must be installed into recoveryservicesbackup directory.
+      azure-mgmt-recoveryservicesbackup =
+        super.azure-mgmt-recoveryservicesbackup.overridePythonAttrs
+          (attrs: {
+            dependencies = attrs.dependencies ++ [ self.azure-mgmt-recoveryservicesbackup-passivestamp ];
+            postInstall = (attrs.postInstall or "") + ''
+              ln -s ${self.azure-mgmt-recoveryservicesbackup-passivestamp}/${py.sitePackages}/azure/mgmt/recoveryservicesbackup/passivestamp \
+                $out/${py.sitePackages}/azure/mgmt/recoveryservicesbackup/passivestamp
+            '';
+          });
+
       # ImportError: cannot import name 'AdvancedThreatProtectionName' from 'azure.mgmt.sql.models'
       azure-mgmt-sql = super.azure-mgmt-sql.overridePythonAttrs (attrs: rec {
         version = "4.0.0b22";
@@ -241,18 +252,6 @@ let
           hash = "sha256-zZ010cwbjLC9JBrVXJG3fRTgSuc8YyraEUATX5whf+E=";
         };
       });
-
-      # ModuleNotFoundError: No module named 'azure.mgmt.recoveryservicesbackup.activestamp'
-      azure-mgmt-recoveryservicesbackup =
-        super.azure-mgmt-recoveryservicesbackup.overridePythonAttrs
-          (attrs: rec {
-            version = "9.2.0";
-            src = fetchPypi {
-              pname = "azure_mgmt_recoveryservicesbackup";
-              inherit version;
-              hash = "sha256-xAKz4ipsOHnfVrw34AYxQsM1LFECWZ/xAtGYJPGzKyk=";
-            };
-          });
     };
   };
 in
