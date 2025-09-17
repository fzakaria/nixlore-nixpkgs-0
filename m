From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] coordgenlibs: fix build with CMake 4
Date: Wed, 17 Sep 2025 20:06:44 +0000
Message-ID: <443853.patch.293b5d5ad6bf@nixpkgs.nixlore.dev>
In-Reply-To: <443853@nixpkgs.nixlore.dev>
References: <443853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443853/commits/293b5d5ad6bf78d55258aeb4086b90812f1f4ad5
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/co/coordgenlibs/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/coordgenlibs/package.nix b/pkgs/by-name/co/coordgenlibs/package.nix
index a02ce722480f..da3a3e554856 100644
--- a/pkgs/by-name/co/coordgenlibs/package.nix
+++ b/pkgs/by-name/co/coordgenlibs/package.nix
@@ -26,9 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
     maeparser
   ];
 
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-unused-but-set-variable";
-  };
+  # Fix the build with CMake 4.
+  #
+  # See: <https://github.com/schrodinger/coordgenlibs/pull/130>
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'cmake_minimum_required(VERSION 3.2)' \
+        'cmake_minimum_required(VERSION 3.5)'
+  '';
 
   doCheck = true;
 
