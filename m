From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pylightning: init at 26.06.9
Date: Thu, 08 Oct 2026 16:43:46 +0000
Message-ID: <571797.patch.bef5b4c055a5@nixpkgs.nixlore.dev>
In-Reply-To: <571797@nixpkgs.nixlore.dev>
References: <571797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571797/commits/bef5b4c055a55297f37e616ca398c1bd6263258b
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylightning/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylightning/default.nix

diff --git a/pkgs/development/python-modules/pylightning/default.nix b/pkgs/development/python-modules/pylightning/default.nix
new file mode 100644
index 000000000000..1223f748a6e3
--- /dev/null
+++ b/pkgs/development/python-modules/pylightning/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  pyln-client,
+}:
+
+buildPythonPackage {
+  pname = "pylightning";
+  pyproject = true;
+
+  # setup.py uses the version exported by pyln.client.
+  inherit (pyln-client) src version;
+
+  postUnpack = ''
+    sourceRoot=$sourceRoot/contrib/pylightning
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pyln-client ];
+
+  # The compatibility package has no test suite.
+  doCheck = false;
+
+  pythonImportsCheck = [ "lightning" ];
+
+  meta = {
+    description = "Compatibility library for the Core Lightning Python client";
+    homepage = "https://github.com/ElementsProject/lightning/tree/master/contrib/pylightning";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 92c026fe729e..811f648d6c7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15404,6 +15404,8 @@ self: super: with self; {
 
   pyliebherrhomeapi = callPackage ../development/python-modules/pyliebherrhomeapi { };
 
+  pylightning = callPackage ../development/python-modules/pylightning { };
+
   pylink-square = callPackage ../development/python-modules/pylink-square { };
 
   pylint = callPackage ../development/python-modules/pylint { };
