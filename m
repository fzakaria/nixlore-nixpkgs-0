From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "zlib-ng: fix cygwin build"
Date: Wed, 21 Jan 2026 19:13:45 +0000
Message-ID: <482391.patch.8114eaf659f9@nixpkgs.nixlore.dev>
In-Reply-To: <482391@nixpkgs.nixlore.dev>
References: <482391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482391/commits/8114eaf659f964d5278be321ccd9ba025ba9884b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the previous commit, bintool-wrapper's setup hook will define
the `RC` environment variable, and then CMake will pick up that,
avoiding the need for this sort of work-around in this package (and any
other package).

This reverts commit 0266fe89483498c03e433e4bf59e54eeb5a4dcc7.
---
 pkgs/by-name/zl/zlib-ng/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
index 479c6cad4b98..154bc13acbfb 100644
--- a/pkgs/by-name/zl/zlib-ng/package.nix
+++ b/pkgs/by-name/zl/zlib-ng/package.nix
@@ -45,10 +45,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=ON"
     "-DINSTALL_UTILS=ON"
   ]
-  ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ]
-  ++ lib.optional (
-    stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin
-  ) "-DCMAKE_RC_COMPILER=${stdenv.cc.targetPrefix}windres";
+  ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ];
 
   meta = {
     description = "Zlib data compression library for the next generation systems";
