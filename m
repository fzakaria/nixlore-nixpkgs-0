From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-integrations-core: fix default integration metadata
Date: Thu, 05 Nov 2026 16:09:17 +0000
Message-ID: <583671.patch.7704c5a0f3ae@nixpkgs.nixlore.dev>
In-Reply-To: <583671@nixpkgs.nixlore.dev>
References: <583671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583671/commits/7704c5a0f3ae8668b67e1c48fb59613ac327ab88
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use canonical distribution names and component versions for the base and default integrations, and align MongoDB/PostgreSQL runtime dependencies with the pinned sources.

Assisted-by: Pi (gpt-6.1-sol)
---
 .../networking/dd-agent/integrations-core.nix | 36 +++++++++++++++----
 1 file changed, 29 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/networking/dd-agent/integrations-core.nix b/pkgs/tools/networking/dd-agent/integrations-core.nix
index 5cd012ad4434..99c1cf0e1d15 100644
--- a/pkgs/tools/networking/dd-agent/integrations-core.nix
+++ b/pkgs/tools/networking/dd-agent/integrations-core.nix
@@ -57,8 +57,9 @@ let
     python3Packages.buildPythonPackage (
       args
       // {
-        inherit src version;
-        name = "datadog-integration-${pname}-${version}";
+        inherit src;
+        version = args.version or version;
+        name = "datadog-integration-${pname}-${args.version or version}";
         pyproject = true;
 
         sourceRoot = "${src.name}/${args.sourceRoot or pname}";
@@ -72,7 +73,8 @@ let
 
   # Base package depended on by all other integrations.
   datadog_checks_base = buildIntegration {
-    pname = "checks-base";
+    pname = "datadog-checks-base";
+    version = "37.18.1";
     sourceRoot = "datadog_checks_base";
 
     dependencies = with python3Packages; [
@@ -105,25 +107,45 @@ let
   # Default integrations that should be built:
   defaultIntegrations = {
     disk = (ps: [ ps.psutil ]);
-    mongo = (ps: [ ps.pymongo ]);
+    mongo = (
+      ps: [
+        ps.mmh3
+        ps.packaging
+        ps.pymongo
+      ]
+    );
     network = (ps: [ ps.psutil ]);
     nginx = (ps: [ ]);
     postgres = (
       ps: with ps; [
-        pg8000
-        psycopg2
+        azure-identity
+        boto3
+        mmh3
+        psycopg
+        psycopg-pool
         semver
       ]
     );
     process = (ps: [ ps.psutil ]);
   };
 
+  defaultIntegrationVersions = {
+    disk = "7.1.0";
+    mongo = "10.3.0";
+    network = "5.3.0";
+    nginx = "9.0.1";
+    postgres = "22.18.0";
+    process = "5.1.0";
+  };
+
   # All integrations (default + extra):
   integrations = defaultIntegrations // extraIntegrations;
   builtIntegrations = mapAttrs (
     pname: fdeps:
     buildIntegration {
-      inherit pname;
+      pname = "datadog-${pname}";
+      version = defaultIntegrationVersions.${pname} or version;
+      sourceRoot = pname;
       propagatedBuildInputs = (fdeps python3Packages) ++ [ datadog_checks_base ];
     }
   ) integrations;
