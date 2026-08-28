From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/82] ats2: fix build w/ glibc-2.42
Date: Fri, 28 Aug 2026 17:11:46 +0000
Message-ID: <557451.patch.3e6711e17867@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/3e6711e17867f8a8266951819d7845140a971b30
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344140882

`bsearch` is a macro now, so the `extern`-definition leads to a syntax
error. Not going to find out how to use sourceforge to send that though 🤷
---
 .../at/ats2/fix-build-glibc-2.44.patch        | 20 +++++++++++++++++++
 pkgs/by-name/at/ats2/package.nix              |  4 ++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/at/ats2/fix-build-glibc-2.44.patch

diff --git a/pkgs/by-name/at/ats2/fix-build-glibc-2.44.patch b/pkgs/by-name/at/ats2/fix-build-glibc-2.44.patch
new file mode 100644
index 000000000000..5cc48100c380
--- /dev/null
+++ b/pkgs/by-name/at/ats2/fix-build-glibc-2.44.patch
@@ -0,0 +1,20 @@
+diff --git a/prelude/CATS/array.cats b/prelude/CATS/array.cats
+index 70c7e3e..cec3b1d 100644
+--- a/prelude/CATS/array.cats
++++ b/prelude/CATS/array.cats
+@@ -56,6 +56,7 @@ void qsort
+   void *base, size_t nmemb, size_t size
+ , int(*compar)(const void *, const void *)
+ ) ; // end of [qsort]
++#ifndef bsearch
+ extern
+ void *bsearch
+ (
+@@ -64,6 +65,7 @@ void *bsearch
+ , size_t nmemb, size_t size
+ , int (*compar)(const void *, const void *)
+ ) ; // end of [bsearch]
++#endif
+ //
+ #define atspre_array_qsort qsort
+ #define atspre_array_bsearch bsearch
diff --git a/pkgs/by-name/at/ats2/package.nix b/pkgs/by-name/at/ats2/package.nix
index ea804a173894..4f1e7287ec16 100644
--- a/pkgs/by-name/at/ats2/package.nix
+++ b/pkgs/by-name/at/ats2/package.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation rec {
     sed -i 's/gcc/clang/g' utils/*/DATS/atscc_util.dats
   '';
 
+  patches = [
+    ./fix-build-glibc-2.44.patch
+  ];
+
   buildInputs = [ gmp ];
 
   # Disable parallel build, errors:
