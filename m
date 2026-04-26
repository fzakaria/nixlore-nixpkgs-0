From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Sun, 26 Apr 2026 20:51:21 +0000
Message-ID: <513782.patch.632f3b0e5fca@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782/commits/632f3b0e5fca9a57ea1293e340937b0144d76393
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/gtp5g/default.nix | 46 ++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix         |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/os-specific/linux/gtp5g/default.nix

diff --git a/pkgs/os-specific/linux/gtp5g/default.nix b/pkgs/os-specific/linux/gtp5g/default.nix
new file mode 100644
index 000000000000..13648be8d058
--- /dev/null
+++ b/pkgs/os-specific/linux/gtp5g/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  kmod,
+  kernel,
+  kernelModuleMakeFlags,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gtp5g";
+  version = "0.10.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "free5gc";
+    repo = "gtp5g";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GJV7iLCbjHn6YxyWLFqS+EATWdZVbVBoJMZdTVG/8bo=";
+  };
+
+  nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KVER=${kernel.modDirVersion}"
+  ];
+
+  installPhase = ''
+    install -Dm644 gtp5g.ko "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/gtp5g.ko"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GTP-U Linux Kernel Module";
+    homepage = "https://free5gc.org/";
+    changelog = "https://github.com/free5gc/gtp5g";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ felbinger ];
+    broken = lib.versionAtLeast kernel.version "6.18";
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 5102092fa6bb..352fcdd609fb 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -345,6 +345,8 @@ in
 
         gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
 
+        gtp5g = callPackage ../os-specific/linux/gtp5g { };
+
         hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };
 
         e1000e =
