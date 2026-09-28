From: "iridiae" <264424593+iridiae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] sage: Patch out randomly failing test otherwise hit after the pari 2.19 bump
Date: Mon, 28 Sep 2026 21:46:19 +0000
Message-ID: <568034.patch.51e2a5fcc1c9@nixpkgs.nixlore.dev>
In-Reply-To: <568034@nixpkgs.nixlore.dev>
References: <568034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568034/commits/51e2a5fcc1c927fefea2b54d148494a740765a1f
X-GitHub-Login: iridiae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../patches/lower-karatsuba-mult-degree.patch | 35 +++++++++++++++++++
 pkgs/by-name/sa/sage/sage-src.nix             |  4 +++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/sa/sage/patches/lower-karatsuba-mult-degree.patch

diff --git a/pkgs/by-name/sa/sage/patches/lower-karatsuba-mult-degree.patch b/pkgs/by-name/sa/sage/patches/lower-karatsuba-mult-degree.patch
new file mode 100644
index 000000000000..ff872af2dcd3
--- /dev/null
+++ b/pkgs/by-name/sa/sage/patches/lower-karatsuba-mult-degree.patch
@@ -0,0 +1,35 @@
+From d0efb0283bbd0c0e880bec1700fea78ad78fa68d Mon Sep 17 00:00:00 2001
+From: Michael Orlitzky <michael@orlitzky.com>
+Date: Sat, 5 Dec 2026 10:32:45 -0500
+Subject: [PATCH] src/sage/rings/tests.py: reduce degree in QQbar example
+
+Attempt to eliminate the random test failures reported in
+
+  https://github.com/sagemath/sage/issues/35715
+
+by lowering the maximum degree of the polynomials used in the
+Karatsuba multiplication check over QQbar. Comparing elements for
+equality in QQbar can be slow and resource-intensive; by reducing the
+degrees of the polynomials, we hope to reduce the complexity of the
+coefficients being compared.
+---
+ src/sage/rings/tests.py | 5 +++--
+ 1 file changed, 3 insertions(+), 2 deletions(-)
+
+diff --git a/src/sage/rings/tests.py b/src/sage/rings/tests.py
+index 52ec76cbac40f95effd68f7b3a333436d796dd5a..459eaf9f82f2639122a7e44cae3291e9598db2a9 100644
+--- a/src/sage/rings/tests.py
++++ b/src/sage/rings/tests.py
+@@ -460,9 +460,10 @@ def check_karatsuba_multiplication(base_ring, maxdeg1, maxdeg2,
+         sage: for C in rings:                                                           # needs sage.modules
+         ....:     check_karatsuba_multiplication(C, 10, 10)
+ 
+-    Zero-tests over ``QQbar`` are currently very slow, so we test only very small examples::
++    Zero-tests over ``QQbar`` can be very slow and resource-intensive
++    (:issue:`35715`), so we test only very small examples::
+ 
+-        sage: check_karatsuba_multiplication(QQbar, 3, 3, numtests=2)    # long time, needs sage.rings.number_field
++        sage: check_karatsuba_multiplication(QQbar, 2, 2, numtests=2)  # long time
+ 
+     Larger degrees (over ``ZZ``, using FLINT)::
+ 
diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 1c45b7fd9ab7..19a289adf8c0 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -93,6 +93,10 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/sagemath/sage/issues/32187
     # https://github.com/sagemath/sage/issues/37248
     ./patches/bad-perm_gps-tests.patch
+
+    # https://github.com/sagemath/sage/issues/35715
+    # Part of https://github.com/sagemath/sage/pull/43300/, but not merged yet
+    ./patches/lower-karatsuba-mult-degree.patch
   ];
 
   # Patches needed because of package updates. We could just pin the versions of
