From: "Johan Herland" <johan.herland@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.liger-kernel: init at 0.8.0
Date: Mon, 15 Jun 2026 08:27:32 +0000
Message-ID: <531922.patch.a2808548304e@nixpkgs.nixlore.dev>
In-Reply-To: <531922@nixpkgs.nixlore.dev>
References: <531922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531922/commits/a2808548304ec9485b95e4a4f0f16bd01b42cac8
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/liger-kernel/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/liger-kernel/default.nix

diff --git a/pkgs/development/python-modules/liger-kernel/default.nix b/pkgs/development/python-modules/liger-kernel/default.nix
new file mode 100644
index 000000000000..8454e6933a35
--- /dev/null
+++ b/pkgs/development/python-modules/liger-kernel/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  torch,
+  triton,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "liger-kernel";
+  version = "0.8.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "linkedin";
+    repo = "liger-kernel";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MAJ0goMxi8qA+ODd/kLIO7hp4dmNIOPLpSdkrm7hnnQ=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    torch
+    triton
+  ];
+
+  # Requires NVIDIA driver.
+  doCheck = false;
+
+  pythonImportsCheck = [ "liger_kernel" ];
+
+  meta = {
+    description = "Efficient Triton Kernels for LLM Training";
+    homepage = "https://github.com/linkedin/liger-kernel";
+    changelog = "https://github.com/linkedin/liger-kernel/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 11071cbaf5cc..44e64630d788 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9102,6 +9102,8 @@ self: super: with self; {
 
   lifx-emulator-core = callPackage ../development/python-modules/lifx-emulator-core { };
 
+  liger-kernel = callPackage ../development/python-modules/liger-kernel { };
+
   lightgbm = callPackage ../development/python-modules/lightgbm { };
 
   lightify = callPackage ../development/python-modules/lightify { };
