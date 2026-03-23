From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] binaryen: 125 -> 126
Date: Mon, 23 Mar 2026 11:56:55 +0000
Message-ID: <502559.patch.a2afb8bf3e36@nixpkgs.nixlore.dev>
In-Reply-To: <502559@nixpkgs.nixlore.dev>
References: <502559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502559/commits/a2afb8bf3e36a80b8dbb88815ca32a3e4ec12042
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-14956 and CVE-2025-14957.

https://github.com/WebAssembly/binaryen/blob/version_126/CHANGELOG.md
(cherry picked from commit b958384f3dac47fa6e65f1cfd8bab16b6537b26c)
---
 pkgs/development/compilers/binaryen/default.nix | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 5955fea3e628..2da75d6c9dd2 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -4,7 +4,6 @@
   cmake,
   python3,
   fetchFromGitHub,
-  fetchpatch2,
   emscripten,
   gtest,
   lit,
@@ -21,26 +20,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "binaryen";
-  version = "125";
+  version = "126";
 
   src = fetchFromGitHub {
     owner = "WebAssembly";
     repo = "binaryen";
     rev = "version_${version}";
-    hash = "sha256-QG8ZhvjcTbhIfYkVfrjxd97v9KaG/A8jO69rPg99/ME=";
+    hash = "sha256-6KnPVIEtguuMHopm2vf6s+KZ3Ymf2rjFE/aXy1Kbn5E=";
   };
 
-  patches = [
-    # TODO: remove at next release
-    # fix build on aarch64/riscv64 with gcc15 but bug exists on all platforms.
-    (fetchpatch2 {
-      name = "fix-uninitialized-small-vector.patch";
-      # https://github.com/WebAssembly/binaryen/pull/8094
-      url = "https://github.com/WebAssembly/binaryen/commit/3ff3762bf7c83edcdfccad522de640f2b0928ae2.patch?full_index=1";
-      hash = "sha256-lhrXQJAaQ/4ofnpyVqhD08IuDxPRc7UPyZ8DoCfM9NE=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     python3
