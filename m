From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.memoshelve: init at 1.0.5
Date: Thu, 23 Oct 2025 21:31:23 +0000
Message-ID: <455034.patch.c915f236f162@nixpkgs.nixlore.dev>
In-Reply-To: <455034@nixpkgs.nixlore.dev>
References: <455034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455034/commits/c915f236f162a3a58e1da142f4ca4bf1bf58b163
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/memoshelve/default.nix     | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/memoshelve/default.nix

diff --git a/pkgs/development/python-modules/memoshelve/default.nix b/pkgs/development/python-modules/memoshelve/default.nix
new file mode 100644
index 000000000000..81f46187f509
--- /dev/null
+++ b/pkgs/development/python-modules/memoshelve/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  pytestCheckHook,
+  numpy,
+  pytest-asyncio,
+  dill,
+}:
+
+buildPythonPackage rec {
+  pname = "memoshelve";
+  version = "1.0.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-JW1Uxr/4skPr8u4JzNZ+rpoSuE5q9eYsI0Tl47dkIgk=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+    pytest-asyncio
+    dill
+  ];
+  pythonImportsCheck = [ "memoshelve" ];
+
+  meta = with lib; {
+    description = "Python memoization library with shelve backend";
+    homepage = "https://pypi.org/project/memoshelve/";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4481f6a38c4e..9349834bccc2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9213,6 +9213,8 @@ self: super: with self; {
 
   memory-tempfile = callPackage ../development/python-modules/memory-tempfile { };
 
+  memoshelve = callPackage ../development/python-modules/memoshelve { };
+
   meraki = callPackage ../development/python-modules/meraki { };
 
   mercadopago = callPackage ../development/python-modules/mercadopago { };
