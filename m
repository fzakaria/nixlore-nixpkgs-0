From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vowpal-wabbit: 9.11.2 -> 9.11.9
Date: Tue, 18 Aug 2026 19:09:38 +0000
Message-ID: <554024.patch.6c8029286654@nixpkgs.nixlore.dev>
In-Reply-To: <554024@nixpkgs.nixlore.dev>
References: <554024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554024/commits/6c8029286654defaa8fe48391d7635ce055c4340
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vowpal-wabbit/add-missing-includes.patch  | 36 -------------------
 pkgs/by-name/vo/vowpal-wabbit/package.nix     |  9 ++---
 2 files changed, 2 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/vo/vowpal-wabbit/add-missing-includes.patch

diff --git a/pkgs/by-name/vo/vowpal-wabbit/add-missing-includes.patch b/pkgs/by-name/vo/vowpal-wabbit/add-missing-includes.patch
deleted file mode 100644
index c800c305de28..000000000000
--- a/pkgs/by-name/vo/vowpal-wabbit/add-missing-includes.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/vowpalwabbit/config/include/vw/config/option.h b/vowpalwabbit/config/include/vw/config/option.h
-index fa584b15..97d7d92f 100644
---- a/vowpalwabbit/config/include/vw/config/option.h
-+++ b/vowpalwabbit/config/include/vw/config/option.h
-@@ -7,6 +7,7 @@
- #include "vw/common/vw_exception.h"
- #include "vw/common/vw_throw.h"
- 
-+#include <cstdint>
- #include <memory>
- #include <set>
- #include <sstream>
-diff --git a/vowpalwabbit/core/include/vw/core/feature_group.h b/vowpalwabbit/core/include/vw/core/feature_group.h
-index 569c54ca..6e390565 100644
---- a/vowpalwabbit/core/include/vw/core/feature_group.h
-+++ b/vowpalwabbit/core/include/vw/core/feature_group.h
-@@ -10,6 +10,7 @@
- 
- #include <algorithm>
- #include <cstddef>
-+#include <cstdint>
- #include <iterator>
- #include <memory>
- #include <numeric>
-diff --git a/vowpalwabbit/io/include/vw/io/io_adapter.h b/vowpalwabbit/io/include/vw/io/io_adapter.h
-index f5131085..9c57a449 100644
---- a/vowpalwabbit/io/include/vw/io/io_adapter.h
-+++ b/vowpalwabbit/io/include/vw/io/io_adapter.h
-@@ -4,6 +4,7 @@
- 
- #pragma once
- 
-+#include <cstdint>
- #include <functional>
- #include <memory>
- #include <string>
diff --git a/pkgs/by-name/vo/vowpal-wabbit/package.nix b/pkgs/by-name/vo/vowpal-wabbit/package.nix
index 53db42e22a73..fe14014afc63 100644
--- a/pkgs/by-name/vo/vowpal-wabbit/package.nix
+++ b/pkgs/by-name/vo/vowpal-wabbit/package.nix
@@ -15,7 +15,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vowpal-wabbit";
-  version = "9.11.2";
+  version = "9.11.9";
 
   __structuredAttrs = true;
 
@@ -23,15 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "VowpalWabbit";
     repo = "vowpal_wabbit";
     tag = finalAttrs.version;
-    hash = "sha256-A1Eqj843QidqVlADi6qEKFuw+T0h1FxkRwJ9oRTZgeU=";
+    hash = "sha256-4TvvTV51d4PjvRXOXFyJOpRJlPwulL+qIz62oig9P9g=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # https://github.com/VowpalWabbit/vowpal_wabbit/pull/4916
-    ./add-missing-includes.patch
-  ];
-
   postPatch = ''
     # Avoid duplicate add RapidJSON
     substituteInPlace ext_libs/ext_libs.cmake \
