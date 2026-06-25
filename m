From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/32] python3Packages.alibabacloud-tea-xml: init at 0.0.3
Date: Thu, 25 Jun 2026 23:27:32 +0000
Message-ID: <535426.patch.359a6b642765@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/359a6b6427654ffe33484277efe9cc6fd47e87ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliyun Tea XML Library for Python

https://pypi.org/project/alibabacloud-tea-xml/
---
 .../alibabacloud-tea-xml/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/alibabacloud-tea-xml/default.nix

diff --git a/pkgs/development/python-modules/alibabacloud-tea-xml/default.nix b/pkgs/development/python-modules/alibabacloud-tea-xml/default.nix
new file mode 100644
index 000000000000..ec8c03f87141
--- /dev/null
+++ b/pkgs/development/python-modules/alibabacloud-tea-xml/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  alibabacloud-tea,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "alibabacloud-tea-xml";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "alibabacloud_tea_xml";
+    inherit (finalAttrs) version;
+    hash = "sha256-l5y1H630Ped/QcafxpwSUpcokZ+ElyPrDNJOt7BIqQw=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ alibabacloud-tea ];
+
+  pythonImportsCheck = [ "alibabacloud_tea_xml" ];
+
+  # Module has only tests in the untagged upstream repo
+  doCheck = false;
+
+  meta = {
+    description = "Aliyun Tea XML Library for Python";
+    homepage = "https://pypi.org/project/alibabacloud-tea-xml/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5bc3b7274691..05bf79405a25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -706,6 +706,8 @@ self: super: with self; {
 
   alibabacloud-tea-util = callPackage ../development/python-modules/alibabacloud-tea-util { };
 
+  alibabacloud-tea-xml = callPackage ../development/python-modules/alibabacloud-tea-xml { };
+
   alibabacloud-vpc20160428 = callPackage ../development/python-modules/alibabacloud-vpc20160428 { };
 
   aligator = callPackage ../development/python-modules/aligator { inherit (pkgs) aligator; };
