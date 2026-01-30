From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.binwalk3: init at 3.1.3
Date: Fri, 30 Jan 2026 19:53:06 +0000
Message-ID: <485448.patch.8b9cf872b7a7@nixpkgs.nixlore.dev>
In-Reply-To: <485448@nixpkgs.nixlore.dev>
References: <485448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485448/commits/8b9cf872b7a7958b4b2883a10673e76445f289b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binwalk v3 with v2-compatible Python API

https://pypi.org/project/binwalk3/
---
 .../python-modules/binwalk3/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/binwalk3/default.nix

diff --git a/pkgs/development/python-modules/binwalk3/default.nix b/pkgs/development/python-modules/binwalk3/default.nix
new file mode 100644
index 000000000000..7f7538d283dd
--- /dev/null
+++ b/pkgs/development/python-modules/binwalk3/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "binwalk3";
+  version = "3.1.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-Ro1HkQGg6BBu2nm5IfpWiu8XESCCQI/XOsvWLeoonQI=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "binwalk" ];
+
+  # Tests are not available on PyPI
+  doCheck = false;
+
+  meta = {
+    description = "Binwalk v3 with v2-compatible Python API";
+    homepage = "https://pypi.org/project/binwalk3/";
+    changelog = "https://github.com/ZachFlint/Binwalk3/blob/master/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index abd85a81e1d8..1757abe677c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2012,6 +2012,8 @@ self: super: with self; {
 
   binsync = callPackage ../development/python-modules/binsync { };
 
+  binwalk3 = callPackage ../development/python-modules/binwalk3 { };
+
   biocframe = callPackage ../development/python-modules/biocframe { };
 
   biocutils = callPackage ../development/python-modules/biocutils { };
