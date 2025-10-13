From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] python3Packages.remotezip2: init at 0.0.2
Date: Mon, 13 Oct 2025 03:47:48 +0000
Message-ID: <451546.patch.9c85c0164286@nixpkgs.nixlore.dev>
In-Reply-To: <451546@nixpkgs.nixlore.dev>
References: <451546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451546/commits/9c85c01642864c598d5d305e9542dc1299da23df
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/remotezip2/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/remotezip2/default.nix

diff --git a/pkgs/development/python-modules/remotezip2/default.nix b/pkgs/development/python-modules/remotezip2/default.nix
new file mode 100644
index 000000000000..64fd89f042e9
--- /dev/null
+++ b/pkgs/development/python-modules/remotezip2/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  python,
+  requests-mock,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "remotezip2";
+  version = "0.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "doronz88";
+    repo = "python-remotezip2";
+    tag = "v${version}";
+    hash = "sha256-UyfAoe9pXCGLGPIE2LSLvnIaju+nXt3s7ddGlpmJGUg=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  pythonImportsCheck = [ "remotezip2" ];
+
+  nativeCheckInputs = [
+    requests-mock
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} test_remotezip2.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    changelog = "https://github.com/doronz88/python-remotezip2/releases/tag/${src.tag}";
+    description = "Access zip file content hosted remotely without downloading the full file";
+    homepage = "https://github.com/doronz88/python-remotezip2";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b18f2d6c95f..72092d983cd9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15903,6 +15903,8 @@ self: super: with self; {
 
   remotezip = callPackage ../development/python-modules/remotezip { };
 
+  remotezip2 = callPackage ../development/python-modules/remotezip2 { };
+
   renault-api = callPackage ../development/python-modules/renault-api { };
 
   rencode = callPackage ../development/python-modules/rencode { };
