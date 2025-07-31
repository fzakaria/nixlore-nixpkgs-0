From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.intel-extension-for-pytorch: init at 2.7.0
Date: Thu, 31 Jul 2025 14:58:39 +0000
Message-ID: <429869.patch.18d6c0134c50@nixpkgs.nixlore.dev>
In-Reply-To: <429869@nixpkgs.nixlore.dev>
References: <429869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429869/commits/18d6c0134c5091f6ec7b353e0eea3cb59c05b267
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../intel-extension-for-pytorch/default.nix   | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/intel-extension-for-pytorch/default.nix

diff --git a/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix b/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix
new file mode 100644
index 000000000000..85d593e907e0
--- /dev/null
+++ b/pkgs/development/python-modules/intel-extension-for-pytorch/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  cmake,
+  ninja,
+  setuptools,
+
+  gitMinimal,
+
+  libgcc,
+  llvmPackages,
+
+  # dependencies
+  expecttest,
+  hypothesis,
+  packaging,
+  psutil,
+  torch,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "intel-extension-for-pytorch";
+  version = "2.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "intel-extension-for-pytorch";
+    tag = "v${version}+cpu";
+    fetchSubmodules = true;
+    # leaveDotGit = true;
+    deepClone = true;
+    # hash = "sha256-WpexEAAQFF95sANpFz6sk0qJ0td1kM+4Q68vSA0H8iY=";
+    # hash = "sha256-3wgVSBdsLh+QUu09o8IgRobw9omqLYZMmrtwLcLiSa4=";
+    hash = "sha256-rRtRmTlx/18WvbdMIrhskcwDRfDL7pB9RVZsteteB+M=";
+  };
+
+  build-system = [
+    cmake
+    ninja
+    setuptools
+  ];
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    gitMinimal
+  ];
+
+  buildInputs = [
+    (lib.getDev llvmPackages.openmp)
+    (lib.getDev libgcc)
+  ];
+
+  dependencies = [
+    expecttest
+    hypothesis
+    packaging
+    psutil
+    setuptools
+    torch
+  ];
+
+  pythonImportsCheck = [ "intel_extension_for_pytorch" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python package for extending the official PyTorch that can easily obtain performance on Intel platform";
+    homepage = "https://github.com/intel/intel-extension-for-pytorch";
+    changelog = "https://github.com/intel/intel-extension-for-pytorch/releases/tag/v${version}%2Bcpu";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 284c00c4b83a..ea244ff97d09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7037,6 +7037,10 @@ self: super: with self; {
 
   intbitset = callPackage ../development/python-modules/intbitset { };
 
+  intel-extension-for-pytorch =
+    callPackage ../development/python-modules/intel-extension-for-pytorch
+      { };
+
   intelhex = callPackage ../development/python-modules/intelhex { };
 
   intellifire4py = callPackage ../development/python-modules/intellifire4py { };
