From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rbdoom-3-bfg: Fix on Apple platforms
Date: Wed, 26 Nov 2025 00:53:41 +0000
Message-ID: <465115.patch.4e199bc1d3ba@nixpkgs.nixlore.dev>
In-Reply-To: <465115@nixpkgs.nixlore.dev>
References: <465115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465115/commits/4e199bc1d3baad9362f2e5367d876c8a7dc21ec4
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With version 1.6.0 the project started using ShaderMake. There was
already a patch in place to fix compiling on Apple platforms. It seems
that with 1.6.0, this patch needs to be modified to be applied to
ShaderMake.
---
 pkgs/by-name/rb/rbdoom-3-bfg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rb/rbdoom-3-bfg/package.nix b/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
index aebd1a7925ae..622e3af60b13 100644
--- a/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
+++ b/pkgs/by-name/rb/rbdoom-3-bfg/package.nix
@@ -27,8 +27,8 @@ stdenv.mkDerivation rec {
   };
 
   postPatch = ''
-    substituteInPlace neo/extern/nvrhi/tools/shaderCompiler/CMakeLists.txt \
-      --replace "AppleClang" "Clang"
+    substituteInPlace neo/extern/ShaderMake/CMakeLists.txt \
+      --replace-fail "AppleClang" "Clang"
   '';
 
   nativeBuildInputs = [
