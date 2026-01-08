From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/30] re2: make gbenchmark test-only
Date: Thu, 08 Jan 2026 16:06:54 +0000
Message-ID: <478115.patch.b56665b555d8@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/b56665b555d8196d0f9c7789f46494545aeae8cd
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Only depend on gbenchmark when doCheck
- Set RE2_BUILD_TESTING accordingly
- Helps MinGW eval where gbenchmark is unavailable
---
 pkgs/by-name/re/re2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re2/package.nix b/pkgs/by-name/re/re2/package.nix
index cdbc130d70f1..14b7b51a085e 100644
--- a/pkgs/by-name/re/re2/package.nix
+++ b/pkgs/by-name/re/re2/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs = [
+  checkInputs = [
     gbenchmark
     gtest
   ];
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ abseil-cpp ] ++ lib.optionals (!stdenv.hostPlatform.isStatic) [ icu ];
 
   cmakeFlags = [
-    (lib.cmakeBool "RE2_BUILD_TESTING" true)
+    (lib.cmakeBool "RE2_BUILD_TESTING" finalAttrs.doCheck)
     (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--timeout;999999")
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" true)
   ];
 
-  doCheck = true;
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   passthru.tests = {
     inherit chromium grpc mercurial;
