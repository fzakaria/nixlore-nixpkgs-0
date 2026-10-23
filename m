From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.dllist: init at 2.0.0
Date: Fri, 23 Oct 2026 01:39:22 +0000
Message-ID: <577614.patch.5a72684c842f@nixpkgs.nixlore.dev>
In-Reply-To: <577614@nixpkgs.nixlore.dev>
References: <577614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577614/commits/5a72684c842f5e9b9b995b865af68226cadf31c0
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/dllist/default.nix         | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/dllist/default.nix

diff --git a/pkgs/development/python-modules/dllist/default.nix b/pkgs/development/python-modules/dllist/default.nix
new file mode 100644
index 000000000000..c15d330d9533
--- /dev/null
+++ b/pkgs/development/python-modules/dllist/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dllist";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "WardBrian";
+    repo = "dllist";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jCAxL7jfF3ty+3PwOFQgXCXmRWDcXZ9sXUJg0EmTEGI=";
+  };
+
+  postPatch =
+    # test_euler expects the test extension's path to contain /dllist/, the name of upstream's checkout.
+    ''
+      substituteInPlace test/test_linux.py test/test_macos.py \
+        --replace-fail \
+          '"/dllist/test/test_éxt/' \
+          '"/test/test_éxt/'
+    ''
+    # distutils was removed from the standard library in Python 3.12.
+    + ''
+      substituteInPlace "test/test_éxt/setup.py" \
+        --replace-fail \
+          "from distutils.core import" \
+          "from setuptools import"
+    '';
+
+  build-system = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # test_euler loads the test extension in test/test_éxt (the é tests a non-ASCII path) and checks that dllist then
+  # lists it; it skips itself if it can't import the extension. Build it in place, as upstream's CI does with
+  # `pip install -e`.
+  preCheck = ''
+    pushd "test/test_éxt"
+    python setup.py build_ext --inplace
+    popd
+    export PYTHONPATH="$PWD/test/test_éxt:$PYTHONPATH"
+  '';
+
+  pythonImportsCheck = [ "dllist" ];
+
+  meta = {
+    description = "List the shared libraries loaded by the current process";
+    homepage = "https://github.com/WardBrian/dllist";
+    changelog = "https://github.com/WardBrian/dllist/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ connorbaker ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5332331d0fdc..6aab472ebbdd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5072,6 +5072,8 @@ self: super: with self; {
 
   dlinfo = callPackage ../development/python-modules/dlinfo { };
 
+  dllist = callPackage ../development/python-modules/dllist { };
+
   dllogger = callPackage ../development/python-modules/dllogger { };
 
   dlms-cosem = callPackage ../development/python-modules/dlms-cosem { };
