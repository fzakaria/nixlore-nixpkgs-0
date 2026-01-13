From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyinfra-testgen: init at 0.1.1
Date: Tue, 13 Jan 2026 16:31:49 +0000
Message-ID: <479736.patch.f9709be5030b@nixpkgs.nixlore.dev>
In-Reply-To: <479736@nixpkgs.nixlore.dev>
References: <479736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479736/commits/f9709be5030bb2ea8d27033ea975ae7b9d494ffe
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyinfra-testgen/default.nix               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyinfra-testgen/default.nix

diff --git a/pkgs/development/python-modules/pyinfra-testgen/default.nix b/pkgs/development/python-modules/pyinfra-testgen/default.nix
new file mode 100644
index 000000000000..9a426e492ca6
--- /dev/null
+++ b/pkgs/development/python-modules/pyinfra-testgen/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  uv-build,
+  pyyaml,
+}:
+
+buildPythonPackage rec {
+  pname = "pyinfra-testgen";
+  version = "0.1.1";
+  pyproject = true;
+
+  # no tags on GitHub
+  src = fetchPypi {
+    pname = "pyinfra_testgen";
+    inherit version;
+    hash = "sha256-c5pZ0SfRXC50vJZfnnf0HQgImf7hi2oQ5/XKMVNzlpc=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.8.14,<0.9.0" uv_build
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "testgen" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Generate Python unit tests from JSON and YAML files";
+    homepage = "https://github.com/pyinfra-dev/testgen";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a2bbbc404c6b..d03660996f71 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13627,6 +13627,8 @@ self: super: with self; {
 
   pyinfra = callPackage ../development/python-modules/pyinfra { };
 
+  pyinfra-testgen = callPackage ../development/python-modules/pyinfra-testgen { };
+
   pyinotify = callPackage ../development/python-modules/pyinotify { };
 
   pyinputevent = callPackage ../development/python-modules/pyinputevent { };
