From: "Andrew Pan" <a@tny.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.ocpsvg: init at 0.5.0
Date: Wed, 13 Aug 2025 00:57:31 +0000
Message-ID: <433247.patch.d1f57dbdfbe6@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247/commits/d1f57dbdfbe617ea18290b1a72137e49104ce267
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ocpsvg/default.nix         | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ocpsvg/default.nix

diff --git a/pkgs/development/python-modules/ocpsvg/default.nix b/pkgs/development/python-modules/ocpsvg/default.nix
new file mode 100644
index 000000000000..3027c22dd702
--- /dev/null
+++ b/pkgs/development/python-modules/ocpsvg/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools-scm,
+  pytestCheckHook,
+  cadquery-ocp,
+  svgelements,
+}:
+let
+  pname = "ocpsvg";
+  version = "0.5.0";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-XNjb7Iv1kNNzqCquvqskGDgYWqsE7ihZ8zudeVa7+6Y=";
+  };
+in
+buildPythonPackage {
+  inherit src pname version;
+  pyproject = true;
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  dependencies = [
+    cadquery-ocp
+    svgelements
+  ];
+
+  meta = {
+    description = "Translator between OCP and svgelements";
+    homepage = "https://github.com/3MFConsortium/lib3mf_python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tnytown ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 477fa9a568a3..54547b1ab16a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11181,6 +11181,8 @@ self: super: with self; {
 
   ocifs = callPackage ../development/python-modules/ocifs { };
 
+  ocpsvg = callPackage ../development/python-modules/ocpsvg { };
+
   ocrmypdf = callPackage ../development/python-modules/ocrmypdf { tesseract = pkgs.tesseract5; };
 
   od = callPackage ../development/python-modules/od { };
