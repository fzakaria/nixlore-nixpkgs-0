From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] python3Packages.python-broadlink: init at 1.0.6
Date: Wed, 07 Oct 2026 16:29:19 +0000
Message-ID: <571402.patch.64c2d7a66af3@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/64c2d7a66af3e5e209d589232e568a8b6f52753d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces the existing broadlink library.
---
 .../python-broadlink/default.nix              | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-broadlink/default.nix

diff --git a/pkgs/development/python-modules/python-broadlink/default.nix b/pkgs/development/python-modules/python-broadlink/default.nix
new file mode 100644
index 000000000000..dfc16e0ccfa7
--- /dev/null
+++ b/pkgs/development/python-modules/python-broadlink/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cryptography,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "python-broadlink";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DAB-LABS";
+    repo = "python-broadlink";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d9ylgwumvOOLWVtMYMd38TTYFgH8ljaqbwZsjPwMBJ8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cryptography
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "broadlink"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Python module for controlling Broadlink RM2/3 (Pro) remote controls, A1 sensor platforms and SP2/3 smartplugs";
+    homepage = "https://github.com/DAB-LABS/python-broadlink";
+    changelog = "https://github.com/DAB-LABS/python-broadlink/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c185d3fa44f4..a5bfce65067d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16872,6 +16872,8 @@ self: super: with self; {
 
   python-box = callPackage ../development/python-modules/python-box { };
 
+  python-broadlink = callPackage ../development/python-modules/python-broadlink { };
+
   python-bsblan = callPackage ../development/python-modules/python-bsblan { };
 
   python-bugzilla = callPackage ../development/python-modules/python-bugzilla { };
