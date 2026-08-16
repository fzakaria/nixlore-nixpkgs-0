From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtest: modernize
Date: Sun, 16 Aug 2026 15:03:31 +0000
Message-ID: <553345.patch.c82cf3c8e7b3@nixpkgs.nixlore.dev>
In-Reply-To: <553345@nixpkgs.nixlore.dev>
References: <553345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553345/commits/c82cf3c8e7b325fe21cf4b527abac1a0f8bed397
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gt/gtest/package.nix b/pkgs/by-name/gt/gtest/package.nix
index 5e50d6cf223f..858098c7bc93 100644
--- a/pkgs/by-name/gt/gtest/package.nix
+++ b/pkgs/by-name/gt/gtest/package.nix
@@ -55,12 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!static))
   ]
   ++ lib.optionals (cxx_standard != null) [
-    "-DCMAKE_CXX_STANDARD=${cxx_standard}"
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxx_standard)
   ]
-  ++ lib.optional withAbseil "-DGTEST_HAS_ABSL=ON";
+  ++ lib.optional withAbseil (lib.cmakeBool "GTEST_HAS_ABSL" true);
 
   __structuredAttrs = true;
 
