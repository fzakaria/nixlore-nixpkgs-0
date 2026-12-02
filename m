From: "Kira Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] casacpp: fix build with libc++ in C++20
Date: Wed, 02 Dec 2026 21:07:32 +0000
Message-ID: <596804.patch.8300e26f3ce6@nixpkgs.nixlore.dev>
In-Reply-To: <596804@nixpkgs.nixlore.dev>
References: <596804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596804/commits/8300e26f3ce68a0e6a0405f8b3718bc66ba299e5
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix C++20 build on darwin due to std::mem_fn having no result type.

Assisted-by: Claude Code (claude-opus-5-5)
---
 ...posedFunctor-result_type-with-libcxx.patch | 28 +++++++++++++++++++
 pkgs/by-name/ca/casacpp/package.nix           |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ca/casacpp/Fix-ComposedFunctor-result_type-with-libcxx.patch

diff --git a/pkgs/by-name/ca/casacpp/Fix-ComposedFunctor-result_type-with-libcxx.patch b/pkgs/by-name/ca/casacpp/Fix-ComposedFunctor-result_type-with-libcxx.patch
new file mode 100644
index 000000000000..04657df9f2fc
--- /dev/null
+++ b/pkgs/by-name/ca/casacpp/Fix-ComposedFunctor-result_type-with-libcxx.patch
@@ -0,0 +1,28 @@
+Subject: Fix ComposedFunctor result_type with libc++ in C++20
+
+std::mem_fn no longer provides result_type in C++20 with libc++.
+Derive it with std::invoke_result_t instead.
+---
+--- a/stdcasa/UtilJ.h
++++ b/stdcasa/UtilJ.h
+@@ -26,6 +26,7 @@
+ #include <functional>
+ #include <iterator>
+ #include <map>
++#include <type_traits>
+ #include <set>
+ #include <vector>
+ 
+@@ -584,10 +585,10 @@
+ public:
+ 
+     typedef typename G::argument_type argument_type;
+-    typedef typename F::result_type result_type;
++    typedef std::invoke_result_t<F &, std::invoke_result_t<G &, argument_type>> result_type;
+     ComposedFunctor (F f, G g) : f_p (f), g_p (g) {}
+ 
+-    typename F::result_type operator() (typename G::argument_type x) { return f_p ( g_p (x)); }
++    result_type operator() (argument_type x) { return f_p ( g_p (x)); }
+ 
+ private:
+ 
diff --git a/pkgs/by-name/ca/casacpp/package.nix b/pkgs/by-name/ca/casacpp/package.nix
index 71860b40f962..8bb59b2a65d4 100644
--- a/pkgs/by-name/ca/casacpp/package.nix
+++ b/pkgs/by-name/ca/casacpp/package.nix
@@ -69,6 +69,10 @@ stdenv.mkDerivation (finalAttrs: {
     # fix missing LAPACK symbols
     #   ld: symbol(s) not found, dgetrf_ dgetri_ dposv_ dpotri_
     ./Link-synthesis-target-with-LAPACK-BLAS-libraries.patch
+
+    # Fix darwin (libc++) build with C++20
+    #   error: no type named 'result_type' in 'std::__mem_fn<casacore::String (VpPort::*)() const>'
+    ./Fix-ComposedFunctor-result_type-with-libcxx.patch
   ];
 
   postPatch = ''
