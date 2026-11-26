From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/93] python3Packages.azure-mgmt-sql: 3.0.1 -> 4.0.0
Date: Thu, 26 Nov 2026 10:37:11 +0000
Message-ID: <593545.patch.8863f6ce7b06@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/8863f6ce7b06dd5c91d67911e695b1f756650913
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/azure-mgmt-sql/default.nix | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-sql/default.nix b/pkgs/development/python-modules/azure-mgmt-sql/default.nix
index 062d7df78b84..5ee7ffe6b690 100644
--- a/pkgs/development/python-modules/azure-mgmt-sql/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-sql/default.nix
@@ -2,35 +2,32 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  msrest,
-  msrestazure,
+  typing-extensions,
+  isodate,
   azure-common,
   azure-mgmt-core,
-  azure-mgmt-nspkg,
-  isPy3k,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "azure-mgmt-sql";
-  version = "3.0.1";
+  version = "4.0.0";
   pyproject = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    extension = "zip";
-    hash = "sha256-EpBCzAESJeJ67m7yaX1YX6VyLl0a6wA4r2rSRRooVFc=";
+    pname = "azure_mgmt_sql";
+    inherit (finalAttrs) version;
+    hash = "sha256-s5dW+c+KzucnZPHHRSEcbGNfpfa/wnF03ipYaQkXJis=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    msrest
-    msrestazure
     azure-common
     azure-mgmt-core
-  ]
-  ++ lib.optionals (!isPy3k) [ azure-mgmt-nspkg ];
+    isodate
+    typing-extensions
+  ];
 
   # has no tests
   doCheck = false;
