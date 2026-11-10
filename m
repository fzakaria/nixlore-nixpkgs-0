From: "Nicholas Sielicki" <nix@opensource.nslick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.efa: init at 3.4.0
Date: Tue, 10 Nov 2026 05:50:06 +0000
Message-ID: <585929.patch.92e9a4b57b35@nixpkgs.nixlore.dev>
In-Reply-To: <585929@nixpkgs.nixlore.dev>
References: <585929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585929/commits/92e9a4b57b3537abdc033049881def31883f6e96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Nicholas Sielicki <nix@opensource.nslick.com>
Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 76bd7b9e8dffab330131e6d4908667bf39b420d9)
---
 pkgs/os-specific/linux/efa/default.nix | 74 ++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/os-specific/linux/efa/default.nix

diff --git a/pkgs/os-specific/linux/efa/default.nix b/pkgs/os-specific/linux/efa/default.nix
new file mode 100644
index 000000000000..ffd8ebb9c3c2
--- /dev/null
+++ b/pkgs/os-specific/linux/efa/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  cmake,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+let
+  rev-prefix = "efa_linux_";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "efa";
+  version = "3.4.0";
+  name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  src = fetchFromGitHub {
+    owner = "amzn";
+    repo = "amzn-drivers";
+    tag = "${rev-prefix}${finalAttrs.version}";
+    hash = "sha256-F7ysRtUW+8xdrQDQN08/c21iF72aB1lhKAQrjYymbcQ=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/kernel/linux/efa";
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = [ cmake ] ++ kernel.moduleBuildDependencies;
+
+  postPatch = ''
+    patchShebangs --build config
+  '';
+
+  makeFlags = kernelModuleMakeFlags;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "KERNEL_DIR" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build")
+  ];
+
+  installTargets = [ "modules_install" ];
+
+  installFlags = kernelModuleMakeFlags ++ [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)/src"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    inherit rev-prefix;
+  };
+
+  meta = {
+    description = "Amazon Elastic Fabric Adapter (EFA) driver for Linux";
+    homepage = "https://github.com/amzn/amzn-drivers";
+    license = with lib.licenses; [
+      bsd2
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [
+      sielicki
+      ethancedwards8
+    ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
