From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttvfast: init at 0.3.0
Date: Sat, 24 Oct 2026 10:01:02 +0000
Message-ID: <578241.patch.06de39f0b3ee@nixpkgs.nixlore.dev>
In-Reply-To: <578241@nixpkgs.nixlore.dev>
References: <578241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578241/commits/06de39f0b3ee0652436e6a0ca8b44b1113564fc6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/ttvfast/default.nix        | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/ttvfast/default.nix

diff --git a/pkgs/development/python-modules/ttvfast/default.nix b/pkgs/development/python-modules/ttvfast/default.nix
new file mode 100644
index 000000000000..bdb3d3e2f07a
--- /dev/null
+++ b/pkgs/development/python-modules/ttvfast/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  numpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ttvfast";
+  version = "0.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mindriot101";
+    repo = "ttvfast-python";
+    tag = "v${finalAttrs.version}";
+    # The TTVFast C sources are vendored as a git submodule
+    fetchSubmodules = true;
+    hash = "sha256-8uRJnqNgXBKAnJUEe1subsQktNkUnREWD4LuG873osE=";
+  };
+
+  # Drop the python2-compat `six` import (only used in the tests)
+  postPatch = ''
+    substituteInPlace testing/test_ttvfast.py \
+      --replace-fail "from six.moves import range" ""
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ttvfast" ];
+
+  nativeCheckInputs = [
+    numpy
+    pytestCheckHook
+  ];
+
+  # Import the installed package (with the compiled extension), not the source tree
+  preCheck = ''
+    rm -rf ttvfast
+  '';
+
+  enabledTestPaths = [ "testing" ];
+
+  meta = {
+    description = "Python wrapper for the TTVFast transit timing variation code";
+    homepage = "https://github.com/mindriot101/ttvfast-python";
+    changelog = "https://github.com/mindriot101/ttvfast-python/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..3b2d9671a372 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21393,6 +21393,8 @@ self: super: with self; {
 
   ttstokenizer = callPackage ../development/python-modules/ttstokenizer { };
 
+  ttvfast = callPackage ../development/python-modules/ttvfast { };
+
   tubes = callPackage ../development/python-modules/tubes { };
 
   tubeup = callPackage ../development/python-modules/tubeup { };
