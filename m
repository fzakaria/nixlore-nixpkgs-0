From: "Lyra Nightingale" <lyranight@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcp-brutal: init at 1.0.3
Date: Sun, 23 Nov 2025 16:00:31 +0000
Message-ID: <464303.patch.46d5d9cd7805@nixpkgs.nixlore.dev>
In-Reply-To: <464303@nixpkgs.nixlore.dev>
References: <464303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464303/commits/46d5d9cd7805cb13dc4ca21142ab602dda809a4b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tcp-brutal/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  6 +++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tcp-brutal/default.nix

diff --git a/pkgs/os-specific/linux/tcp-brutal/default.nix b/pkgs/os-specific/linux/tcp-brutal/default.nix
new file mode 100644
index 000000000000..43e0bdd69099
--- /dev/null
+++ b/pkgs/os-specific/linux/tcp-brutal/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tcp-brutal";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "apernet";
+    repo = "tcp-brutal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rx8JgQtelssslJhFAEKq73LsiHGPoML9Gxvw0lsLacI=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = [
+    "KERNEL_RELEASE=${kernel.modDirVersion}"
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    install brutal.ko -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/net/brutal
+  '';
+
+  meta = {
+    description = "Hysteria's congestion control algorithm ported to TCP, as a Linux kernel module";
+    homepage = "https://github.com/apernet/tcp-brutal";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ lyranight ];
+    broken = kernel.kernelOlder "4.9";
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 121f344a22b1..d2909b792e4f 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -554,6 +554,12 @@ in
           else
             null;
 
+        tcp-brutal =
+          if lib.versionAtLeast kernel.version "4.9" then
+            callPackage ../os-specific/linux/tcp-brutal { }
+          else
+            null;
+
         tuxedo-drivers =
           if lib.versionAtLeast kernel.version "4.14" then
             callPackage ../os-specific/linux/tuxedo-drivers { }
