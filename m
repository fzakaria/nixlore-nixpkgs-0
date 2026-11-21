From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib-ng: run tests, clean up cmake
Date: Sat, 21 Nov 2026 21:56:40 +0000
Message-ID: <591492.patch.0e73d8763021@nixpkgs.nixlore.dev>
In-Reply-To: <591492@nixpkgs.nixlore.dev>
References: <591492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591492/commits/0e73d87630214c7fe6c9886a5eca5773f1dd3f65
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's simply no good reason not to be running tests. also, use the
cmake flag string helpers to pass flags nicely, as well as drop the
flags for freebsd as we're on llvm 21 by default now, which is >libcxx
20.
---
 pkgs/by-name/zl/zlib-ng/package.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
index 5bf6295a3e2c..0a82d3058dbe 100644
--- a/pkgs/by-name/zl/zlib-ng/package.nix
+++ b/pkgs/by-name/zl/zlib-ng/package.nix
@@ -31,20 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
-    # This can be removed when we switch to libcxx from llvm 20
-    # https://github.com/llvm/llvm-project/pull/122361
-    NIX_CFLAGS_COMPILE = "-D_XOPEN_SOURCE=700";
-  };
-
-  buildInputs = [ gtest ];
-
   cmakeFlags = [
-    "-DCMAKE_INSTALL_PREFIX=/"
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DINSTALL_UTILS=OFF"
-  ]
-  ++ lib.optionals withZlibCompat [ "-DZLIB_COMPAT=ON" ];
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "INSTALL_UTILS" false)
+    (lib.cmakeBool "ZLIB_COMPAT" withZlibCompat)
+    (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "/")
+  ];
+
+  doCheck = true;
+  checkInputs = [ gtest ];
 
   __structuredAttrs = true;
 
