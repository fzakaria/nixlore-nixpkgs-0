From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blazesym-c: fix build on aarch64-linux
Date: Tue, 10 Nov 2026 10:40:07 +0000
Message-ID: <586040.patch.a79767f98176@nixpkgs.nixlore.dev>
In-Reply-To: <586040@nixpkgs.nixlore.dev>
References: <586040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586040/commits/a79767f98176a9adcf082b35d1c2e0cf00ccf40b
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libbpf-sys-linux-types-u128.patch         | 20 +++++++++++++++++++
 pkgs/by-name/bl/blazesym-c/package.nix        |  7 +++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/bl/blazesym-c/libbpf-sys-linux-types-u128.patch

diff --git a/pkgs/by-name/bl/blazesym-c/libbpf-sys-linux-types-u128.patch b/pkgs/by-name/bl/blazesym-c/libbpf-sys-linux-types-u128.patch
new file mode 100644
index 000000000000..b3f44373609d
--- /dev/null
+++ b/pkgs/by-name/bl/blazesym-c/libbpf-sys-linux-types-u128.patch
@@ -0,0 +1,20 @@
+# Port of libbpf commit f90a9c487d7542d91fa584b83b6a624a4fbeb341
+# ("include: add 128-bit integer types to linux/types.h") to the libbpf
+# copy vendored inside libbpf-sys: glibc's signal.h pulls in
+# asm/sigcontext.h, which uses __u128 on aarch64 (kernel 7.3 UAPI),
+# while the vendored types.h predates that typedef.
+
+--- a/libbpf/include/linux/types.h
++++ b/libbpf/include/linux/types.h
+@@ -12,6 +12,11 @@
+ #include <asm/types.h>
+ #include <asm/posix_types.h>
+ 
++#ifdef __SIZEOF_INT128__
++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
++#endif
++
+ #define __bitwise__
+ #define __bitwise __bitwise__
+ 
diff --git a/pkgs/by-name/bl/blazesym-c/package.nix b/pkgs/by-name/bl/blazesym-c/package.nix
index c6581790048f..11c28806339b 100644
--- a/pkgs/by-name/bl/blazesym-c/package.nix
+++ b/pkgs/by-name/bl/blazesym-c/package.nix
@@ -20,6 +20,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-uMb45eScPjJV3NXcqr6TMJQZI/IHYY9cXgprG2j4UJA=";
 
+  # glibc 2.44 aarch64 headers use __u128, which the libbpf vendored in
+  # libbpf-sys 1.7.0 does not provide yet (fixed upstream in f90a9c48).
+  postPatch = ''
+    crate=$(find "$cargoDepsCopy" -type d -name 'libbpf-sys-*' -print -quit)
+    patch -d "$crate" -p1 < ${./libbpf-sys-linux-types-u128.patch}
+  '';
+
   cargoBuildFlags = [
     "--package"
     "blazesym-c"
