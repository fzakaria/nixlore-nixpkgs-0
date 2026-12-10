From: "seeker" <gmx472@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: fix build under QEMU binfmt emulation
Date: Thu, 10 Dec 2026 08:48:26 +0000
Message-ID: <600237.patch.23c07ba8fe1a@nixpkgs.nixlore.dev>
In-Reply-To: <600237@nixpkgs.nixlore.dev>
References: <600237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600237/commits/23c07ba8fe1a6415da1476713acb0058be4c78fa
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The QEMU binfmt wrapper passes LD_* variables via -E. QEMU splits
-Wl,--gc-sections at the comma and rejects the second part as an
invalid environment assignment. This stops the emulated build before
the Makefile's startup checks can run.

Unexport LD_GC_SECTIONS in config_host.mk.in. The link rules still
expand it as a Make variable.
---
 pkgs/applications/office/libreoffice/default.nix      |  3 +++
 .../office/libreoffice/unexport-ld-gc-sections.patch  | 11 +++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/applications/office/libreoffice/unexport-ld-gc-sections.patch

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 3ec3fd3ee658..60429e9a1c56 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -376,6 +376,9 @@ stdenv.mkDerivation (finalAttrs: {
     (./skip-broken-tests- + variant + ".patch")
   ]
   ++ lib.optionals (variant == "stable") [
+    # QEMU's binfmt wrapper passes LD_* variables through -E, which splits
+    # the linker flag -Wl,--gc-sections at the comma.
+    ./unexport-ld-gc-sections.patch
     # Don't detect Qt paths from qmake, so our patched-in onese are used
     ./dont-detect-qt-paths-from-qmake.patch
   ]
diff --git a/pkgs/applications/office/libreoffice/unexport-ld-gc-sections.patch b/pkgs/applications/office/libreoffice/unexport-ld-gc-sections.patch
new file mode 100644
index 000000000000..ce2e37911dae
--- /dev/null
+++ b/pkgs/applications/office/libreoffice/unexport-ld-gc-sections.patch
@@ -0,0 +1,11 @@
+--- a/config_host.mk.in
++++ b/config_host.mk.in
+@@ -405,7 +405,7 @@
+ export LCMS2_CFLAGS=$(gb_SPACE)@LCMS2_CFLAGS@
+ export LCMS2_LIBS=$(gb_SPACE)@LCMS2_LIBS@
+ export LD=@LD@
+-export LD_GC_SECTIONS=@LD_GC_SECTIONS@
++unexport LD_GC_SECTIONS=@LD_GC_SECTIONS@
+ export LD_PLUGIN=@LD_PLUGIN@
+ @x_LDFLAGS@ export LDFLAGS=@LDFLAGS@
+ export LFS_CFLAGS=@LFS_CFLAGS@
