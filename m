From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] WIP disable parallelism while building Firefox to try and limp one over the line
Date: Thu, 18 Jun 2026 09:48:03 +0000
Message-ID: <532941.patch.f3f3f6e2c247@nixpkgs.nixlore.dev>
In-Reply-To: <532941@nixpkgs.nixlore.dev>
References: <532941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532941/commits/f3f3f6e2c24774c248159e73b934360c5897c44a
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-mozilla-mach/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 67312aa0e186..a802c512b5f5 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -627,11 +627,12 @@ buildStdenv.mkDerivation {
 
   makeFlags = extraMakeFlags;
   separateDebugInfo = enableDebugSymbols;
-  enableParallelBuilding = true;
+  #enableParallelBuilding = true;
   env = {
     # if not explicitly set, wrong cc from buildStdenv would be used
     HOST_CC = "${llvmPackagesBuildBuild.stdenv.cc}/bin/cc";
     HOST_CXX = "${llvmPackagesBuildBuild.stdenv.cc}/bin/c++";
+    CARGO_BUILD_JOBS = "1";
   }
   // lib.optionalAttrs stdenv.hostPlatform.isMusl {
     # Firefox relies on nonstandard behavior of the glibc dynamic linker. It re-uses
