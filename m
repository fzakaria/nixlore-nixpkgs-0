From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.aws-neuronx: init at 2.31.7.0
Date: Mon, 30 Nov 2026 03:23:12 +0000
Message-ID: <595345.patch.f3f3b6f9976d@nixpkgs.nixlore.dev>
In-Reply-To: <595345@nixpkgs.nixlore.dev>
References: <595345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595345/commits/f3f3b6f9976dbf11bb86bc4cc3b2d41024f79879
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 3d2fc3a03de85c05ed94ba33bb90b19aabe42b5f)
---
 .../os-specific/linux/aws-neuronx/default.nix | 58 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/os-specific/linux/aws-neuronx/default.nix

diff --git a/pkgs/os-specific/linux/aws-neuronx/default.nix b/pkgs/os-specific/linux/aws-neuronx/default.nix
new file mode 100644
index 000000000000..6c6ecb59b18d
--- /dev/null
+++ b/pkgs/os-specific/linux/aws-neuronx/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aws-neuronx";
+  version = "2.31.7.0";
+  name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  src = fetchFromGitHub {
+    owner = "aws-neuron";
+    repo = "aws-neuron-driver";
+    tag = finalAttrs.version;
+    hash = "sha256-FkGAyDjHit7aYajMaJoF4tVDHbfb+8OlCze+ZMIr8kA=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
+  buildFlags = [ "modules" ];
+
+  installTargets = [ "modules_install" ];
+
+  installFlags = [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+  ];
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "Kernel driver supporting AWS Neuron SDK (Inferentia/Trainium)";
+    homepage = "https://github.com/aws-neuron/aws-neuron-driver";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 1def5eaf0715..f48a0ad8f533 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -297,6 +297,8 @@ in
 
         apfs = callPackage ../os-specific/linux/apfs { };
 
+        aws-neuronx = callPackage ../os-specific/linux/aws-neuronx { };
+
         ax99100 = callPackage ../os-specific/linux/ax99100 { };
 
         batman_adv = callPackage ../os-specific/linux/batman-adv { };
