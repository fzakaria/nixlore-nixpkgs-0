From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffiReal: fix loongarch64-linux build
Date: Sat, 28 Nov 2026 16:00:56 +0000
Message-ID: <594617.patch.137e07353d16@nixpkgs.nixlore.dev>
In-Reply-To: <594617@nixpkgs.nixlore.dev>
References: <594617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594617/commits/137e07353d16b4f7d1636809a3f1b422edd3bb8c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b964c67725d86353ede75fef57e96bbc98ed5ec)
---
 ...-ignore-return-buffer-for-void-calls.patch | 26 +++++++++++++++++++
 pkgs/by-name/li/libffiReal/package.nix        |  3 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch

diff --git a/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch b/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch
new file mode 100644
index 000000000000..8e5c35ee4472
--- /dev/null
+++ b/pkgs/by-name/li/libffiReal/loongarch-ignore-return-buffer-for-void-calls.patch
@@ -0,0 +1,26 @@
+From f9652a3535d0c83159175b472405c5c9ea6fb969 Mon Sep 17 00:00:00 2001
+From: Pluto Yang <yangyj.ee@gmail.com>
+Date: Thu, 19 Nov 2026 21:32:42 +0800
+Subject: [PATCH] loongarch: ignore return buffer for void calls
+
+ffi_type_void has size 1, so a non-NULL rvalue made ffi_call() copy one
+byte of the return register into the caller's buffer.  Skip unmarshalling
+for VOID, as the RISC-V port already does; without this,
+testsuite/libffi.call/return_void.c fails on loongarch64.
+---
+ src/loongarch/ffi.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/loongarch/ffi.c b/src/loongarch/ffi.c
+index ab0d929f8..d0072765e 100644
+--- a/src/loongarch/ffi.c
++++ b/src/loongarch/ffi.c
+@@ -507,7 +507,7 @@ ffi_call_int (ffi_cif *cif, void (*fn) (void), void *rvalue, void **avalue,
+   ffi_call_asm ((void *) alloc_base, cb.aregs, fn, closure);
+ 
+   cb.used_float = cb.used_integer = 0;
+-  if (!return_by_ref && rvalue)
++  if (!return_by_ref && rvalue && cif->rtype->type != FFI_TYPE_VOID)
+     unmarshal (&cb, cif->rtype, 0, rvalue);
+ }
+ 
diff --git a/pkgs/by-name/li/libffiReal/package.nix b/pkgs/by-name/li/libffiReal/package.nix
index 097f8a26e1f5..1c754766c82a 100644
--- a/pkgs/by-name/li/libffiReal/package.nix
+++ b/pkgs/by-name/li/libffiReal/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Threading tests need to be linked against pthread
     # See: https://github.com/libffi/libffi/pull/944
     ./freebsd-tsan-pthread.patch
+    # loongarch: ignore return buffer for void calls
+    # See: https://github.com/libffi/libffi/pull/1083
+    ./loongarch-ignore-return-buffer-for-void-calls.patch
   ];
 
   strictDeps = true;
