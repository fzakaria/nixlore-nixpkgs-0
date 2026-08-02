From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyfakefs: remove pandas from nativeCheckInputs by default
Date: Sun, 02 Aug 2026 14:25:48 +0000
Message-ID: <548434.patch.4b7bdd05ae76@nixpkgs.nixlore.dev>
In-Reply-To: <548434@nixpkgs.nixlore.dev>
References: <548434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548434/commits/4b7bdd05ae76636c668293b09bf2ad2bea841856
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pandas is a rather big dependency to pull in for only two tests.
Also, the dependency-group 'extra' defined in pyproject.toml also contains
xlrd and openpyxl, which each add one test.

So, both reduce the standard build closure and make the new passthru test more complete.
---
 .../python-modules/pyfakefs/default.nix       | 89 +++++++++++--------
 1 file changed, 52 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/python-modules/pyfakefs/default.nix b/pkgs/development/python-modules/pyfakefs/default.nix
index 7c6dbb4095de..f4b5925a6914 100644
--- a/pkgs/development/python-modules/pyfakefs/default.nix
+++ b/pkgs/development/python-modules/pyfakefs/default.nix
@@ -8,46 +8,61 @@
   setuptools,
 
   # tests
-  pandas,
   pytestCheckHook,
+
+  # extra tests
+  openpyxl,
+  pandas,
+  xlrd,
 }:
+let
+  self = buildPythonPackage rec {
+    pname = "pyfakefs";
+    version = "6.2.0";
+    pyproject = true;
 
-buildPythonPackage rec {
-  pname = "pyfakefs";
-  version = "6.2.0";
-  pyproject = true;
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-5Zo220R79QnOnJerPRUQwIzFGJXFMRMlpWCl5bXcGUA=";
+    };
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5Zo220R79QnOnJerPRUQwIzFGJXFMRMlpWCl5bXcGUA=";
-  };
+    build-system = [ setuptools ];
+
+    pythonImportsCheck = [ "pyfakefs" ];
+
+    nativeCheckInputs = [
+      pytestCheckHook
+    ];
+
+    enabledTestPaths = [
+      "pyfakefs/tests"
+    ];
+
+    disabledTests = [
+      "test_expand_root"
+    ]
+    ++ (lib.optionals stdenv.hostPlatform.isDarwin [
+      # this test fails on darwin due to case-insensitive file system
+      "test_rename_dir_to_existing_dir"
+    ]);
+
+    # Keep the big pandas 'extra' dependency outside the standard build: providing it enables only two additional tests
+    # The other two members of the 'extra' group (xlrd and openpyxl) enable two more tests
+    passthru.tests.extra = self.overridePythonAttrs (prevPythonAttrs: {
+      nativeCheckInputs = prevPythonAttrs.nativeCheckInputs ++ [
+        pandas
+        xlrd
+        openpyxl
+      ];
+    });
 
-  build-system = [ setuptools ];
-
-  pythonImportsCheck = [ "pyfakefs" ];
-
-  nativeCheckInputs = [
-    pandas
-    pytestCheckHook
-  ];
-
-  enabledTestPaths = [
-    "pyfakefs/tests"
-  ];
-
-  disabledTests = [
-    "test_expand_root"
-  ]
-  ++ (lib.optionals stdenv.hostPlatform.isDarwin [
-    # this test fails on darwin due to case-insensitive file system
-    "test_rename_dir_to_existing_dir"
-  ]);
-
-  meta = {
-    description = "Fake file system that mocks the Python file system modules";
-    homepage = "https://pyfakefs.org/";
-    changelog = "https://github.com/jmcgeheeiv/pyfakefs/blob/v${version}/CHANGES.md";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
+    meta = {
+      description = "Fake file system that mocks the Python file system modules";
+      homepage = "https://pyfakefs.org/";
+      changelog = "https://github.com/jmcgeheeiv/pyfakefs/blob/v${version}/CHANGES.md";
+      license = lib.licenses.asl20;
+      maintainers = [ ];
+    };
   };
-}
+in
+self
