From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] below: fix aarch64 build with Linux 7.3 headers
Date: Wed, 02 Dec 2026 23:45:24 +0000
Message-ID: <596854.patch.65b6996fa965@nixpkgs.nixlore.dev>
In-Reply-To: <596854@nixpkgs.nixlore.dev>
References: <596854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596854/commits/65b6996fa96512d95433ac1c057f3ba71847c280
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 .../be/below/libbpf-128-bit-types.patch       | 35 +++++++++++++++++++
 pkgs/by-name/be/below/package.nix             |  8 +++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/be/below/libbpf-128-bit-types.patch

diff --git a/pkgs/by-name/be/below/libbpf-128-bit-types.patch b/pkgs/by-name/be/below/libbpf-128-bit-types.patch
new file mode 100644
index 000000000000..42161f0be54d
--- /dev/null
+++ b/pkgs/by-name/be/below/libbpf-128-bit-types.patch
@@ -0,0 +1,35 @@
+From f90a9c487d7542d91fa584b83b6a624a4fbeb341 Mon Sep 17 00:00:00 2001
+From: Daniel Golle <daniel@makrotopia.org>
+Date: Mon, 7 Sep 2026 16:54:26 +0100
+Subject: [PATCH] include: add 128-bit integer types to linux/types.h
+
+Linux 7.3 declares the fpsimd registers in the arm64 sigcontext as
+__u128 instead of __uint128_t, see kernel commit d4bf9e08d412 ("arm64:
+uapi: Use __u128 instead of __uint128_t in UAPI headers"). The private
+linux/types.h in include/ shadows the kernel's linux/types.h while
+building libbpf, so with glibc, whose signal.h pulls in
+asm/sigcontext.h, the build fails with an unknown type name __u128.
+Add the __s128 and __u128 typedefs as the kernel's uapi and tools
+headers define them.
+
+Signed-off-by: Daniel Golle <daniel@makrotopia.org>
+---
+ include/linux/types.h | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/include/linux/types.h b/include/linux/types.h
+index cfb558ac3..3560e9539 100644
+--- a/include/linux/types.h
++++ b/include/linux/types.h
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
diff --git a/pkgs/by-name/be/below/package.nix b/pkgs/by-name/be/below/package.nix
index 7b57b860120e..0b68af43e4a6 100644
--- a/pkgs/by-name/be/below/package.nix
+++ b/pkgs/by-name/be/below/package.nix
@@ -26,6 +26,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   prePatch = ''
     sed -i "s,ExecStart=.*/bin,ExecStart=$out/bin," etc/below.service
   '';
+
+  # Fix compilation with Linux 7.3+ headers on aarch64.
+  # Remove when the vendored libbpf is updated to 1.8.0 or later.
+  postPatch = ''
+    patch -p1 -d "$cargoDepsCopy"/source-registry-*/libbpf-sys-*/libbpf \
+      < ${./libbpf-128-bit-types.patch}
+  '';
+
   postInstall = ''
     install -d $out/lib/systemd/system
     install -t $out/lib/systemd/system etc/below.service
