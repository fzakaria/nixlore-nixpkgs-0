From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.dbt-snowflake: 1.12.0 -> 1.12.5
Date: Mon, 30 Nov 2026 23:09:21 +0000
Message-ID: <595841.patch.d707155e4fab@nixpkgs.nixlore.dev>
In-Reply-To: <595841@nixpkgs.nixlore.dev>
References: <595841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595841/commits/d707155e4fab1db8a1320b7d9e42e3086673199c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-snowflake/default.nix   | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index 1d1890e236ee..61c131302e69 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -5,19 +5,22 @@
   fetchPypi,
   pytestCheckHook,
   hatchling,
+  keyring,
+  pycryptodome,
+  pyopenssl,
   snowflake-connector-python,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "dbt-snowflake";
-  version = "1.12.0";
+  version = "1.12.5";
   pyproject = true;
 
   # missing tags on GitHub
   src = fetchPypi {
     pname = "dbt_snowflake";
     inherit (finalAttrs) version;
-    hash = "sha256-04TC63zLXckfnB6JqAQbkSGrhgX1gKLpD4BubvAT0F4=";
+    hash = "sha256-Ysm6Sujp3YecPBpkJwncIVripkS97fUu3zklCmdh3I0=";
   };
 
   pythonRelaxDeps = [
@@ -28,11 +31,16 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     dbt-core
+    keyring
+    pyopenssl
     snowflake-connector-python
-  ]
-  ++ snowflake-connector-python.optional-dependencies.secure-local-storage;
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    # tests/unit/test_private_keys.py imports Crypto
+    pycryptodome
+    pytestCheckHook
+  ];
 
   enabledTestPaths = [ "tests/unit" ];
 
