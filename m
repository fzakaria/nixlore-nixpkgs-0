From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flac: simplify BUILD_SHARED_LIBS
Date: Tue, 29 Sep 2026 03:14:19 +0000
Message-ID: <568096.patch.169ee8a0840a@nixpkgs.nixlore.dev>
In-Reply-To: <568096@nixpkgs.nixlore.dev>
References: <568096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568096/commits/169ee8a0840a5fc4e1a2f7b3a765b54cdd89f036
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bba442c438e51f96e2994347d7f3a3d7c1aa4d46)
---
 pkgs/by-name/fl/flac/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flac/package.nix b/pkgs/by-name/fl/flac/package.nix
index acf0d3fb8d6d..bfcf6ba53360 100644
--- a/pkgs/by-name/fl/flac/package.nix
+++ b/pkgs/by-name/fl/flac/package.nix
@@ -38,9 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_DOCS" enableDocs)
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isStatic) [
-    "-DBUILD_SHARED_LIBS=ON"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
   ];
 
   env = {
