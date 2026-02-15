From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvmPackages.graalvm-ce: use pkgsStatic.zlib
Date: Sun, 15 Feb 2026 11:13:51 +0000
Message-ID: <490632.patch.59af7d9f0cec@nixpkgs.nixlore.dev>
In-Reply-To: <490632@nixpkgs.nixlore.dev>
References: <490632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490632/commits/59af7d9f0cec20c0e168c198a5251620ef081e42
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Help prepare to remove `zlib`'s `"static"` output, see related issues:

- https://github.com/NixOS/nixpkgs/pull/490608
- https://github.com/NixOS/nixpkgs/issues/66461
- https://github.com/NixOS/nixpkgs/pull/476830
---
 .../compilers/graalvm/community-edition/buildGraalvm.nix  | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index d65b4775fae4..e151afd06960 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -19,7 +19,7 @@
   libxi,
   libxext,
   libx11,
-  zlib,
+  pkgsStatic,
   # extra params
   extraCLibs ? [ ],
   gtkSupport ? stdenv.hostPlatform.isLinux,
@@ -51,7 +51,7 @@ let
     "libxi"
     "libxext"
     "libx11"
-    "zlib"
+    "pkgsStatic"
     "extraCLibs"
     "gtkSupport"
     "useMusl"
@@ -62,7 +62,7 @@ let
   cLibs = lib.optionals stdenv.hostPlatform.isLinux (
     [
       glibc
-      zlib.static
+      pkgsStatic.zlib
     ]
     ++ lib.optionals (!useMusl) [ glibc.static ]
     ++ lib.optionals useMusl [ musl ]
@@ -129,7 +129,7 @@ let
 
       propagatedBuildInputs = [
         setJavaClassPath
-        zlib
+        pkgsStatic.zlib
       ];
 
       buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
