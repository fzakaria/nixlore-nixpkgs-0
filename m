From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] azure-cli: 2.75.0 -> 2.76.0
Date: Fri, 08 Aug 2025 13:45:05 +0000
Message-ID: <432016.patch.27ede44f0f91@nixpkgs.nixlore.dev>
In-Reply-To: <432016@nixpkgs.nixlore.dev>
References: <432016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432016/commits/27ede44f0f91f9e0e617c1608614d0cd2ede7d91
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/package.nix         | 11 +++++++----
 pkgs/by-name/az/azure-cli/python-packages.nix |  7 ++++---
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index 2390004e2b07..dd48d7e3eae1 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -26,14 +26,14 @@
 }:
 
 let
-  version = "2.75.0";
+  version = "2.76.0";
 
   src = fetchFromGitHub {
     name = "azure-cli-${version}-src";
     owner = "Azure";
     repo = "azure-cli";
     tag = "azure-cli-${version}";
-    hash = "sha256-u6umAqRUfiACt23mxTtfosLdxKSPvDVJMkVjPCtxr24=";
+    hash = "sha256-4ENYdL5A95+mrI1iijW/YEYlLqxPXUNIx+b0VKyhDJA=";
   };
 
   # put packages that needs to be overridden in the py package scope
@@ -192,7 +192,6 @@ py.pkgs.toPythonApplication (
         azure-mgmt-databoxedge
         azure-mgmt-datalake-store
         azure-mgmt-datamigration
-        azure-mgmt-dns
         azure-mgmt-eventgrid
         azure-mgmt-eventhub
         azure-mgmt-extendedlocation
@@ -221,6 +220,10 @@ py.pkgs.toPythonApplication (
         azure-mgmt-redis
         azure-mgmt-redhatopenshift
         azure-mgmt-resource
+        azure-mgmt-resource-deployments
+        azure-mgmt-resource-deploymentscripts
+        azure-mgmt-resource-deploymentstacks
+        azure-mgmt-resource-templatespecs
         azure-mgmt-search
         azure-mgmt-security
         azure-mgmt-servicebus
@@ -344,7 +347,6 @@ py.pkgs.toPythonApplication (
       "azure.mgmt.containerservice"
       "azure.mgmt.cosmosdb"
       "azure.mgmt.datamigration"
-      "azure.mgmt.dns"
       "azure.mgmt.eventgrid"
       "azure.mgmt.eventhub"
       "azure.mgmt.hdinsight"
@@ -369,6 +371,7 @@ py.pkgs.toPythonApplication (
       "azure.mgmt.recoveryservicesbackup"
       "azure.mgmt.redis"
       "azure.mgmt.resource"
+      "azure.mgmt.resource.deployments"
       "azure.mgmt.search"
       "azure.mgmt.security"
       "azure.mgmt.servicebus"
diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 13ab4f80d910..68aa258665dc 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -58,9 +58,7 @@ let
             microsoft-security-utilities-secret-masker
             msal-extensions
             msal
-            msrestazure
             packaging
-            paramiko
             pkginfo
             psutil
             py-deviceid
@@ -70,7 +68,10 @@ let
           ]
           ++ requests.optional-dependencies.socks;
 
-        nativeCheckInputs = with self; [ pytest ];
+        nativeCheckInputs = with self; [
+          pytest
+          msrestazure
+        ];
 
         doCheck = stdenv.hostPlatform.isLinux;
 
