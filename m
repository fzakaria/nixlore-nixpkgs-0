From: "rokokol" <git@rokokol.art>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parsedmarc: move integrations into optional-dependencies
Date: Tue, 29 Sep 2026 17:11:17 +0000
Message-ID: <568328.patch.9fb14c650c09@nixpkgs.nixlore.dev>
In-Reply-To: <568328@nixpkgs.nixlore.dev>
References: <568328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568328/commits/9fb14c650c09d6cc8ed568c21f8c0e7b1e44c0d3
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 11.0, parsedmarc declares Elasticsearch, OpenSearch, Kafka, S3, GELF, Log Analytics, Microsoft Graph and Gmail as extras, and its base dependencies no longer include dateparser, requests or urllib3. The recipe still listed every integration as a hard dependency, so the library alone pulled 1.1 GiB; with the upstream split it is 279.5 MiB. httpx and python-dateutil, which the core imports, are now listed directly.

The parsedmarc application, which the NixOS module runs, still carries every extra, so the module's outputs keep working.

Assisted-by: Claude Code:claude-opus-5-5 (mostly)
---
 pkgs/by-name/pa/parsedmarc/package.nix        |  9 ++-
 .../python-modules/parsedmarc/default.nix     | 73 +++++++++++--------
 2 files changed, 49 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/pa/parsedmarc/package.nix b/pkgs/by-name/pa/parsedmarc/package.nix
index 0f28ef5ec02b..6dd65f051b16 100644
--- a/pkgs/by-name/pa/parsedmarc/package.nix
+++ b/pkgs/by-name/pa/parsedmarc/package.nix
@@ -1,7 +1,10 @@
 {
   python3Packages,
-  fetchFromGitHub,
 }:
 
-with python3Packages;
-toPythonApplication parsedmarc
+# The application serves every output the NixOS module can configure, so it carries every extra
+python3Packages.toPythonApplication (
+  python3Packages.parsedmarc.overridePythonAttrs (old: {
+    dependencies = old.dependencies ++ python3Packages.parsedmarc.optional-dependencies.all;
+  })
+)
diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 976ea957ef8c..7bf6167f5a4c 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -9,32 +9,35 @@
   hatchling,
 
   # dependencies
-  azure-identity,
-  azure-monitor-ingestion,
-  boto3,
-  dateparser,
   dnspython,
-  elasticsearch-dsl,
-  elasticsearch,
   expiringdict,
-  kafka-python,
+  httpx,
   lxml,
   mailsuite,
   maxminddb,
   nixosTests,
-  opensearch-py,
   publicsuffixlist,
-  pygelf,
+  python-dateutil,
   pyyaml,
-  requests,
   tqdm,
-  urllib3,
   xmltodict,
 
+  # optional-dependencies
+  azure-identity,
+  azure-monitor-ingestion,
+  boto3,
+  elasticsearch,
+  kafka-python,
+  microsoft-kiota-abstractions,
+  opensearch-py,
+  psycopg,
+  pygelf,
+
   # test
   iana-etc,
   libredirect,
   pytestCheckHook,
+  pytz,
 }:
 
 let
@@ -42,6 +45,23 @@ let
     url = "https://raw.githubusercontent.com/domainaware/parsedmarc/77331b55c54cb3269205295bd57d0ab680638964/grafana/Grafana-DMARC_Reports.json";
     sha256 = "0wbihyqbb4ndjg79qs8088zgrcg88km8khjhv2474y7nzjzkf43i";
   };
+
+  extras = {
+    elastic = [ elasticsearch ];
+    opensearch = [
+      opensearch-py
+      boto3
+    ];
+    kafka = [ kafka-python ];
+    s3 = [ boto3 ];
+    gelf = [ pygelf ];
+    loganalytics = [
+      azure-identity
+      azure-monitor-ingestion
+    ];
+    msgraph = mailsuite.optional-dependencies.msgraph ++ [ microsoft-kiota-abstractions ];
+    gmail = mailsuite.optional-dependencies.gmail;
+  };
 in
 buildPythonPackage (finalAttrs: {
   pname = "parsedmarc";
@@ -64,39 +84,32 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
-  pythonRelaxDeps = [
-    "elasticsearch"
-    "elasticsearch-dsl"
-  ];
-
   dependencies = [
-    azure-identity
-    azure-monitor-ingestion
-    boto3
-    dateparser
     dnspython
-    elasticsearch
-    elasticsearch-dsl
     expiringdict
-    kafka-python
+    httpx
     lxml
     mailsuite
     maxminddb
-    opensearch-py
     publicsuffixlist
-    pygelf
+    python-dateutil
     pyyaml
-    requests
     tqdm
-    urllib3
     xmltodict
   ]
-  ++ mailsuite.optional-dependencies.gmail
-  ++ mailsuite.optional-dependencies.msgraph;
+  ++ dnspython.optional-dependencies.doh;
+
+  optional-dependencies = extras // {
+    # upstream keeps postgresql out of `all`
+    all = lib.unique (lib.concatLists (lib.attrValues extras));
+    postgresql = [ psycopg ];
+  };
 
   nativeCheckInputs = [
     pytestCheckHook
-  ];
+    pytz
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.all;
 
   preCheck = lib.optionalString stdenv.hostPlatform.isLinux ''
     echo "nameserver 127.0.0.1" > resolv.conf
