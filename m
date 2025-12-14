From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python313Packages.alibabacloud-endpoint-util: init 0.0.4
Date: Sun, 14 Dec 2025 13:54:32 +0000
Message-ID: <470741.patch.8d8ed8ee9c32@nixpkgs.nixlore.dev>
In-Reply-To: <470741@nixpkgs.nixlore.dev>
References: <470741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470741/commits/8d8ed8ee9c32426460579ad021839df686d902b2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Endpoint-util module of alibabaCloud Python SDK

https://pypi.org/project/alibabacloud-endpoint-util/
---
 .../alibabacloud-endpoint-util/default.nix    | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  8 +++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-endpoint-util/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-endpoint-util/default.nix b/pkgs/development/python-modules/alibabacloud-endpoint-util/default.nix
new file mode 100644
index 000000000000..e2d40dc63581
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-endpoint-util/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "alibabacloud-endpoint-util";
+  version = "0.0.4";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_endpoint_util";
+    inherit version;
+    hash = "sha256-pZPrjd2BaNXcIhbNMxEbFE+RifzW6cog5I81inObv5A=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "alibabacloud_endpoint_util" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Endpoint-util module of alibabaCloud Python SDK";
+    homepage = "https://pypi.org/project/alibabacloud-endpoint-util/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 31fa5a190bf3..990d30345db9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -606,6 +606,14 @@ self: super: with self; {
 
   algebraic-data-types = callPackage ../development/python-modules/algebraic-data-types { };
 
+  alibabacloud-credentials = callPackage ../development/python-modules/alibabacloud-credentials { };
+
+  alibabacloud-credentials-api = callPackage ../development/python-modules/alibabacloud-credentials-api { };
+
+  alibabacloud-endpoint-util =
+    callPackage ../development/python-modules/alibabacloud-endpoint-util
+      { };
+
   aligator = callPackage ../development/python-modules/aligator { inherit (pkgs) aligator; };
 
   alive-progress = callPackage ../development/python-modules/alive-progress { };
