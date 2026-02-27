From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] linuxPackages.amdxdna: init
Date: Fri, 27 Feb 2026 19:00:20 +0000
Message-ID: <494907.patch.d8805ed18bfb@nixpkgs.nixlore.dev>
In-Reply-To: <494907@nixpkgs.nixlore.dev>
References: <494907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494907/commits/d8805ed18bfb7ed81cd7f64ae8a31b22ede0d8f5
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/amdxdna/default.nix | 62 ++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix           |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/os-specific/linux/amdxdna/default.nix

diff --git a/pkgs/os-specific/linux/amdxdna/default.nix b/pkgs/os-specific/linux/amdxdna/default.nix
new file mode 100644
index 000000000000..2cdf78334798
--- /dev/null
+++ b/pkgs/os-specific/linux/amdxdna/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  kernel,
+  xdna-driver,
+}:
+
+stdenv.mkDerivation {
+  pname = "amdxdna";
+  version = "${kernel.version}-${xdna-driver.version}";
+
+  inherit (xdna-driver) src;
+
+  sourceRoot = "${xdna-driver.src.name}/";
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  postPatch = ''
+    substituteInPlace src/driver/tools/configure_kernel.sh \
+      --replace-fail '$KERNEL_SRC/include' '$KERNEL_SRC/source/include'
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    pushd src
+      bash driver/tools/configure_kernel.sh
+    popd
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd src/driver/amdxdna
+      make KERNEL_SRC=$KERNEL_SRC -j $NIX_BUILD_CORES
+    popd
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    pushd src/driver/amdxdna
+      make -C $KERNEL_SRC M=$PWD/build/driver/amdxdna INSTALL_MOD_PATH=$out modules_install
+    popd
+
+    runHook postInstall
+  '';
+
+  env.KERNEL_SRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  meta = {
+    description = "AMD XDNA Driver (amdxdna.ko) for Linux";
+    homepage = "https://github.com/amd/xdna-driver";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 7261510a89f9..f78725ae9bbd 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -303,6 +303,8 @@ in
 
         amdgpu-i2c = callPackage ../os-specific/linux/amdgpu-i2c { };
 
+        amdxdna = callPackage ../os-specific/linux/amdxdna { };
+
         amneziawg = callPackage ../os-specific/linux/amneziawg { };
 
         apfs = callPackage ../os-specific/linux/apfs { };
