From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swiftpm: fix linux build
Date: Fri, 13 Feb 2026 09:34:24 +0000
Message-ID: <490056.patch.28456d76de53@nixpkgs.nixlore.dev>
In-Reply-To: <490056@nixpkgs.nixlore.dev>
References: <490056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490056/commits/28456d76de53e28fe2eef8c606f9da57813f652b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20a48f24b407903f5b094225447d303b1b867ab9)
---
 pkgs/development/compilers/swift/swiftpm/default.nix |  1 +
 .../patches/llbuild-fix-missing-cstdint.patch        | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/development/compilers/swift/swiftpm/patches/llbuild-fix-missing-cstdint.patch

diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index 1de77a55bdff..9d8e414b72c9 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -259,6 +259,7 @@ let
 
     patches = [
       ./patches/llbuild-cmake-disable-rpath.patch
+      ./patches/llbuild-fix-missing-cstdint.patch
     ];
 
     postPatch = ''
diff --git a/pkgs/development/compilers/swift/swiftpm/patches/llbuild-fix-missing-cstdint.patch b/pkgs/development/compilers/swift/swiftpm/patches/llbuild-fix-missing-cstdint.patch
new file mode 100644
index 000000000000..9dcbe6502356
--- /dev/null
+++ b/pkgs/development/compilers/swift/swiftpm/patches/llbuild-fix-missing-cstdint.patch
@@ -0,0 +1,12 @@
+diff --git a/utils/unittest/googletest/src/gtest-death-test.cc b/utils/unittest/googletest/src/gtest-death-test.cc
+index ede8378..bdef225 100644
+--- a/utils/unittest/googletest/src/gtest-death-test.cc
++++ b/utils/unittest/googletest/src/gtest-death-test.cc
+@@ -33,6 +33,7 @@
+ #include "gtest/gtest-death-test.h"
+ 
+ #include <utility>
++#include <cstdint>
+ 
+ #include "gtest/internal/gtest-port.h"
+ #include "gtest/internal/custom/gtest.h"
