From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: replace deprecated openmp pragma for gcc 16
Date: Sun, 02 Aug 2026 01:54:53 +0000
Message-ID: <548291.patch.e4058c0ed07a@nixpkgs.nixlore.dev>
In-Reply-To: <548291@nixpkgs.nixlore.dev>
References: <548291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548291/commits/e4058c0ed07a55bf5bdc3f72f87ede0c065aa83f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UCX uses the `#pragma omp master` declaration which is deprecated since
OpenMP 5.1. Since UCX builds with -Werror by default, this causes build
failures in GCC 16 which introduced the `deprecated-openmp` warning.
Accordingly, we replace it with the new `#pragma omp masked` version in
compilers which support OpenMP 5.1. This has been PRed upstream, but not
yet accepted, and so it is vendored here.

We elected to vendor a patch instead of just suppressing the warning or
`substituteInPlace`ing the pragma as some older compiler versions do
not support the new `#pragma omp masked` (this failed a *lot* in the
upstream PR CI) and older versions of GCC do not like the
`deprecated-openmp`. This seems the least fragile way to take this fix.
---
 .../uc/ucx/deprecated-openmp-pragma.patch       | 17 +++++++++++++++++
 pkgs/by-name/uc/ucx/package.nix                 |  8 ++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch

diff --git a/pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch b/pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch
new file mode 100644
index 000000000000..09a0c8d07642
--- /dev/null
+++ b/pkgs/by-name/uc/ucx/deprecated-openmp-pragma.patch
@@ -0,0 +1,17 @@
+diff --git a/src/tools/perf/perftest.c b/src/tools/perf/perftest.c
+index 52a1682f85..87e0511807 100644
+--- a/src/tools/perf/perftest.c
++++ b/src/tools/perf/perftest.c
+@@ -243,7 +243,11 @@
+ {
+ #if _OPENMP
+ #  pragma omp barrier
+-#  pragma omp master
++#  if _OPENMP >= 202011
++#    pragma omp masked
++#  else
++#    pragma omp master
++#  endif
+ #endif
+   {
+     sock_rte_group_t *group = rte_group;
diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index 2cfb1d498aad..20dff7a1c217 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -54,6 +54,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Td6L5wXDadIbHfk251bj6k9J3kIjqCYVx5lDso/u76M=";
   };
 
+  # UCX uses the `#pragma omp master` declaration which is deprecated since
+  # OpenMP 5.1. Since UCX builds with -Werror by default, this causes build
+  # failures in GCC 16 which introduced the `deprecated-openmp` warning.
+  # Accordingly, we replace it with the new `#pragma omp masked` version in
+  # compilers which support OpenMP 5.1.
+  # https://github.com/openucx/ucx/pull/11697
+  patches = [ ./deprecated-openmp-pragma.patch ];
+
   postPatch = ''
     patchShebangs config/nvcc_wrap.sh
   '';
