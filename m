From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] treewide: drop use of zlib.static
Date: Fri, 04 Dec 2026 17:51:29 +0000
Message-ID: <597588.patch.0ae88275e55e@nixpkgs.nixlore.dev>
In-Reply-To: <597588@nixpkgs.nixlore.dev>
References: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588/commits/0ae88275e55ef688939d75ef9f12c6f566f113a7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hap-py/package.nix                              | 2 +-
 pkgs/by-name/un/undmg/package.nix                               | 2 +-
 .../compilers/graalvm/community-edition/buildGraalvm.nix        | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hap-py/package.nix b/pkgs/by-name/ha/hap-py/package.nix
index 01bbb72a7572..fa90b1a5abb6 100644
--- a/pkgs/by-name/ha/hap-py/package.nix
+++ b/pkgs/by-name/ha/hap-py/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     # For illumina script
     BOOST_ROOT = "${boost.out}";
-    ZLIBSTATIC = "${zlib.static}";
+    ZLIBSTATIC = zlib.override { shared = false; };
 
     # For cmake : boost lib and includedir are in different location
     BOOST_LIBRARYDIR = "${boost.out}/lib";
diff --git a/pkgs/by-name/un/undmg/package.nix b/pkgs/by-name/un/undmg/package.nix
index 4dfea9d61253..5c53f652dac2 100644
--- a/pkgs/by-name/un/undmg/package.nix
+++ b/pkgs/by-name/un/undmg/package.nix
@@ -10,7 +10,7 @@
 }:
 
 let
-  zlib' = zlib.override { splitStaticOutput = false; };
+  zlib' = zlib.override { shared = false; };
 in
 stdenv.mkDerivation {
   pname = "undmg";
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index ce43b3d1170f..499f4b6937e6 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -62,7 +62,7 @@ let
   cLibs = lib.optionals stdenv.hostPlatform.isLinux (
     [
       glibc
-      zlib.static
+      (zlib.override { shared = false; })
     ]
     ++ lib.optionals (!useMusl) [ glibc.static ]
     ++ lib.optionals useMusl [ musl ]
