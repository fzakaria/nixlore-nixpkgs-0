From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.pytenable: pin marshmallow<4
Date: Thu, 12 Mar 2026 22:03:28 +0000
Message-ID: <499385.patch.7af57981ad7c@nixpkgs.nixlore.dev>
In-Reply-To: <499385@nixpkgs.nixlore.dev>
References: <499385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499385/commits/7af57981ad7c407873c2f4ed9f9059507b8a8981
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytenable/default.nix      | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytenable/default.nix b/pkgs/development/python-modules/pytenable/default.nix
index 7c58cd5ed927..9cfe7813df0c 100644
--- a/pkgs/development/python-modules/pytenable/default.nix
+++ b/pkgs/development/python-modules/pytenable/default.nix
@@ -11,7 +11,6 @@
   defusedxml,
   gql,
   graphql-core,
-  marshmallow,
   pydantic,
   pydantic-extra-types,
   python-box,
@@ -22,6 +21,9 @@
   semver,
   typing-extensions,
 
+  # marshmallow build system
+  flit-core,
+
   # tests
   pytest-cov-stub,
   pytest-datafiles,
@@ -30,7 +32,26 @@
   requests-pkcs12,
   responses,
 }:
+let
+  marshmallow' = buildPythonPackage {
+    pname = "marshmallow";
+    version = "3.26.2";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "marshmallow-code";
+      repo = "marshmallow";
+      tag = "3.26.2";
+      hash = "sha256-ioe+aZHOW8r3wF3UknbTjAP0dEggd/NL9PTkPVQ46zM=";
+    };
+
+    build-system = [ flit-core ];
 
+    doCheck = false;
+
+    pythonImportsCheck = [ "marshmallow" ];
+  };
+in
 buildPythonPackage (finalAttrs: {
   pname = "pytenable";
   version = "1.9.0";
@@ -55,7 +76,7 @@ buildPythonPackage (finalAttrs: {
     defusedxml
     gql
     graphql-core
-    marshmallow
+    marshmallow'
     pydantic
     pydantic-extra-types
     python-box
@@ -109,4 +130,3 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [ fab ];
   };
 })
-
