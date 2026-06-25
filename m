From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] python3Packages.alibabacloud-ecs20140526: init at 7.8.7
Date: Thu, 25 Jun 2026 23:27:27 +0000
Message-ID: <535426.patch.1687ed4dacae@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/1687ed4dacae087322776c72207232b849f9d71a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alibaba Cloud Elastic Compute Service (20140526) SDK Library
for Python

https://pypi.org/project/alibabacloud-ecs20140526/
---
 .../alibabacloud-ecs20140526/default.nix      | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
new file mode 100644
index 000000000000..cb33051d3649
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-ecs20140526/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  alibabacloud-tea-openapi,
+  buildPythonPackage,
+  darabonba-core,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-ecs20140526";
+  version = "7.8.7";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_ecs20140526";
+    inherit (finalAttrs) version;
+    hash = "sha256-78QeY9Qpcwf71EelPt0wP+KUg3foUUSynhCcn+ofbGc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    alibabacloud-tea-openapi
+    darabonba-core
+  ];
+
+  pythonImportsCheck = [ "alibabacloud_ecs20140526" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Alibaba Cloud Elastic Compute Service (20140526) SDK Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-ecs20140526/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f76a633ff95c..e0331d442d34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -666,6 +666,8 @@ self: super: with self; {
 
   alibabacloud-cs20151215 = callPackage ../development/python-modules/alibabacloud-cs20151215 { };
 
+  alibabacloud-ecs20140526 = callPackage ../development/python-modules/alibabacloud-ecs20140526 { };
+
   alibabacloud-endpoint-util =
     callPackage ../development/python-modules/alibabacloud-endpoint-util
       { };
