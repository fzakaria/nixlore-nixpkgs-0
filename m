From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: 2025.10.13.00 -> 2026.01.05.00
Date: Tue, 06 Jan 2026 05:59:03 +0000
Message-ID: <477363.patch.5b01f39453e3@nixpkgs.nixlore.dev>
In-Reply-To: <477363@nixpkgs.nixlore.dev>
References: <477363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477363/commits/5b01f39453e378c987b625fdd61c83a6508df40c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fo/folly/fix-__type_pack_element.patch    | 34 -------------------
 pkgs/by-name/fo/folly/package.nix             | 18 ++--------
 2 files changed, 2 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/fo/folly/fix-__type_pack_element.patch

diff --git a/pkgs/by-name/fo/folly/fix-__type_pack_element.patch b/pkgs/by-name/fo/folly/fix-__type_pack_element.patch
deleted file mode 100644
index 8a43c6805b2a..000000000000
--- a/pkgs/by-name/fo/folly/fix-__type_pack_element.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From acccee8947977178f36d117cd9d3240cbdb5f018 Mon Sep 17 00:00:00 2001
-From: ihb2032 <1355790728@qq.com>
-Date: Wed, 10 Sep 2025 17:31:41 +0800
-Subject: [PATCH] fix(folly): Replace `__type_pack_element` in
- `ForeachTest.cpp` to support GCC 14
-
-The use of the `__type_pack_element` compiler builtin directly in function signatures in `folly/container/test/ForeachTest.cpp` causes a build failure with GCC 14. This is because the builtin is not intended for use in contexts that affect name mangling.
-
-This commit resolves the issue by replacing the direct usage of `__type_pack_element_t` with `std::tuple_element_t`. This is a standards-compliant library trait that provides the same functionality and is safe to use in function signatures.
-
-This change ensures that `ForeachTest` continues to compile successfully with newer versions of GCC, maintaining compiler compatibility.
-
-Signed-off-by: lyd1992 <liuyudong@iscas.ac.cn>
-
-Signed-off-by: ihb2032 <1355790728@qq.com>
----
- folly/container/test/ForeachTest.cpp | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/folly/container/test/ForeachTest.cpp b/folly/container/test/ForeachTest.cpp
-index c055f26effe..3adec1a7371 100644
---- a/folly/container/test/ForeachTest.cpp
-+++ b/folly/container/test/ForeachTest.cpp
-@@ -314,8 +314,8 @@ TEST(ForEach, FetchTestPreferIterator) {
- template <typename...>
- struct LargeTuple {};
- template <size_t I, typename... T>
--type_pack_element_t<I, T...>& get(LargeTuple<T...>&) {
--  static type_pack_element_t<I, T...> elem;
-+std::tuple_element_t<I, std::tuple<T...>>& get(LargeTuple<T...>&) {
-+  static std::tuple_element_t<I, std::tuple<T...>> elem;
-   return elem;
- }
- namespace std {
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index eca0493cc2f0..6eed71c0aa19 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -40,7 +40,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2025.10.13.00";
+  version = "2026.01.05.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "folly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k7PGxYF3HlNc5nPBV+MkELya/4yllkaMA37vcfES4NE=";
+    hash = "sha256-dE6i+giIjf6ZQNWI9JVasBkNXUrkxnglbqLQIdPsMq8=";
   };
 
   nativeBuildInputs = [
@@ -139,20 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # <https://github.com/facebook/folly/issues/2171>
     ./folly-fix-glog-0.7.patch
-
-    # Fix a GCC‐incompatible use of a private trait.
-    #
-    # Per Folly’s own documentation:
-    #
-    #     /// Under gcc, the builtin is available but does not mangle. Therefore, this
-    #     /// trait must not be used anywhere it might be subject to mangling, such as in
-    #     /// a return-type expression.
-    #
-    # See:
-    #
-    # * <https://github.com/facebook/folly/issues/2493>
-    # * <https://github.com/facebook/folly/pull/2499>
-    ./fix-__type_pack_element.patch
   ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170
