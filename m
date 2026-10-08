From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pyln-bolt7: init at 1.0.246
Date: Thu, 08 Oct 2026 16:43:44 +0000
Message-ID: <571797.patch.caaa1450ad5f@nixpkgs.nixlore.dev>
In-Reply-To: <571797@nixpkgs.nixlore.dev>
References: <571797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571797/commits/caaa1450ad5fb4ca2ac02fc9112b8ea25143a9ab
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyln-bolt7/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyln-bolt7/default.nix

diff --git a/pkgs/development/python-modules/pyln-bolt7/default.nix b/pkgs/development/python-modules/pyln-bolt7/default.nix
new file mode 100644
index 000000000000..8da22b1ea5b2
--- /dev/null
+++ b/pkgs/development/python-modules/pyln-bolt7/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  hatchling,
+  pyln-proto,
+  pytestCheckHook,
+}:
+
+buildPythonPackage {
+  pname = "pyln-bolt7";
+  # Defined in contrib/pyln-spec/bolt7/pyproject.toml.
+  version = "1.0.246";
+  pyproject = true;
+
+  inherit (pyln-proto) src;
+
+  postUnpack = ''
+    sourceRoot=$sourceRoot/contrib/pyln-spec/bolt7
+  '';
+
+  build-system = [ hatchling ];
+
+  dependencies = [ pyln-proto ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonNamespaces = [ "pyln.spec" ];
+
+  pythonImportsCheck = [ "pyln.spec.bolt7" ];
+
+  meta = {
+    description = "BOLT7 Lightning Network node and channel discovery specification";
+    homepage = "https://github.com/ElementsProject/lightning/tree/master/contrib/pyln-spec/bolt7";
+    license = with lib.licenses; [
+      mit
+      cc-by-40
+    ];
+    maintainers = with lib.maintainers; [ prusnak ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a35c30450bff..63b6b24cfac5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15426,6 +15426,8 @@ self: super: with self; {
 
   pylitterbot = callPackage ../development/python-modules/pylitterbot { };
 
+  pyln-bolt7 = callPackage ../development/python-modules/pyln-bolt7 { };
+
   pyln-proto = callPackage ../development/python-modules/pyln-proto { };
 
   pylnk3 = callPackage ../development/python-modules/pylnk3 { };
