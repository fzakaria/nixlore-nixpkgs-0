From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python313Packages.alibabacloud-credentials-api: init at 1.0.0
Date: Sun, 14 Dec 2025 13:54:35 +0000
Message-ID: <470741.patch.74ff13f0260d@nixpkgs.nixlore.dev>
In-Reply-To: <470741@nixpkgs.nixlore.dev>
References: <470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470741/commits/74ff13f0260dd7b1fd55ce2bfb8f200ba104c35e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Credentials API Library for Python

https://pypi.org/project/alibabacloud-credentials-api/
---
 .../alibabacloud-credentials-api/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/alibabacloud-credentials-api/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-credentials-api/default.nix b/pkgs/development/python-modules/alibabacloud-credentials-api/default.nix
new file mode 100644
index 000000000000..6fd939e4592e
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-credentials-api/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "alibabacloud-credentials-api";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-jDQAONkE8CGNchSo9AiMMZEr/PJ5ryy8fZvkiXqX3S8=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "alibabacloud_credentials_api" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Credentials API Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-credentials-api/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index be78adb43e08..861b4b5b3299 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -608,7 +608,9 @@ self: super: with self; {
 
   alibabacloud-credentials = callPackage ../development/python-modules/alibabacloud-credentials { };
 
-  alibabacloud-credentials-api = callPackage ../development/python-modules/alibabacloud-credentials-api { };
+  alibabacloud-credentials-api =
+    callPackage ../development/python-modules/alibabacloud-credentials-api
+      { };
 
   alibabacloud-endpoint-util =
     callPackage ../development/python-modules/alibabacloud-endpoint-util
