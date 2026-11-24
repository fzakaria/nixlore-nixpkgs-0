From: "Philipp Middendorf" <philipp.middendorf@desy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nlojet: Fix outdated source and homepage URL
Date: Tue, 24 Nov 2026 15:26:37 +0000
Message-ID: <592620.patch.1dc36069287e@nixpkgs.nixlore.dev>
In-Reply-To: <592620@nixpkgs.nixlore.dev>
References: <592620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592620/commits/1dc36069287e901083672698769998eddcf28fc2
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlojet/nlojet_clang_fix.patch | 30 -------------------
 pkgs/by-name/nl/nlojet/package.nix            | 22 ++++++--------
 2 files changed, 9 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/nl/nlojet/nlojet_clang_fix.patch

diff --git a/pkgs/by-name/nl/nlojet/nlojet_clang_fix.patch b/pkgs/by-name/nl/nlojet/nlojet_clang_fix.patch
deleted file mode 100644
index 917c57e8cb47..000000000000
--- a/pkgs/by-name/nl/nlojet/nlojet_clang_fix.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff -rupN nlojet++-4.1.3-orig/nlo-hep/hep-lorentz/bits/hep-lorentzvector_complex.h nlojet++-4.1.3/nlo-hep/hep-lorentz/bits/hep-lorentzvector_complex.h
---- nlojet++-4.1.3-orig/nlo-hep/hep-lorentz/bits/hep-lorentzvector_complex.h	2010-05-11 11:06:00.000000000 -0400
-+++ nlojet++-4.1.3/nlo-hep/hep-lorentz/bits/hep-lorentzvector_complex.h	2014-08-23 03:22:51.000000000 -0400
-@@ -26,8 +26,11 @@
- namespace nlo {
- 
-   //   Spacializations
-+  template<>
-   class lorentzvector<std::complex<float> >;
-+  template<>
-   class lorentzvector<std::complex<double> >;
-+  template<>
-   class lorentzvector<std::complex<long double> >;
-   
-   template<>
-diff -rupN nlojet++-4.1.3-orig/nlo-hep/hep-lorentz/bits/hep-threevector_complex.h nlojet++-4.1.3/nlo-hep/hep-lorentz/bits/hep-threevector_complex.h
---- nlojet++-4.1.3-orig/nlo-hep/hep-lorentz/bits/hep-threevector_complex.h	2010-05-11 11:06:00.000000000 -0400
-+++ nlojet++-4.1.3/nlo-hep/hep-lorentz/bits/hep-threevector_complex.h	2014-08-23 03:23:09.000000000 -0400
-@@ -26,8 +26,11 @@
- namespace nlo {
-   
-   //    Specializations
-+  template<>
-   class threevector<std::complex<float> >;
-+  template<>
-   class threevector<std::complex<double> >;
-+  template<>
-   class threevector<std::complex<long double> >;
-   
-   template<>
diff --git a/pkgs/by-name/nl/nlojet/package.nix b/pkgs/by-name/nl/nlojet/package.nix
index cece7a15604e..6b4dd3e43a41 100644
--- a/pkgs/by-name/nl/nlojet/package.nix
+++ b/pkgs/by-name/nl/nlojet/package.nix
@@ -1,29 +1,25 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: rec {
   pname = "nlojet++";
   version = "4.1.3";
 
-  src = fetchurl {
-    url = "https://desy.de/~znagy/hep-programs/nlojet++/nlojet++-${finalAttrs.version}.tar.gz";
-    sha256 = "18qfn5kjzvnyh29x40zm2maqzfmrnay9r58n8pfpq5lcphdhhv8p";
+  src = fetchFromGitLab {
+    owner = "NLO";
+    repo = "nlojetxx";
+    rev = version;
+    domain = "gitlab.desy.de";
+    hash = "sha256-tVWjCX+O1ZtefxtyzKU7hfBodIeFDBRyqAcwLama9YE=";
   };
 
-  patches = [
-    ./nlojet_clang_fix.patch
-  ];
-
   env.CXXFLAGS = "-std=c++11";
 
-  # error: no member named 'finite' in the global namespace; did you mean simply 'finite'?
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-Dfinite=isfinite";
-
   meta = {
-    homepage = "http://www.desy.de/~znagy/Site/NLOJet++.html";
+    homepage = "https://gitlab.desy.de/nlo/nlojetxx";
     license = lib.licenses.gpl2;
     description = "Implementation of calculation of the hadron jet cross sections";
     platforms = lib.platforms.unix;
