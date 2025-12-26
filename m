From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.xmltojson: init at 2.0.3
Date: Fri, 26 Dec 2025 21:10:53 +0000
Message-ID: <474437.patch.5c71387c701e@nixpkgs.nixlore.dev>
In-Reply-To: <474437@nixpkgs.nixlore.dev>
References: <474437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474437/commits/5c71387c701ecd8d08524d81b372053c26a325e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module and CLI tool to quickly convert xml text or files into json

https://github.com/shanahanjrs/xmltojson
---
 .../python-modules/xmltojson/default.nix      | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/xmltojson/default.nix

diff --git a/pkgs/development/python-modules/xmltojson/default.nix b/pkgs/development/python-modules/xmltojson/default.nix
new file mode 100644
index 000000000000..7196b290eb62
--- /dev/null
+++ b/pkgs/development/python-modules/xmltojson/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  xmltodict,
+}:
+
+buildPythonPackage rec {
+  pname = "xmltojson";
+  version = "2.0.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-aKACInKt9wuPJjkYYXLICOlQLNA8C4UaZeB2BWHHgB0=";
+  };
+
+  pythonRelaxDeps = [ "xmltodict" ];
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ xmltodict ];
+
+  pythonImportsCheck = [ "xmltojson" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Module and CLI tool to quickly convert xml text or files into json";
+    homepage = "https://github.com/shanahanjrs/xmltojson";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e45622952ab8..63e0931cc99a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20771,6 +20771,8 @@ self: super: with self; {
 
   xmltodict = callPackage ../development/python-modules/xmltodict { };
 
+  xmltojson = callPackage ../development/python-modules/xmltojson { };
+
   xmod = callPackage ../development/python-modules/xmod { };
 
   xmodem = callPackage ../development/python-modules/xmodem { };
