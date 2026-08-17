From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paml: 4.10.7 -> 4.10.10
Date: Mon, 17 Aug 2026 04:40:27 +0000
Message-ID: <553522.patch.9f711ab9c3a4@nixpkgs.nixlore.dev>
In-Reply-To: <553522@nixpkgs.nixlore.dev>
References: <553522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553522/commits/9f711ab9c3a4356848d18f53589234d21c634f33
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed patch as the fix has since been applied
---
 .../paml/fix-ProcessNodeAnnotation-declaration.patch  | 11 -----------
 pkgs/by-name/pa/paml/package.nix                      | 11 +++--------
 2 files changed, 3 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/by-name/pa/paml/fix-ProcessNodeAnnotation-declaration.patch

diff --git a/pkgs/by-name/pa/paml/fix-ProcessNodeAnnotation-declaration.patch b/pkgs/by-name/pa/paml/fix-ProcessNodeAnnotation-declaration.patch
deleted file mode 100644
index ffe065566ec0..000000000000
--- a/pkgs/by-name/pa/paml/fix-ProcessNodeAnnotation-declaration.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/mcmctree.c
-+++ b/src/mcmctree.c
-@@ -42,7 +42,7 @@ extern double PjumpOptimum;
-
- int GetOptions(char *ctlf);
- int ReadTreeSeqs(FILE*fout);
--int ProcessNodeAnnotation();
-+int ProcessNodeAnnotation(int* haslabel);
- int ReadBlengthGH(char infile[]);
- int GenerateBlengthGH(char infile[]);
- int GetMem(void);
diff --git a/pkgs/by-name/pa/paml/package.nix b/pkgs/by-name/pa/paml/package.nix
index 2910b1f3f966..435bcafbc18a 100644
--- a/pkgs/by-name/pa/paml/package.nix
+++ b/pkgs/by-name/pa/paml/package.nix
@@ -6,20 +6,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "paml";
-  version = "4.10.7";
+  version = "4.10.10";
 
   src = fetchFromGitHub {
     owner = "abacus-gene";
     repo = "paml";
-    tag = finalAttrs.version;
-    hash = "sha256-P/oHaLxoQzjFuvmHyRdShHv1ayruy6O/I9w8aTyya2s=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e93ldPcYpxtgei9+qPNxmhHkwwjpbywkQJklx+dsONM=";
   };
 
-  patches = [
-    # https://github.com/abacus-gene/paml/pull/78
-    ./fix-ProcessNodeAnnotation-declaration.patch
-  ];
-
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-D_POSIX_C_SOURCE";
 
   preBuild = ''
