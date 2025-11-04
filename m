From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catch2_3: fix pkgsLLVM checkPhase
Date: Tue, 04 Nov 2025 19:29:48 +0000
Message-ID: <458566.patch.badad8308587@nixpkgs.nixlore.dev>
In-Reply-To: <458566@nixpkgs.nixlore.dev>
References: <458566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458566/commits/badad8308587fdd97bdd5686be8e66ffe7d4c8c8
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catch2_3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catch2_3/package.nix b/pkgs/by-name/ca/catch2_3/package.nix
index 5afa01a642f5..586fa9f3d9ed 100644
--- a/pkgs/by-name/ca/catch2_3/package.nix
+++ b/pkgs/by-name/ca/catch2_3/package.nix
@@ -40,9 +40,9 @@ stdenv.mkDerivation rec {
     "-DCATCH_BUILD_TESTING=${if doCheck then "ON" else "OFF"}"
     "-DCATCH_ENABLE_WERROR=OFF"
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin && doCheck) [
+  ++ lib.optionals (stdenv.cc.isClang && doCheck) [
     # test has a faulty path normalization technique that won't work in
-    # our darwin build environment https://github.com/catchorg/Catch2/issues/1691
+    # our darwin/LLVM build environment https://github.com/catchorg/Catch2/issues/1691
     "-DCMAKE_CTEST_ARGUMENTS=-E;ApprovalTests"
   ];
 
