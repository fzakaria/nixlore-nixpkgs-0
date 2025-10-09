From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minisat: fix build with CMake 4
Date: Thu, 09 Oct 2025 05:20:43 +0000
Message-ID: <450176.patch.c4ea0f97d276@nixpkgs.nixlore.dev>
In-Reply-To: <450176@nixpkgs.nixlore.dev>
References: <450176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450176/commits/c4ea0f97d2767f3b6401b714c7eb7df6582f3bf1
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minisat/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/minisat/package.nix b/pkgs/by-name/mi/minisat/package.nix
index 3aba039e6f18..630e4b4d6e7f 100644
--- a/pkgs/by-name/mi/minisat/package.nix
+++ b/pkgs/by-name/mi/minisat/package.nix
@@ -6,17 +6,23 @@
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "minisat";
   version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "stp";
     repo = "minisat";
-    rev = "releases/${version}";
-    sha256 = "14vcbjnlia00lpyv2fhbmw3wbc9bk9h7bln9zpyc3nwiz5cbjz4a";
+    tag = "releases/${finalAttrs.version}";
+    hash = "sha256-iny5WPmR28H8/cnSdWCaK7HFB68LOrH9pQCoSK1cbJM=";
   };
 
+  postPatch = ''
+    substituteInPlace CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 2.6 FATAL_ERROR)' \
+      'cmake_minimum_required(VERSION 4.1)'
+  '';
+
   nativeBuildInputs = [ cmake ];
   buildInputs = [ zlib ];
 
@@ -29,4 +35,4 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     homepage = "http://minisat.se/";
   };
-}
+})
