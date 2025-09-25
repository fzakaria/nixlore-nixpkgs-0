From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.fbs: init at 1.2.7
Date: Thu, 25 Sep 2025 09:21:08 +0000
Message-ID: <445989.patch.68a3878b11bb@nixpkgs.nixlore.dev>
In-Reply-To: <445989@nixpkgs.nixlore.dev>
References: <445989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445989/commits/68a3878b11bbfcfd83884708ec3dd9ee9dcdf5ab
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fbs/default.nix            | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/fbs/default.nix

diff --git a/pkgs/development/python-modules/fbs/default.nix b/pkgs/development/python-modules/fbs/default.nix
new file mode 100644
index 000000000000..c976c4f4fb74
--- /dev/null
+++ b/pkgs/development/python-modules/fbs/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  python,
+  buildPythonPackage,
+  setuptools,
+  fetchFromGitHub,
+  unittestCheckHook,
+  rsa,
+}:
+
+buildPythonPackage rec {
+  pname = "fbs";
+  version = "1.2.7";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mherrmann";
+    repo = "fbs";
+    tag = "v${version}";
+    hash = "sha256-m7q0sW6/vo9JxnMGwlg3v2NzzV6wLnagYwpf+9SQa6w=";
+  };
+
+  pythonRemoveDeps = [ "pyinstaller" ];
+
+  optional-dependencies = {
+    licensing = [
+      rsa
+    ];
+  };
+
+  nativeCheckInputs = [
+    setuptools
+    unittestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  # For now, only the runtime package is actually working, because the `fbs`
+  # project tooling is intentionally limited to python <= 3.6:
+  # https://github.com/mherrmann/fbs/blob/dbd3854106de6c17e052b627fb3be5fc35989b0a/fbs/__init__.py#L24
+  unittestFlagsArray = [ "tests/test_fbs_runtime" ];
+  pythonImportsCheck = [ "fbs_runtime" ];
+
+  # Not appropriate since we are not expecting to fulfill all dependencies of `fbs`, only `fbs_runtime`.
+  # Also pythonRemoveDeps is not working properly.
+  dontCheckRuntimeDeps = true;
+
+  meta = {
+    description = "Framework for creating cross-platform desktop applications with Python and Qt";
+    homepage = "https://build-system.fman.io";
+    license = lib.licenses.gpl3Plus;
+    platforms = python.meta.platforms;
+    changelog = "https://github.com/mherrmann/fbs/releases/tag/${src.tag}";
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6528c889bf3..754de53fbc5b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5115,6 +5115,8 @@ self: super: with self; {
 
   fb-re2 = callPackage ../development/python-modules/fb-re2 { };
 
+  fbs = callPackage ../development/python-modules/fbs { };
+
   fe25519 = callPackage ../development/python-modules/fe25519 { };
 
   feather-format = callPackage ../development/python-modules/feather-format { };
