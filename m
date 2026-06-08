From: "Chahatpreet Singh" <c@chahat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pytokens: init at 0.4.1
Date: Mon, 08 Jun 2026 20:27:22 +0000
Message-ID: <529649.patch.def6b50aba88@nixpkgs.nixlore.dev>
In-Reply-To: <529649@nixpkgs.nixlore.dev>
References: <529649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529649/commits/def6b50aba880023c38345c25cec9cbf0be7b1a3
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package acts as a fast, spec-compliant Python 3.14+ tokenizer
designed to run on older Python runtimes.

It is being packaged primarily as it was introduced as a new core
runtime dependency for `black` (starting in 25.9.0) to parse PEP
758 and t-strings without failing on older AST modules.

 - Packaged using `pyproject = true`
 - Requires `setuptools` and `mypy` as build systems to compile the
   `mypyc` C extension for performance.
---
 .../python-modules/pytokens/default.nix       | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytokens/default.nix

diff --git a/pkgs/development/python-modules/pytokens/default.nix b/pkgs/development/python-modules/pytokens/default.nix
new file mode 100644
index 000000000000..df49e67ed0e4
--- /dev/null
+++ b/pkgs/development/python-modules/pytokens/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  mypy,
+}:
+
+buildPythonPackage rec {
+  pname = "pytokens";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-KSBS/oCSOq4iYMBz+CLOuiHzhyztmmi7eVOzSOVhF5o=";
+  };
+
+  build-system = [
+    setuptools
+    mypy
+  ];
+
+  pythonImportsCheck = [ "pytokens" ];
+
+  meta = with lib; {
+    description = "A Fast, spec compliant Python 3.14+ tokenizer that runs on older Pythons.";
+    homepage = "https://github.com/tusharsadhwani/pytokens";
+    license = licenses.mit;
+    mainProgram = "pytokens";
+    maintainers = with lib.maintainers; [ singhc7 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 207f461fcd1f..4020ea00db15 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16347,6 +16347,8 @@ self: super: with self; {
 
   pytmx = callPackage ../development/python-modules/pytmx { };
 
+  pytokens = callPackage ../development/python-modules/pytokens { };
+
   pytomlpp = callPackage ../development/python-modules/pytomlpp { };
 
   pytomorrowio = callPackage ../development/python-modules/pytomorrowio { };
