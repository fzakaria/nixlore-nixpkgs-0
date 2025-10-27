From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.numpy-typing-compat: init at 20250818.2.3
Date: Mon, 27 Oct 2025 20:25:58 +0000
Message-ID: <456289.patch.8665289c040b@nixpkgs.nixlore.dev>
In-Reply-To: <456289@nixpkgs.nixlore.dev>
References: <456289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456289/commits/8665289c040bfdcf17712b5b6d87740a45f7145c
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../numpy-typing-compat/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/numpy-typing-compat/default.nix

diff --git a/pkgs/development/python-modules/numpy-typing-compat/default.nix b/pkgs/development/python-modules/numpy-typing-compat/default.nix
new file mode 100644
index 000000000000..65be52b9dc8f
--- /dev/null
+++ b/pkgs/development/python-modules/numpy-typing-compat/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  uv-build,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "numpy-typing-compat";
+  version = "20250818.2.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "numpy_typing_compat";
+    inherit version;
+    hash = "sha256-cug9U1tjXWaLpzFeQ66AvhRppvrqb8ltMSUW85s9j6U=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "numpy_typing_compat"
+  ];
+
+  meta = {
+    description = "Static typing compatibility layer for older versions of NumPy";
+    homepage = "https://pypi.org/project/numpy-typing-compat/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ tm-drtina ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c30ff851608..85dd35dbdf20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10746,6 +10746,8 @@ self: super: with self; {
 
   numpy-stl = callPackage ../development/python-modules/numpy-stl { };
 
+  numpy-typing-compat = callPackage ../development/python-modules/numpy-typing-compat { };
+
   numpy_1 = callPackage ../development/python-modules/numpy/1.nix { };
 
   numpy_2 = callPackage ../development/python-modules/numpy/2.nix { };
