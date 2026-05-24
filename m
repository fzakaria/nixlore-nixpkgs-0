From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fica: init at 0.4.1
Date: Sun, 24 May 2026 20:39:12 +0000
Message-ID: <523764.patch.08544ba5cb81@nixpkgs.nixlore.dev>
In-Reply-To: <523764@nixpkgs.nixlore.dev>
References: <523764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523764/commits/08544ba5cb81832edac6743c8ba0f7264ecd1efe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dde7586eb40cf1773cc8b31786a37232cb44bad1)
---
 .../python-modules/fica/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/fica/default.nix

diff --git a/pkgs/development/python-modules/fica/default.nix b/pkgs/development/python-modules/fica/default.nix
new file mode 100644
index 000000000000..73719ab51654
--- /dev/null
+++ b/pkgs/development/python-modules/fica/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  docutils,
+  pyyaml,
+  sphinx,
+  pytestCheckHook,
+  numpy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fica";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chrispyles";
+    repo = "fica";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A13xC8BGsPddsk8ZN2DeMCYc0phy/B4JD9shuoorOwg=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    docutils
+    pyyaml
+    sphinx
+  ];
+
+  pythonImportsCheck = [
+    "fica"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numpy
+  ];
+
+  meta = {
+    description = "Library for managing and documenting user configurations";
+    homepage = "https://github.com/chrispyles/fica";
+    changelog = "https://github.com/chrispyles/fica/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hhr2020 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc733bd1d42c..2d5b3b345119 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5565,6 +5565,8 @@ self: super: with self; {
 
   fiblary3-fork = callPackage ../development/python-modules/fiblary3-fork { };
 
+  fica = callPackage ../development/python-modules/fica { };
+
   fickling = callPackage ../development/python-modules/fickling { };
 
   fido2 = callPackage ../development/python-modules/fido2 { };
