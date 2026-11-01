From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dartsim: build with c++17
Date: Sun, 01 Nov 2026 21:29:34 +0000
Message-ID: <581945.patch.c396dc3ea70b@nixpkgs.nixlore.dev>
In-Reply-To: <581945@nixpkgs.nixlore.dev>
References: <581945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581945/commits/c396dc3ea70b94e6c1facc220b2706295895ff2f
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index c1c120016c29..f0e627dc6e3a 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -145,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
   pythonImportsCheck = [ "dartpy" ];
 
   cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17") # does not build with C++20
     (lib.cmakeBool "DART_VERBOSE" true)
     (lib.cmakeBool "DART_BUILD_DARTPY" pythonSupport)
     (lib.cmakeBool "DART_USE_SYSTEM_GOOGLEBENCHMARK" true)
