From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyvista-validation: init at 0.2.2
Date: Mon, 05 Oct 2026 00:36:15 +0000
Message-ID: <570328.patch.17847d405e0a@nixpkgs.nixlore.dev>
In-Reply-To: <570328@nixpkgs.nixlore.dev>
References: <570328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570328/commits/17847d405e0aac14ad4ceeb134c2d25f48e92369
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyvista-validation/default.nix            | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyvista-validation/default.nix

diff --git a/pkgs/development/python-modules/pyvista-validation/default.nix b/pkgs/development/python-modules/pyvista-validation/default.nix
new file mode 100644
index 000000000000..c8fcee83cbf4
--- /dev/null
+++ b/pkgs/development/python-modules/pyvista-validation/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  numpy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyvista-validation";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pyvista";
+    repo = "pyvista-validation";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LuY3AYWmsETjItFdgKcK6nRm5GYlqWbrznxYO+EaUYY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [
+    "pyvista_validation"
+  ];
+
+  meta = {
+    description = "Validate and standardize array-like input";
+    homepage = "https://github.com/pyvista/pyvista-validation";
+    changelog = "https://github.com/pyvista/pyvista-validation/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wegank ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b8e2496e56a..ed6d86cd34f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17509,6 +17509,8 @@ self: super: with self; {
 
   pyvista = callPackage ../development/python-modules/pyvista { };
 
+  pyvista-validation = callPackage ../development/python-modules/pyvista-validation { };
+
   pyviz-comms = callPackage ../development/python-modules/pyviz-comms { };
 
   pyvlx = callPackage ../development/python-modules/pyvlx { };
