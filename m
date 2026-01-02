From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib-ng: fix cygwin build
Date: Fri, 02 Jan 2026 16:49:39 +0000
Message-ID: <476286.patch.0266fe894834@nixpkgs.nixlore.dev>
In-Reply-To: <476286@nixpkgs.nixlore.dev>
References: <476286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476286/commits/0266fe89483498c03e433e4bf59e54eeb5a4dcc7
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlib-ng/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
index 154bc13acbfb..479c6cad4b98 100644
--- a/pkgs/by-name/zl/zlib-ng/package.nix
+++ b/pkgs/by-name/zl/zlib-ng/package.nix
@@ -45,7 +45,10 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=ON"
     "-DINSTALL_UTILS=ON"
   ]
-  ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ];
+  ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ]
+  ++ lib.optional (
+    stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin
+  ) "-DCMAKE_RC_COMPILER=${stdenv.cc.targetPrefix}windres";
 
   meta = {
     description = "Zlib data compression library for the next generation systems";
