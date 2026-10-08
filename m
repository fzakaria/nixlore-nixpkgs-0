From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyln-client: init at 26.06.9
Date: Thu, 08 Oct 2026 16:43:45 +0000
Message-ID: <571797.patch.143a49ddc42a@nixpkgs.nixlore.dev>
In-Reply-To: <571797@nixpkgs.nixlore.dev>
References: <571797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571797/commits/143a49ddc42af63fd3a1d7681ee0b3a465075513
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyln-client/default.nix    | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyln-client/default.nix

diff --git a/pkgs/development/python-modules/pyln-client/default.nix b/pkgs/development/python-modules/pyln-client/default.nix
new file mode 100644
index 000000000000..96ecd7622552
--- /dev/null
+++ b/pkgs/development/python-modules/pyln-client/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  hatchling,
+  pyln-bolt7,
+  pyln-proto,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "pyln-client";
+  pyproject = true;
+
+  inherit (pyln-proto) src version;
+
+  postUnpack = ''
+    sourceRoot=$sourceRoot/contrib/pyln-client
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pyln-bolt7
+    pyln-proto
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonNamespaces = [ "pyln" ];
+
+  pythonImportsCheck = [ "pyln.client" ];
+
+  meta = {
+    description = "Client and plugin library for Core Lightning";
+    homepage = "https://github.com/ElementsProject/lightning/tree/master/contrib/pyln-client";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63b6b24cfac5..92c026fe729e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15428,6 +15428,8 @@ self: super: with self; {
 
   pyln-bolt7 = callPackage ../development/python-modules/pyln-bolt7 { };
 
+  pyln-client = callPackage ../development/python-modules/pyln-client { };
+
   pyln-proto = callPackage ../development/python-modules/pyln-proto { };
 
   pylnk3 = callPackage ../development/python-modules/pylnk3 { };
