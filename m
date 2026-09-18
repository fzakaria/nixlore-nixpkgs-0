From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: make java optional
Date: Fri, 18 Sep 2026 10:35:36 +0000
Message-ID: <564544.patch.2c64a5ac03b2@nixpkgs.nixlore.dev>
In-Reply-To: <564544@nixpkgs.nixlore.dev>
References: <564544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564544/commits/2c64a5ac03b2becb12325861181d4393a047788b
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/r/R/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index bf4ae229af48..7310f114d555 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -35,6 +35,7 @@
   withRecommendedPackages ? false,
   enableStrictBarrier ? false,
   enableMemoryProfiling ? false,
+  enableJava ? true,
   # R as of writing does not support outputting both .so and .a files; it outputs:
   #     --enable-R-static-lib conflicts with --enable-R-shlib and will be ignored
   static ? false,
@@ -105,8 +106,8 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     tcl
     tk
-    jdk
-  ];
+  ]
+  ++ lib.lists.optional enableJava jdk;
   strictDeps = true;
 
   patches = [
@@ -149,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       CC=$(type -p cc)
       CXX=$(type -p c++)
       FC="${gfortran}/bin/gfortran" F77="${gfortran}/bin/gfortran"
-      JAVA_HOME="${jdk}"
+      ${if enableJava then "JAVA_HOME='${jdk}'" else "--disable-java"}
       RANLIB=$(type -p ranlib)
       CURL_CONFIG="${lib.getExe' (lib.getDev curl) "curl-config"}"
       r_cv_have_curl728=yes
