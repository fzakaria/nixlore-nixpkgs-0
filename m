From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: 0.738 -> 0.748
Date: Sat, 21 Nov 2026 10:35:38 +0000
Message-ID: <591236.patch.56c341624c5f@nixpkgs.nixlore.dev>
In-Reply-To: <591236@nixpkgs.nixlore.dev>
References: <591236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591236/commits/56c341624c5f2d882c900943f9ee3fab1172c124
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/luau-lang/luau/compare/0.738...0.748

Changelog: https://github.com/luau-lang/luau/releases/tag/0.748
---
 pkgs/by-name/lu/luau/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 585ecee8111f..c7495f40214b 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -3,22 +3,26 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  python3,
   llvmPackages,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
-  version = "0.738";
+  version = "0.748";
 
   src = fetchFromGitHub {
     owner = "luau-lang";
     repo = "luau";
     tag = finalAttrs.version;
-    hash = "sha256-l7Cy1xngaE4sYNty2de4a9dG4WHzORI/uwhLqUNCuI0=";
+    hash = "sha256-5pG5zyl42TJAW9+dyCb9h3VrOnDFQ114ZAUZ3wU+vdQ=";
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
 
   buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.libunwind ];
 
