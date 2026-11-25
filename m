From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pymetis: init at 2025.2.2
Date: Wed, 25 Nov 2026 04:42:01 +0000
Message-ID: <592816.patch.913cbc3f1842@nixpkgs.nixlore.dev>
In-Reply-To: <592816@nixpkgs.nixlore.dev>
References: <592816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592816/commits/913cbc3f18425579c8fabb97e3b016ccd702f6d7
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymetis/default.nix        | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymetis/default.nix

diff --git a/pkgs/development/python-modules/pymetis/default.nix b/pkgs/development/python-modules/pymetis/default.nix
new file mode 100644
index 000000000000..c8e64facc4e5
--- /dev/null
+++ b/pkgs/development/python-modules/pymetis/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  meson-python,
+  pybind11,
+  metis,
+  typing-extensions,
+  pytestCheckHook,
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pymetis";
+  version = "2025.2.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ecbVbDDG8998x1VhfLrc/CUqF1zk5aWZgu2tDxq3HJk=";
+  };
+
+  build-system = [
+    meson-python
+    pybind11
+  ];
+
+  mesonFlags = [
+    (lib.mesonBool "use-shipped-metis" false)
+  ];
+
+  dependencies = [
+    metis
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [
+    "pymetis"
+  ];
+
+  # compiled extension modules
+  preCheck = ''
+    rm -r pymetis
+  '';
+
+  meta = {
+    description = "Python wrapper around Metis, a graph partitioning package";
+    homepage = "https://documen.tician.de/pymetis/";
+    downloadPage = "https://github.com/inducer/pymetis";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ stephen-huan ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 694a431febfc..2c75c8c20482 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15804,6 +15804,8 @@ self: super: with self; {
 
   pymeteoclimatic = callPackage ../development/python-modules/pymeteoclimatic { };
 
+  pymetis = callPackage ../development/python-modules/pymetis { };
+
   pymetno = callPackage ../development/python-modules/pymetno { };
 
   pymfy = callPackage ../development/python-modules/pymfy { };
