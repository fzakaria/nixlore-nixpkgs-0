From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python313Packages.alibabacloud-tea-util: init at 0.3.14
Date: Sun, 14 Dec 2025 13:54:34 +0000
Message-ID: <470741.patch.837b2a04f2ad@nixpkgs.nixlore.dev>
In-Reply-To: <470741@nixpkgs.nixlore.dev>
References: <470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470741/commits/837b2a04f2ad54ef37216fac60f965b85e1c8103
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Tea Util Library for Python

https://pypi.org/project/alibabacloud-tea-util/
---
 .../alibabacloud-tea-util/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-tea-util/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-tea-util/default.nix b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
new file mode 100644
index 000000000000..f8356abd01c3
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  alibabacloud-tea,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "alibabacloud-tea-util";
+  version = "0.3.14";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_tea_util";
+    inherit version;
+    hash = "sha256-cI58n2RkGjyeDlZjZdLyNnX418Kj4pcdlALO7eBAjNs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ alibabacloud-tea ];
+
+  pythonImportsCheck = [ "alibabacloud_tea_util" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Tea Util Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-tea-util/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 16d31f150020..be78adb43e08 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -616,6 +616,8 @@ self: super: with self; {
 
   alibabacloud-tea = callPackage ../development/python-modules/alibabacloud-tea { };
 
+  alibabacloud-tea-util = callPackage ../development/python-modules/alibabacloud-tea-util { };
+
   aligator = callPackage ../development/python-modules/aligator { inherit (pkgs) aligator; };
 
   alive-progress = callPackage ../development/python-modules/alive-progress { };
