From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlever: 0.5.48 -> 0.6.0
Date: Mon, 05 Oct 2026 10:52:58 +0000
Message-ID: <570461.patch.561de2d1c218@nixpkgs.nixlore.dev>
In-Reply-To: <570461@nixpkgs.nixlore.dev>
References: <570461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570461/commits/561de2d1c2183af3fea7d9e59a51229a9752036a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ad-freiburg/qlever/releases/tag/v0.6.0
Diff: https://github.com/ad-freiburg/qlever/compare/v0.5.48...v0.6.0

Assisted-By: `Space Bunny Free`
---
 ...ange-v3-borrowed-range-instantiation.patch | 61 ++++++++++++++++++
 .../qlever/link-boost-url-against-index.patch | 28 +++++++++
 pkgs/by-name/ql/qlever/package.nix            | 63 ++++++++++++++-----
 pkgs/by-name/ql/qlever/update.sh              | 24 +++----
 4 files changed, 151 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ql/qlever/fix-range-v3-borrowed-range-instantiation.patch
 create mode 100644 pkgs/by-name/ql/qlever/link-boost-url-against-index.patch

diff --git a/pkgs/by-name/ql/qlever/fix-range-v3-borrowed-range-instantiation.patch b/pkgs/by-name/ql/qlever/fix-range-v3-borrowed-range-instantiation.patch
new file mode 100644
index 000000000000..da39f2cf7816
--- /dev/null
+++ b/pkgs/by-name/ql/qlever/fix-range-v3-borrowed-range-instantiation.patch
@@ -0,0 +1,61 @@
+Hoist the `std::string_view` specialization of `enable_borrowed_range`
+
+When `RANGE_V3_COMBINE_WITH_STD` is defined, `range_fwd.hpp` declares a
+partial specialization of `std::ranges::enable_borrowed_range` that is
+constrained on `ranges::enable_borrowed_range<T>`. Forming that constraint
+instantiates the *primary* template `ranges::enable_borrowed_range` for
+whatever `T` is passed, which can happen before `range/access.hpp` has had a
+chance to declare its own partial specialization for
+`std::basic_string_view`. With GCC 16 that is diagnosed as
+
+  partial specialization of 'ranges::enable_borrowed_range<std::basic_string_view<_CharT, _Traits> >'
+  after instantiation of 'ranges::enable_borrowed_range<std::basic_string_view<char> >'
+
+Declaring the `std::basic_string_view` specialization right after the primary
+template in `range_fwd.hpp` guarantees it is visible before anything can
+instantiate the primary, so the constraint above resolves to the intended
+specialization.
+
+This is a local fix; upstream range-v3 has not addressed it yet.
+---
+ include/range/v3/range/access.hpp | 6 ------
+ include/range/v3/range_fwd.hpp   | 7 +++++++
+ 2 files changed, 7 insertions(+), 6 deletions(-)
+
+diff --git a/include/range/v3/range/access.hpp b/range/v3/range/access.hpp
+--- a/include/range/v3/range/access.hpp
++++ b/include/range/v3/range/access.hpp
+@@ -42,11 +42,6 @@
+
+ namespace ranges
+ {
+-#if defined(__cpp_lib_string_view) && __cpp_lib_string_view >= 201603L
+-    template<class CharT, class Traits>
+-    RANGES_INLINE_VAR constexpr bool
+-        enable_borrowed_range<std::basic_string_view<CharT, Traits>> = true;
+-#endif
+
+ // libstdc++'s <span> header only defines std::span when concepts
+ // are also enabled. https://gcc.gnu.org/bugzilla/show_bug.cgi?id=97869
+ #if defined(__cpp_lib_span) && __cpp_lib_span >= 202002L && \
+diff --git a/include/range/v3/range_fwd.hpp b/range/v3/range_fwd.hpp
+--- a/include/range/v3/range_fwd.hpp
++++ b/include/range/v3/range_fwd.hpp
+@@ -1,3 +1,4 @@
++#include <string_view>
+ /// \file
+ // Range v3 library
+ //
+@@ -538,6 +539,12 @@
+     template<typename R>
+     RANGES_INLINE_VAR constexpr bool enable_borrowed_range = false;
+
++#if defined(__cpp_lib_string_view) && __cpp_lib_string_view >= 201603L
++    template<class CharT, class Traits>
++    RANGES_INLINE_VAR constexpr bool
++        enable_borrowed_range<std::basic_string_view<CharT, Traits>> = true;
++#endif
++
+     namespace detail
+     {
+         template<typename R>
diff --git a/pkgs/by-name/ql/qlever/link-boost-url-against-index.patch b/pkgs/by-name/ql/qlever/link-boost-url-against-index.patch
new file mode 100644
index 000000000000..592ea00dd374
--- /dev/null
+++ b/pkgs/by-name/ql/qlever/link-boost-url-against-index.patch
@@ -0,0 +1,28 @@
+Link `Boost::url` against the `index` library
+
+`DeltaTriples.cpp` in the `index` library ends up using `boost::urls`
+(via `util/http/UrlParser.h`), so consumers of `index` such as
+`RdfParserTest` fail to link with
+
+  undefined reference to
+  'boost::urls::detail::throw_length_error(boost::source_location const&)'
+
+Only `sparqlExpressions` linked against `Boost::url`, and that happens too
+late to satisfy `index`. Link it against `index` as well.
+
+This matches what upstream does on `master`:
+https://github.com/ad-freiburg/qlever/commit/5e050486be4300b2c96a2b9d939be01f3deeb0e3#diff-cc990ff9f129e764c0cb155599a666cfbf183675cbc19661bad62baaa7bdfd9bR32-R34
+---
+ src/index/CMakeLists.txt | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/src/index/CMakeLists.txt b/src/index/CMakeLists.txt
+--- a/src/index/CMakeLists.txt
++++ b/src/index/CMakeLists.txt
+@@ -29,3 +29,6 @@ add_library(index
+         InputFileSpecification.cpp
+         TripleComponentConversions.cpp)
+ qlever_target_link_libraries(index qlever_util basicParser rdfParser vocabulary localVocab global)
++if (NOT REDUCED_FEATURE_SET_FOR_CPP17)
++    target_link_libraries(index PUBLIC Boost::url)
++endif()
diff --git a/pkgs/by-name/ql/qlever/package.nix b/pkgs/by-name/ql/qlever/package.nix
index 3e123db9aa74..7ae203ac20f6 100644
--- a/pkgs/by-name/ql/qlever/package.nix
+++ b/pkgs/by-name/ql/qlever/package.nix
@@ -19,16 +19,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qlever";
-  version = "0.5.48";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "ad-freiburg";
     repo = "qlever";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CqrwsUXjM5VwsNkLDkXgT6ZfqFZIuz2oPKVqO4z2t3A=";
+    hash = "sha256-T9EPRAt5WFaNJJi0WlX3mnLbn2WH/OGc6bs+Ig2liKk=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    # TODO: remove on next release
+    ./link-boost-url-against-index.patch
+  ];
+
   strictDeps = true;
 
   nativeBuildInputs = [
@@ -50,6 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
     # fixes error: inlining failed in call to 'always_inline' ... :
     # function body can be overwritten at link time
     "-fno-semantic-interposition"
+
+    # GCC 16 ICEs in `pass_late_warn_uninitialized` while pretty-printing the
+    # offending expression of a `-Wmaybe-uninitialized` warning, e.g. for
+    # `src/engine/IndexScan.cpp`. The reported warnings are false positives
+    # coming from abseil and libstdc++ internals anyway.
+    "-Wno-maybe-uninitialized"
   ];
 
   cmakeFlags = [
@@ -66,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
     # map external dependencies to FetchContent names
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_FSST" "${fsst}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_RE2" "${re2}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_URIPARSER" "${uriparser}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_OPENTELEMETRY-CPP" "${opentelemetry-cpp}")
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_PROMETHEUS-CPP" "${opentelemetry-cpp}/third_party/prometheus-cpp")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_GOOGLETEST" "${googletest}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_NLOHMANN-JSON" "${nlohmann-json}")
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ANTLR" "${antlr}")
@@ -88,15 +102,30 @@ stdenv.mkDerivation (finalAttrs: {
       re2 = fetchFromGitHub {
         owner = "google";
         repo = "re2";
-        rev = "bc0faab533e2b27b85b8ad312abf061e33ed6b5d";
-        hash = "sha256-cKXe8r5MUag/z+seem4Zg/gmqIQjaCY7DBxiKlrnXPs=";
+        rev = "972a15cedd008d846f1a39b2e88ce48d7f166cbd";
+        hash = "sha256-oEU+dz8ax1S36+f9OysjB0GnQj8mjZx1VsZ/UgckdDI=";
+      };
+
+      uriparser = fetchFromGitHub {
+        owner = "uriparser";
+        repo = "uriparser";
+        rev = "04d8b8df5e0c6bf6c06e472540c015943a613bd2";
+        hash = "sha256-k4hRy4kfsaxUNIITPNxzqVgl+AwiR1NpKcE9DtAbwxc=";
+      };
+
+      opentelemetry-cpp = fetchFromGitHub {
+        owner = "open-telemetry";
+        repo = "opentelemetry-cpp";
+        rev = "2d80af1b1d26e300d9c0f7f51fa360f22c773523";
+        hash = "sha256-rw7N1/pQiyOZZQBqQR6nysot7Z/2cXS4k8wlW1gzvV0=";
+        fetchSubmodules = true;
       };
 
       googletest = fetchFromGitHub {
         owner = "google";
         repo = "googletest";
-        rev = "7917641ff965959afae189afb5f052524395525c";
-        hash = "sha256-Pfkx/hgtqryPz3wI0jpZwlRRco0s2FLcvUX1EgTGFIw=";
+        rev = "973323ed64a05b128418e7eab67016db5ba049df";
+        hash = "sha256-Z4W2zFRHYoTnWmhrAP4jodqpub0dec4YWgjBzhp1fgA=";
       };
 
       nlohmann-json = fetchFromGitHub {
@@ -116,15 +145,20 @@ stdenv.mkDerivation (finalAttrs: {
       range-v3 = fetchFromGitHub {
         owner = "joka921";
         repo = "range-v3";
-        rev = "42340ef354f7b4e4660268b788e37008d9cc85aa";
-        hash = "sha256-/17XLLLuEkcqeklVtqlgtu19tNTT3bLRHrU1aOPLhTw=";
+        rev = "0e2a41b61694e823df1b7d77174b139253c7ac39";
+        hash = "sha256-afdekChP8rpJZuamDSWSdcrMWzCMmALXp6nyzhnE6kI=";
+        postFetch = ''
+          pushd $out
+          patch -p1 -i ${./fix-range-v3-borrowed-range-instantiation.patch}
+          popd
+        '';
       };
 
       spatialjoin = fetchFromGitHub {
         owner = "ad-freiburg";
         repo = "spatialjoin";
-        rev = "c358e479ebb5f40df99522e69a0b52d73416020b";
-        hash = "sha256-/BQzyCx1KxnOeLLZkvqno2KN/VHAEu228zrsJaqYu/c=";
+        rev = "d1170ee08f0b932c73ca53af75338eacb3e043f6";
+        hash = "sha256-+fSugNUX5iHk+WC5j7OGVyCZqhhX73AIek+wxOExlgE=";
         fetchSubmodules = true;
       };
 
@@ -138,15 +172,15 @@ stdenv.mkDerivation (finalAttrs: {
       abseil = fetchFromGitHub {
         owner = "abseil";
         repo = "abseil-cpp";
-        rev = "93ac3a4f9ee7792af399cebd873ee99ce15aed08";
-        hash = "sha256-a18+Yj9fvDigza4b2g38L96hge5feMwU6fgPmL/KVQU=";
+        rev = "255c84dadd029fd8ad25c5efb5933e47beaa00c7";
+        hash = "sha256-TJT2Kzc64zI42FAbbGWP3Sshh1dU/D/AtEpgZrrhebg=";
       };
 
       s2 = fetchFromGitHub {
         owner = "google";
         repo = "s2geometry";
-        rev = "5b5eccd54a08ae03b4467e79ffbb076d0b5f221e";
-        hash = "sha256-VjgGcGgQlKmjUq+JU0JpyhOZ9pqwPcBUFEPGV9XoHc0=";
+        rev = "a37aba69f14af676e9605cd9515c8aca6cef8342";
+        hash = "sha256-eMwSfQ+UfM0k6uMfd9NUYY/FioHKqGL0zY51cBnHaWM=";
       };
     };
 
@@ -160,6 +194,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Graph database implementing the RDF and SPARQL standards";
     homepage = "https://github.com/ad-freiburg/qlever";
+    changelog = "https://github.com/ad-freiburg/qlever/releases/tag/${finalAttrs.src.tag}";
     mainProgram = "qlever";
     platforms = lib.platforms.all;
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/ql/qlever/update.sh b/pkgs/by-name/ql/qlever/update.sh
index 90e86cfee76c..cdb2eec4552f 100755
--- a/pkgs/by-name/ql/qlever/update.sh
+++ b/pkgs/by-name/ql/qlever/update.sh
@@ -139,17 +139,19 @@ while read -r cmake_dep owner repo type submodules; do
 
     update_dep "$cmake_dep" "$owner" "$repo" "${type:-rev}" "${submodules:-false}"
 done <<'EOF'
-# CMAKE_DEP        OWNER         REPO                                TYPE  SUBMODULES
-fsst               cwida         fsst                                -     -
-re2                google        re2                                 -     -
-googletest         google        googletest                          -     -
-nlohmann-json      nlohmann      json                                tag   -
-antlr              antlr         antlr4                              -     -
-range-v3           joka921       range-v3                            -     -
-spatialjoin        ad-freiburg   spatialjoin                         -     true
-ctre               hanickadot    compile-time-regular-expressions    -     -
-abseil             abseil        abseil-cpp                          -     -
-s2                 google        s2geometry                          -     -
+# CMAKE_DEP        OWNER           REPO                                TYPE  SUBMODULES
+fsst               cwida           fsst                                -     -
+re2                google          re2                                 -     -
+uriparser          uriparser       uriparser                           -     -
+opentelemetry-cpp  open-telemetry  opentelemetry-cpp                   -     true
+googletest         google          googletest                          -     -
+nlohmann-json      nlohmann        json                                tag   -
+antlr              antlr           antlr4                              -     -
+range-v3           joka921         range-v3                            -     -
+spatialjoin        ad-freiburg     spatialjoin                         -     true
+ctre               hanickadot      compile-time-regular-expressions    -     -
+abseil             abseil          abseil-cpp                          -     -
+s2                 google          s2geometry                          -     -
 EOF
 
 echo ""
