From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] superlu: fix build with clang21
Date: Sat, 04 Oct 2025 01:27:00 +0000
Message-ID: <448396.patch.f90df7f3ceac@nixpkgs.nixlore.dev>
In-Reply-To: <448396@nixpkgs.nixlore.dev>
References: <448396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448396/commits/f90df7f3ceac962ec342b40ed0a8a6f2080e4cd9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/su/superlu/package.nix b/pkgs/by-name/su/superlu/package.nix
index 6b2455c92f37..13c8a51830ca 100644
--- a/pkgs/by-name/su/superlu/package.nix
+++ b/pkgs/by-name/su/superlu/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Prevent clang from crashing when compiling slatms.c from SuperLU’s matgen test code.
+  postPatch = lib.optionalString stdenv.cc.isClang ''
+    echo 'target_compile_options(matgen PRIVATE -fno-vectorize)' >> TESTING/MATGEN/CMakeLists.txt
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
