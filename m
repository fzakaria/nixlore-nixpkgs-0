From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.bytestruct: init at 0.2.0
Date: Thu, 29 Oct 2026 04:18:52 +0000
Message-ID: <580378.patch.eaed37b42a40@nixpkgs.nixlore.dev>
In-Reply-To: <580378@nixpkgs.nixlore.dev>
References: <580378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580378/commits/eaed37b42a4008a78225b276141904e5c5bd368f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bytestruct/default.nix     | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/bytestruct/default.nix

diff --git a/pkgs/development/python-modules/bytestruct/default.nix b/pkgs/development/python-modules/bytestruct/default.nix
new file mode 100644
index 000000000000..dfbe0cffd411
--- /dev/null
+++ b/pkgs/development/python-modules/bytestruct/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bytestruct";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "doronz88";
+    repo = "bytestruct";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Uc1RlBgVQ0PZYDHhm1QsWME/7qdFeixKUoDQUpV0H1k=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "bytestruct" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/doronz88/bytestruct/releases/tag/${finalAttrs.src.tag}";
+    description = "Typed, dependency-free binary records and codecs on top of struct";
+    homepage = "https://github.com/doronz88/bytestruct";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42a99e50f7e2..7d9887cfe98a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2828,6 +2828,8 @@ self: super: with self; {
 
   bytesize = toPythonModule (pkgs.libbytesize.override { python3Packages = self; });
 
+  bytestruct = callPackage ../development/python-modules/bytestruct { };
+
   bytewax = callPackage ../development/python-modules/bytewax { };
 
   cache = callPackage ../development/python-modules/cache { };
