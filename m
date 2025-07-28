From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorscan: don't build benchmarks
Date: Mon, 28 Jul 2025 10:19:30 +0000
Message-ID: <429051.patch.4ecb0ab07128@nixpkgs.nixlore.dev>
In-Reply-To: <429051@nixpkgs.nixlore.dev>
References: <429051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429051/commits/4ecb0ab071283ceb2f0be64b9b3a2df5429a8e49
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is change is a preparation for the vectorscan version bump.

Benchmarks are not build for linux anyway, because linux uses `FAT_RUNTIME`. [1]
On darwin vectorscan 5.4.12 does not build, because building the benchmarks fails.
See comments on https://github.com/NixOS/nixpkgs/pull/427488.

[1]: https://github.com/VectorCamp/vectorscan/blob/vectorscan/5.4.12/benchmarks/CMakeLists.txt#L4
---
 pkgs/by-name/ve/vectorscan/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vectorscan/package.nix b/pkgs/by-name/ve/vectorscan/package.nix
index 07fdb5ec0ee5..af4299788afe 100644
--- a/pkgs/by-name/ve/vectorscan/package.nix
+++ b/pkgs/by-name/ve/vectorscan/package.nix
@@ -58,6 +58,7 @@ stdenv.mkDerivation rec {
   # For generic builds (e.g. x86_64) this can mean using an implementation not optimized for the
   # potentially available more modern hardware extensions (e.g. x86_64 with AVX512).
   cmakeFlags = [
+    "-DBUILD_BENCHMARKS=OFF"
     (if enableShared then "-DBUILD_SHARED_LIBS=ON" else "BUILD_STATIC_LIBS=ON")
   ]
   ++ (
