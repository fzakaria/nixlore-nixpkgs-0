From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pymongo-auth-aws: init at 1.3.0
Date: Mon, 03 Nov 2025 12:07:13 +0000
Message-ID: <458085.patch.2293f808e499@nixpkgs.nixlore.dev>
In-Reply-To: <458085@nixpkgs.nixlore.dev>
References: <458085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458085/commits/2293f808e49903cc72eb8b63399e0271e67c3eb0
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymongo-auth-aws/default.nix              | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymongo-auth-aws/default.nix

diff --git a/pkgs/development/python-modules/pymongo-auth-aws/default.nix b/pkgs/development/python-modules/pymongo-auth-aws/default.nix
new file mode 100644
index 000000000000..4e8fe4aebfb9
--- /dev/null
+++ b/pkgs/development/python-modules/pymongo-auth-aws/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+
+  # build system
+  hatchling,
+  hatch-requirements-txt,
+
+  # dependencies
+  boto3,
+  botocore,
+
+  # test dependencies
+  pymongo,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pymongo-auth-aws";
+  version = "1.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "pymongo-auth-aws";
+    tag = finalAttrs.version;
+    hash = "sha256-532Srsaa1wlFoK4BHiTTl8CtdJ3MBnEm7Apqg05vv0w=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-requirements-txt
+  ];
+
+  dependencies = [
+    boto3
+    botocore
+  ];
+
+  pythonImportsCheck = [ "pymongo_auth_aws" ];
+
+  nativeCheckInputs = [
+    pymongo
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/mongodb/pymongo-auth-aws/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
+    description = "MONGODB-AWS authentication mechanism for PyMongo";
+    homepage = "https://github.com/mongodb/pymongo-auth-aws";
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0f172b404a1..ea363ccd24f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13979,6 +13979,8 @@ self: super: with self; {
 
   pymongo = callPackage ../development/python-modules/pymongo { };
 
+  pymongo-auth-aws = callPackage ../development/python-modules/pymongo-auth-aws { };
+
   pymongo-inmemory = callPackage ../development/python-modules/pymongo-inmemory { };
 
   pymongo-search-utils = callPackage ../development/python-modules/pymongo-search-utils { };
