From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xeger: init at 0.3.5
Date: Fri, 31 Oct 2025 15:56:42 +0000
Message-ID: <457285.patch.49df0d02ed8f@nixpkgs.nixlore.dev>
In-Reply-To: <457285@nixpkgs.nixlore.dev>
References: <457285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457285/commits/49df0d02ed8f1a75bad289b449e70e97da60b029
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xeger/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/xeger/default.nix

diff --git a/pkgs/development/python-modules/xeger/default.nix b/pkgs/development/python-modules/xeger/default.nix
new file mode 100644
index 000000000000..0dc10b852e91
--- /dev/null
+++ b/pkgs/development/python-modules/xeger/default.nix
@@ -0,0 +1,35 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "xeger";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "crdoconnor";
+    repo = "xeger";
+    tag = version;
+    hash = "sha256-XujytGzBwJ59C5VihuFUJUxqhyjOIU4sI60hXUqLQvM=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "xeger" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Library to generate random strings from regular expressions";
+    homepage = "https://github.com/crdoconnor/xeger";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f3c74406a29f..1821e238a78c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20374,6 +20374,8 @@ self: super: with self; {
 
   xeddsa = toPythonModule (callPackage ../development/python-modules/xeddsa { });
 
+  xeger = callPackage ../development/python-modules/xeger { };
+
   xen = toPythonModule (pkgs.xen.override { python3Packages = self; });
 
   xformers = callPackage ../development/python-modules/xformers {
