From: "MUHAMMAD ALIF BIN MOHD HUSAINI" <102599991+EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.vendor-reset: unstable-2024-04-16 -> unstable-2026-06-29
Date: Sun, 15 Nov 2026 15:53:35 +0000
Message-ID: <588646.patch.e236dce2036a@nixpkgs.nixlore.dev>
In-Reply-To: <588646@nixpkgs.nixlore.dev>
References: <588646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588646/commits/e236dce2036ab0d063cff4341dc750f8928e9c75
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/vendor-reset/default.nix            | 14 +----
 .../vendor-reset/fix-linux-6.12-build.patch   | 56 -------------------
 2 files changed, 3 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch

diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
index bfa5cfa6c4fa..a6cf4a55374a 100644
--- a/pkgs/os-specific/linux/vendor-reset/default.nix
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -8,23 +8,15 @@
 
 stdenv.mkDerivation {
   pname = "vendor-reset";
-  version = "unstable-2024-04-16-${kernel.version}";
+  version = "unstable-2026-06-29-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "gnif";
     repo = "vendor-reset";
-    rev = "084881c6e9e11bdadaf05798e669568848e698a3";
-    hash = "sha256-Klu2uysbF5tH7SqVl815DwR7W+Vx6PyVDDLwoMZiqBI=";
+    rev = "cbb4dd50926337e0f9fe1dd1e8a74aa5cb3448a7";
+    hash = "sha256-oOiMXIARMSDWm/PChfPV/hJEHe1258Infu4NXC6okn8=";
   };
 
-  patches = [
-    # This is a temporary, vendored version of this upstream PR:
-    # https://github.com/gnif/vendor-reset/pull/86
-    # As soon as it is merged, we should be able to update this
-    # module and remove the patch.
-    ./fix-linux-6.12-build.patch
-  ];
-
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   hardeningDisable = [ "pic" ];
diff --git a/pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch b/pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch
deleted file mode 100644
index 8d967bba4724..000000000000
--- a/pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From ab1b34848097587aca1f248958358ddb1dc90917 Mon Sep 17 00:00:00 2001
-From: mfrischknecht <manuel.frischknecht@gmail.com>
-Date: Sat, 23 Nov 2024 23:43:53 +0100
-Subject: [PATCH 1/2] Import `unaligned.h` from `linux`
-
-`asm/unaligned.h` has been moved to `linux/unaligned.h` since Linux v. 6.12.
-C.f. e.g. https://github.com/torvalds/linux/commit/5f60d5f6bbc12e782fac78110b0ee62698f3b576
----
- src/amd/amdgpu/atom.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/amd/amdgpu/atom.c b/src/amd/amdgpu/atom.c
-index 333961f..d14c849 100644
---- a/src/amd/amdgpu/atom.c
-+++ b/src/amd/amdgpu/atom.c
-@@ -29,7 +29,7 @@
- #include <linux/slab.h>
- #include <linux/delay.h>
- #include <linux/version.h>
--#include <asm/unaligned.h>
-+#include <linux/unaligned.h>
- 
- //#include <drm/drm_util.h>
- //#include <drm/drm_print.h>
-
-From 54ffd6a012e7567b0288bc5fcc3678b545bd5aec Mon Sep 17 00:00:00 2001
-From: mfrischknecht <manuel.frischknecht@gmail.com>
-Date: Wed, 27 Nov 2024 07:09:37 +0100
-Subject: [PATCH 2/2] Make new include path conditional
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-…so the module builds for both kernels below 6.12 and above. Thanks, @VoodaGod!
-
-Co-authored-by: Jason Rensburger <l33tjas.0n@gmail.com>
----
- src/amd/amdgpu/atom.c | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/src/amd/amdgpu/atom.c b/src/amd/amdgpu/atom.c
-index d14c849..36d45ff 100644
---- a/src/amd/amdgpu/atom.c
-+++ b/src/amd/amdgpu/atom.c
-@@ -29,7 +29,11 @@
- #include <linux/slab.h>
- #include <linux/delay.h>
- #include <linux/version.h>
-+#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 12, 0)
-+#include <asm/unaligned.h>
-+#else
- #include <linux/unaligned.h>
-+#endif
- 
- //#include <drm/drm_util.h>
- //#include <drm/drm_print.h>
