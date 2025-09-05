From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.vectorchord: fix building with gcc.arch alderlake
Date: Fri, 05 Sep 2025 00:36:04 +0000
Message-ID: <440281.patch.8179c366b2b4@nixpkgs.nixlore.dev>
In-Reply-To: <440281@nixpkgs.nixlore.dev>
References: <440281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440281/commits/8179c366b2b492ca42e192522028833e379e6586
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0003-backport-gcc-arch-fix.diff           | 24 +++++++++++++++++++
 .../postgresql/ext/vectorchord/package.nix    |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/vectorchord/0003-backport-gcc-arch-fix.diff

diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/0003-backport-gcc-arch-fix.diff b/pkgs/servers/sql/postgresql/ext/vectorchord/0003-backport-gcc-arch-fix.diff
new file mode 100644
index 000000000000..2abe4f694211
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/vectorchord/0003-backport-gcc-arch-fix.diff
@@ -0,0 +1,24 @@
+diff --git a/crates/simd/cshim/x86_64.c b/crates/simd/cshim/x86_64.c
+index 8ba1357..f1b7b9e 100644
+--- a/crates/simd/cshim/x86_64.c
++++ b/crates/simd/cshim/x86_64.c
+@@ -27,7 +27,8 @@
+ typedef _Float16 f16;
+ typedef float f32;
+ 
+-__attribute__((target("arch=x86-64-v4,avx512fp16"))) float
++__attribute__((target("avx512bw,avx512cd,avx512dq,avx512vl,bmi,bmi2,lzcnt,"
++                      "movbe,popcnt,avx512fp16"))) float
+ fp16_reduce_sum_of_xy_v4fp16(f16 *restrict a, f16 *restrict b, size_t n) {
+   __m512h xy = _mm512_setzero_ph();
+   while (n >= 32) {
+@@ -47,7 +48,8 @@ fp16_reduce_sum_of_xy_v4fp16(f16 *restrict a, f16 *restrict b, size_t n) {
+   return _mm512_reduce_add_ph(xy);
+ }
+ 
+-__attribute__((target("arch=x86-64-v4,avx512fp16"))) float
++__attribute__((target("avx512bw,avx512cd,avx512dq,avx512vl,bmi,bmi2,lzcnt,"
++                      "movbe,popcnt,avx512fp16"))) float
+ fp16_reduce_sum_of_d2_v4fp16(f16 *restrict a, f16 *restrict b, size_t n) {
+   __m512h d2 = _mm512_setzero_ph();
+   while (n >= 32) {
diff --git a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
index eeb3bcef1e3e..46b779108edc 100644
--- a/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/vectorchord/package.nix
@@ -44,6 +44,10 @@ buildPgrxExtension (finalAttrs: {
     })
     # Add feature flags needed for features not yet stabilised in rustc stable
     ./0002-add-feature-flags.diff
+    # Fix building with gcc.arch = alderlake set
+    # Backport of fix in VectorChord 0.5.1
+    # https://github.com/tensorchord/VectorChord/pull/316
+    ./0003-backport-gcc-arch-fix.diff
   ];
 
   buildInputs = lib.optionals (useSystemJemalloc) [
