From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.targ: init at 0.6.0
Date: Sat, 06 Sep 2025 22:17:26 +0000
Message-ID: <440778.patch.b68ec0c4bfc7@nixpkgs.nixlore.dev>
In-Reply-To: <440778@nixpkgs.nixlore.dev>
References: <440778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440778/commits/b68ec0c4bfc7052e465ccb579c2b1ab0f3c747ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python CLI using type hints and docstrings

https://github.com/piccolo-orm/targ/
---
 .../python-modules/targ/default.nix           | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/targ/default.nix

diff --git a/pkgs/development/python-modules/targ/default.nix b/pkgs/development/python-modules/targ/default.nix
new file mode 100644
index 000000000000..1e56fa49d012
--- /dev/null
+++ b/pkgs/development/python-modules/targ/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  colorama,
+  docstring-parser,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "targ";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "piccolo-orm";
+    repo = "targ";
+    tag = version;
+    hash = "sha256-myQe8Gpnx5CqKnYNK0PZ2P7o+eVWKLInjyTaZd30WxU=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colorama
+    docstring-parser
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "targ" ];
+
+  meta = {
+    description = "Python CLI using type hints and docstrings";
+    homepage = "https://github.com/piccolo-orm/targ/";
+    changelog = "https://github.com/piccolo-orm/targ/blob/${src.tag}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 41e88045b20e..0505c3713341 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17910,6 +17910,8 @@ self: super: with self; {
 
   tapsaff = callPackage ../development/python-modules/tapsaff { };
 
+  targ = callPackage ../development/python-modules/targ { };
+
   tasklib = callPackage ../development/python-modules/tasklib { };
 
   taskw = callPackage ../development/python-modules/taskw { };
