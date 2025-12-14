From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python313Packages.alibabacloud-tea: init at 0.4.3
Date: Sun, 14 Dec 2025 13:54:33 +0000
Message-ID: <470741.patch.89ab3d3ed24b@nixpkgs.nixlore.dev>
In-Reply-To: <470741@nixpkgs.nixlore.dev>
References: <470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470741/commits/89ab3d3ed24b3aeaea8478ca44c9bd64fdd0f817
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Tea Library for Python

https://pypi.org/project/alibabacloud-tea/
---
 .../alibabacloud-tea/default.nix              | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-tea/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-tea/default.nix b/pkgs/development/python-modules/alibabacloud-tea/default.nix
new file mode 100644
index 000000000000..e2ee18952e52
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-tea/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  aiohttp,
+  buildPythonPackage,
+  fetchPypi,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "alibabacloud-tea";
+  version = "0.4.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7IBT0KqNQ+vh3rYy1cVAQzmznsmhigcH1Xdlg4QYUEo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    requests
+  ];
+
+  pythonImportsCheck = [ "Tea" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Tea Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-tea/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 990d30345db9..16d31f150020 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -614,6 +614,8 @@ self: super: with self; {
     callPackage ../development/python-modules/alibabacloud-endpoint-util
       { };
 
+  alibabacloud-tea = callPackage ../development/python-modules/alibabacloud-tea { };
+
   aligator = callPackage ../development/python-modules/aligator { inherit (pkgs) aligator; };
 
   alive-progress = callPackage ../development/python-modules/alive-progress { };
