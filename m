From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: fix x86_64-darwin build
Date: Thu, 18 Jun 2026 14:34:22 +0000
Message-ID: <532997.patch.6a2b8031f1c6@nixpkgs.nixlore.dev>
In-Reply-To: <532997@nixpkgs.nixlore.dev>
References: <532997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532997/commits/6a2b8031f1c64316fcee5efa0e98efd15ca49c64
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/memset-benchmark-darwin.patch | 11 +++++++++++
 pkgs/by-name/fo/folly/package.nix                   |  5 +++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/fo/folly/memset-benchmark-darwin.patch

diff --git a/pkgs/by-name/fo/folly/memset-benchmark-darwin.patch b/pkgs/by-name/fo/folly/memset-benchmark-darwin.patch
new file mode 100644
index 000000000000..218789a22acb
--- /dev/null
+++ b/pkgs/by-name/fo/folly/memset-benchmark-darwin.patch
@@ -0,0 +1,11 @@
+--- a/folly/test/MemsetBenchmark.cpp
++++ b/folly/test/MemsetBenchmark.cpp
+@@ -40,7 +40,7 @@
+ 
+ template <void* memset_impl(void*, int, size_t)>
+ void bmMemset(void* buf, size_t length, size_t iters) {
+-#if !defined(__aarch64__)
++#if !defined(__aarch64__) && !defined(__APPLE__)
+   __asm__ volatile(".align 64\n");
+ #endif
+ #pragma unroll(1)
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 196179c9e423..379312d79ad4 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -144,6 +144,11 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/facebook/folly/pull/2561
     ./memset-memcpy-aarch64.patch
 
+    # `.align 64` is invalid on x86_64 Mach-O, where `.align` takes a
+    # power-of-two exponent (64 means 2^64). The guard only excluded
+    # aarch64, so add !__APPLE__ to also skip x86_64-darwin.
+    ./memset-benchmark-darwin.patch
+
     # Use feature detection directly instead of private standard library
     # macros to detect the presence of ASAN and otherwise fallback to
     # _not_ having ASAN.
