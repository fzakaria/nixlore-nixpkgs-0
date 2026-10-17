From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.acpi_call: install module through modules_install
Date: Sat, 17 Oct 2026 20:42:08 +0000
Message-ID: <575394.patch.c270cc02072b@nixpkgs.nixlore.dev>
In-Reply-To: <575394@nixpkgs.nixlore.dev>
References: <575394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575394/commits/c270cc02072bad2c69076eac36ae7633b2033727
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom installPhase copied acpi_call.ko manually, bypassing
scripts/Makefile.modinst. The module was therefore not stripped, not
compressed, and — since the kernel now signs modules deterministically
with kmodigest (PR #571181) — not signed and missing the per-module
certificate that the kmod aggregator expects next to every external
module, breaking the module closure of hosts using acpi_call.

Use the upstream install target, which runs the kernel's
modules_install, so modinst strips, signs and compresses the module and
emits acpi_call.ko.cer alongside it.

Assisted-by: Kilo Code (GLM-5.3-Flash)
---
 pkgs/os-specific/linux/acpi-call/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/acpi-call/default.nix b/pkgs/os-specific/linux/acpi-call/default.nix
index d0ac554fe8d6..dd880a9c2f0c 100644
--- a/pkgs/os-specific/linux/acpi-call/default.nix
+++ b/pkgs/os-specific/linux/acpi-call/default.nix
@@ -26,10 +26,12 @@ stdenv.mkDerivation {
 
   makeFlags = kernelModuleMakeFlags ++ [
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=misc"
+    "DEPMOD=true"
   ];
 
-  installPhase = ''
-    install -D acpi_call.ko $out/lib/modules/${kernel.modDirVersion}/misc/acpi_call.ko
+  postInstall = ''
     install -D -m755 examples/turn_off_gpu.sh $out/bin/test_discrete_video_off.sh
   '';
 
