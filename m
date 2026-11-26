From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_minizinc:_2.10.1_=E2=86=92_2.11.0?=
Date: Thu, 26 Nov 2026 06:22:11 +0000
Message-ID: <593454.patch.0687204089e3@nixpkgs.nixlore.dev>
In-Reply-To: <593454@nixpkgs.nixlore.dev>
References: <593454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593454/commits/0687204089e3443d93073b435abfa1ea99687d86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6884d86415ede8de83c9928abe2e01918a878363)
---
 pkgs/by-name/mi/minizinc/package.nix | 46 +++++++++++++++++++---------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mi/minizinc/package.nix b/pkgs/by-name/mi/minizinc/package.nix
index ad3e243bd7dd..6b9b06327557 100644
--- a/pkgs/by-name/mi/minizinc/package.nix
+++ b/pkgs/by-name/mi/minizinc/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+  fetchurl,
   callPackage,
   jq,
   cmake,
@@ -13,28 +13,46 @@
   zlib,
 }:
 
+let
+  # The URLs and hashes below are taken from the cmake configuration files
+  fetch =
+    { url, hash }@arg:
+    {
+      inherit url;
+      file = fetchurl arg;
+    };
+  mimalloc = fetch {
+    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v3.5.3.tar.gz";
+    hash = "sha256:3b4a15153a59905995f7070296ed604bb5ccc00cabb8b93446931aff77224d47";
+  };
+  tree-sitter = fetch {
+    url = "https://github.com/tree-sitter/tree-sitter/archive/refs/tags/v0.26.12.tar.gz";
+    hash = "sha256:428e2b182fe38eddc100d8bd851e47c96921a69281b66abafc25ba4b0aaeeeab";
+  };
+  tree_feller = fetch {
+    url = "https://github.com/Dekker1/tree-feller/archive/refs/tags/v0.1.1.tar.gz";
+    hash = "sha256:4a6b463da95ec6a9a1014732df6e77dabdb5e20c95cd9005107d1d4596e92cf9";
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizinc";
-  version = "2.10.1";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "libminizinc";
     tag = finalAttrs.version;
-    hash = "sha256-FYXofYaAGYMIlzwQV2rP+1Sv8OYbaqH4jHzB4J4c8G4=";
+    hash = "sha256-uCm/LVxBGIguURt67uomH4LBr6mcttDMqZABLvpZH+U=";
   };
 
-  patches = [
-    # Compatibility with Gecode 6.5.0
-    (fetchpatch {
-      url = "https://github.com/MiniZinc/libminizinc/commit/4a84a48ac8fb31010a421a038a0cfbcac501ee1f.patch";
-      includes = [
-        "CMakeLists.txt"
-        "cmake/*"
-      ];
-      hash = "sha256-W4wkylQalL8j0eTVDimMr6hzth8zfzFzPrWvLZ4+PBo=";
-    })
-  ];
+  preConfigure = ''
+    substituteInPlace cmake/targets/libminizinc_parser.cmake \
+    --replace-fail ${tree-sitter.url} "${tree-sitter.file}" \
+    --replace-fail ${tree_feller.url} "${tree_feller.file}"
+    substituteInPlace cmake/targets/libmzn.cmake \
+    --replace-fail ${mimalloc.url} "${mimalloc.file}"
+  '';
 
   nativeBuildInputs = [
     bison
