From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python313Packages.alibabacloud-openapi-util: init at 0.2.2
Date: Sun, 14 Dec 2025 13:54:38 +0000
Message-ID: <470741.patch.250344b8b2c4@nixpkgs.nixlore.dev>
In-Reply-To: <470741@nixpkgs.nixlore.dev>
References: <470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470741/commits/250344b8b2c43dbd9d17410736fd6addef2a45da
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Tea OpenApi Library for Python

https://pypi.org/project/alibabacloud-openapi-util/
---
 .../alibabacloud-openapi-util/default.nix     | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-openapi-util/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix b/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
new file mode 100644
index 000000000000..3724867ec2a7
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-openapi-util/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  alibabacloud-tea-util,
+  buildPythonPackage,
+  cryptography,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "alibabacloud-openapi-util";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_openapi_util";
+    inherit version;
+    hash = "sha256-67w5BvVUy0v49RPkPooz6Laj1KDvE2F6DhTD3ajvUqg=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-tea-util
+    cryptography
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_openapi_util" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Tea OpenApi Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-openapi-util/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ef68eb838d9..cfe9dbfd7f60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -618,6 +618,8 @@ self: super: with self; {
 
   alibabacloud-gateway-spi = callPackage ../development/python-modules/alibabacloud-gateway-spi { };
 
+  alibabacloud-openapi-util = callPackage ../development/python-modules/alibabacloud-openapi-util { };
+
   alibabacloud-tea = callPackage ../development/python-modules/alibabacloud-tea { };
 
   alibabacloud-tea-util = callPackage ../development/python-modules/alibabacloud-tea-util { };
