From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.hoptorch: init at 0.1.4
Date: Sun, 07 Jun 2026 21:26:04 +0000
Message-ID: <529262.patch.23b63f22c828@nixpkgs.nixlore.dev>
In-Reply-To: <529262@nixpkgs.nixlore.dev>
References: <529262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529262/commits/23b63f22c82896772ba07412112aedfa0293c179
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hoptorch/default.nix       | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/hoptorch/default.nix

diff --git a/pkgs/development/python-modules/hoptorch/default.nix b/pkgs/development/python-modules/hoptorch/default.nix
new file mode 100644
index 000000000000..791367818bd8
--- /dev/null
+++ b/pkgs/development/python-modules/hoptorch/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # tests
+  setuptools,
+
+  # dependencies
+  pyvers,
+  torch,
+
+  # tests
+  llvmPackages,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "hoptorch";
+  version = "0.1.4";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "vmoens";
+    repo = "hoptorch";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rhX81MidgltQ2YQtUdYoK1Qtz7N7x9MpZIKDlZzN+vg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyvers
+    torch
+  ];
+
+  pythonImportsCheck = [ "hoptorch" ];
+
+  checkInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    # torch._inductor.exc.InductorError: CppCompileError: C++ compile error
+    # fatal error: 'omp.h' file not found
+    llvmPackages.openmp
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Small compatibility package for PyTorch higher-order operators";
+    homepage = "https://github.com/vmoens/hoptorch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89ca0b58fe5f..ce58f80c218c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7253,6 +7253,8 @@ self: super: with self; {
 
   hopcroftkarp = callPackage ../development/python-modules/hopcroftkarp { };
 
+  hoptorch = callPackage ../development/python-modules/hoptorch { };
+
   horimote = callPackage ../development/python-modules/horimote { };
 
   horizon-eda = callPackage ../development/python-modules/horizon-eda { inherit (pkgs) horizon-eda; };
