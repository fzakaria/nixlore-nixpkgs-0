From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroc-ice: 3.7.10 -> 3.7.11
Date: Wed, 07 Oct 2026 19:51:34 +0000
Message-ID: <571474.patch.1c5ac4dbb28f@nixpkgs.nixlore.dev>
In-Reply-To: <571474@nixpkgs.nixlore.dev>
References: <571474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571474/commits/1c5ac4dbb28fbbce4ab5185d097186ac39ef2845
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 28e44e6d8ede99be01345744bd1739d91d524678)
---
 pkgs/by-name/ze/zeroc-ice/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ze/zeroc-ice/package.nix b/pkgs/by-name/ze/zeroc-ice/package.nix
index 3f0711551b2b..fcaf52732851 100644
--- a/pkgs/by-name/ze/zeroc-ice/package.nix
+++ b/pkgs/by-name/ze/zeroc-ice/package.nix
@@ -33,13 +33,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "zeroc-ice";
-  version = "3.7.10";
+  version = "3.7.11";
 
   src = fetchFromGitHub {
     owner = "zeroc-ice";
     repo = "ice";
     rev = "v${version}";
-    hash = "sha256-l3cKsR8HSdtFGw1S12xueQOu/U9ABlOxQQtbHBj2izs=";
+    hash = "sha256-mpPmrmzCNHccBcPCZtrYYURTIBLC9ppGp4pMc1RFrWo=";
   };
 
   buildInputs = [
@@ -60,9 +60,14 @@ stdenv.mkDerivation rec {
       "LANGUAGES=cpp"
       "CONFIGS=${if cpp11 then "cpp11-shared" else "shared"}"
       "SKIP=slice2py" # provided by a separate package
+      # Ice links the Slice compilers fully statically by default. This requires static glibc; link them dynamically like every other binary.
+      "fully_static_ldflags="
     )
   '';
 
+  # Ice 3.7 predates C++20. GCC 16 defaults to -std=gnu++20
+  env.NIX_CFLAGS_COMPILE = "-std=gnu++17";
+
   enableParallelBuilding = true;
 
   outputs = [
