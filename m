From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lixPackageSets.{lix_2_{95,96},git}.lix: explicitly discard ignored result
Date: Fri, 23 Oct 2026 00:43:26 +0000
Message-ID: <577588.patch.bc152f2352b4@nixpkgs.nixlore.dev>
In-Reply-To: <577588@nixpkgs.nixlore.dev>
References: <577588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577588/commits/bc152f2352b404a901804e5ebeb2859424cb53e5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes building Lix on Darwin after https://github.com/NixOS/nixpkgs/pull/567433.
---
 .../lix/darwin-libcxx-nodiscard.patch         | 26 +++++++++++++++++++
 pkgs/tools/package-management/lix/default.nix |  3 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/package-management/lix/darwin-libcxx-nodiscard.patch

diff --git a/pkgs/tools/package-management/lix/darwin-libcxx-nodiscard.patch b/pkgs/tools/package-management/lix/darwin-libcxx-nodiscard.patch
new file mode 100644
index 000000000000..771cddb48d0d
--- /dev/null
+++ b/pkgs/tools/package-management/lix/darwin-libcxx-nodiscard.patch
@@ -0,0 +1,26 @@
+diff --git a/tests/unit/libutil/backoff.cc b/tests/unit/libutil/backoff.cc
+index 55ddf3fe74..2586fda3af 100644
+--- a/tests/unit/libutil/backoff.cc
++++ b/tests/unit/libutil/backoff.cc
+@@ -1,5 +1,6 @@ TEST(Backoff, defaults)
+ #include <gtest/gtest.h>
+ #include <lix/libutil/backoff.hh>
++#include <utility>
+ 
+ namespace nix {
+ TEST(Backoff, defaults)
+@@ -41,10 +42,10 @@ TEST(Backoff, capped)
+     );
+ 
+     BackoffTiming timings = *backoff.next();
+-    *backoff.next();
+-    *backoff.next();
+-    *backoff.next();
+-    *backoff.next();
++    std::ignore = *backoff.next();
++    std::ignore = *backoff.next();
++    std::ignore = *backoff.next();
++    std::ignore = *backoff.next();
+     timings = *backoff.next();
+     ASSERT_EQ(300000, timings.downloadTimeout.count());
+     ASSERT_FALSE(backoff.next().has_value());
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index e754aa855c0d..d082a2463444 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -184,6 +184,7 @@ lib.makeExtensible (
       lix-args = (import ./2.96.nix { inherit fetchFromGitea rustPlatform nix-update-script; }) // {
         patches = [
           ./lix-rs-tests-whole-archive.patch
+          ./darwin-libcxx-nodiscard.patch
         ];
       };
     };
@@ -194,6 +195,7 @@ lib.makeExtensible (
       lix-args = (import ./2.95.nix { inherit fetchFromGitea rustPlatform nix-update-script; }) // {
         patches = [
           lixFunctional2TimeoutPatch
+          ./darwin-libcxx-nodiscard.patch
         ];
       };
     };
@@ -204,6 +206,7 @@ lib.makeExtensible (
       lix-args = (import ./git.nix { inherit fetchFromGitea rustPlatform; }) // {
         patches = [
           ./lix-rs-tests-whole-archive.patch
+          ./darwin-libcxx-nodiscard.patch
         ];
       };
     };
