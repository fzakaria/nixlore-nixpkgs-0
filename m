From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dartsim: fix darwin build
Date: Mon, 17 Nov 2025 01:55:55 +0000
Message-ID: <462439.patch.50d3018696de@nixpkgs.nixlore.dev>
In-Reply-To: <462439@nixpkgs.nixlore.dev>
References: <462439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462439/commits/50d3018696de0679c3ba8bba2642c5ba583b5cb0
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dartsim/package.nix | 2 ++
 pkgs/by-name/fl/flann/package.nix   | 5 ++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dartsim/package.nix b/pkgs/by-name/da/dartsim/package.nix
index 1eb85897e2a7..c1c120016c29 100644
--- a/pkgs/by-name/da/dartsim/package.nix
+++ b/pkgs/by-name/da/dartsim/package.nix
@@ -138,6 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3Packages.pythonImportsCheckHook
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=deprecated-literal-operator";
+
   doCheck = true;
 
   pythonImportsCheck = [ "dartpy" ];
diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index dfb228ab97a0..7d17227a14af 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  postPatch = ''
+  # The LZ4 patch updates cmake_minimum_required to 3.12, but only for non-clang builds.
+  # For clang builds (like Darwin), we need to manually update it.
+  # ref. https://github.com/flann-lib/flann/pull/526 not merged yet
+  postPatch = lib.optionalString stdenv.cc.isClang ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.5)"
   '';
