From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python313Packages.py-iam-expand: init at 0.2.0
Date: Wed, 24 Sep 2025 18:43:22 +0000
Message-ID: <445863.patch.73e69a99b9a3@nixpkgs.nixlore.dev>
In-Reply-To: <445863@nixpkgs.nixlore.dev>
References: <445863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445863/commits/73e69a99b9a396f79c9b3e2d3ac27dafabfcb6d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to expand and deobfuscate AWS IAM actions

https://github.com/prowler-cloud/py-iam-expand
---
 .../python-modules/py-iam-expand/default.nix  | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-iam-expand/default.nix

diff --git a/pkgs/development/python-modules/py-iam-expand/default.nix b/pkgs/development/python-modules/py-iam-expand/default.nix
new file mode 100644
index 000000000000..4b0ee718f0d3
--- /dev/null
+++ b/pkgs/development/python-modules/py-iam-expand/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  iamdata,
+  poetry-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "py-iam-expand";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "prowler-cloud";
+    repo = "py-iam-expand";
+    tag = version;
+    hash = "sha256-P6PWf7qkc/8/BeRycYgvFApIaUrbhKq4h718Nrs817U=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ iamdata ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "py_iam_expand" ];
+
+  meta = {
+    description = "Module to expand and deobfuscate AWS IAM actions";
+    homepage = "https://github.com/prowler-cloud/py-iam-expand";
+    changelog = "https://github.com/prowler-cloud/py-iam-expand/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd68f0bbe029..e6528c889bf3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12432,6 +12432,8 @@ self: super: with self; {
 
   py-expression-eval = callPackage ../development/python-modules/py-expression-eval { };
 
+  py-iam-expand = callPackage ../development/python-modules/py-iam-expand { };
+
   py-improv-ble-client = callPackage ../development/python-modules/py-improv-ble-client { };
 
   py-libnuma = callPackage ../development/python-modules/py-libnuma { };
