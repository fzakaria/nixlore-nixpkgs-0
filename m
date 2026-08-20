From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakeroot: pin src commit to fix hash mismatch
Date: Thu, 20 Aug 2026 07:57:52 +0000
Message-ID: <554626.patch.8f8bfb7b8665@nixpkgs.nixlore.dev>
In-Reply-To: <554626@nixpkgs.nixlore.dev>
References: <554626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554626/commits/8f8bfb7b8665837f43b19d5e875190c700e79342
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream/1.38.1 tag on salsa.debian.org was rewritten again on
2026-07-03 (gbp re-import ahead of the 2.x releases). The rewrite
restored the wrapawk file that a previous rewrite had dropped, so the
tag now serves the tree recorded before #531118 and fetching with the
current hash fails:

  specified: sha256-sAzXeONjDT753lbu7amQY6yXpaTNCa4wFOzB01SRbCs=
  got:       sha256-1Xmb8OPZSVP4xtSBGuwwKwdVQXixEugMgQfvAJueJAg=

Hydra does not notice because the old fetch is already cached.

Pin the commit the tag points to instead of the tag itself, so the next
rewrite cannot break the fetch again.
---
 .../fa/fakeroot/add-missing-wrapawk.patch     | 98 -------------------
 pkgs/by-name/fa/fakeroot/package.nix          | 11 +--
 2 files changed, 5 insertions(+), 104 deletions(-)
 delete mode 100644 pkgs/by-name/fa/fakeroot/add-missing-wrapawk.patch

diff --git a/pkgs/by-name/fa/fakeroot/add-missing-wrapawk.patch b/pkgs/by-name/fa/fakeroot/add-missing-wrapawk.patch
deleted file mode 100644
index ec1e7bef28ae..000000000000
--- a/pkgs/by-name/fa/fakeroot/add-missing-wrapawk.patch
+++ /dev/null
@@ -1,98 +0,0 @@
---- /dev/null	2026-06-10 18:10:25.546025717 +0200
-+++ b/wrapawk	1970-01-01 01:00:01.000000000 +0100
-@@ -0,0 +1,95 @@
-+#Saluton Emacson! Bonvolu elekti -*- mode: awk; -*-. Dankon.
-+
-+BEGIN{
-+  headerfile="wrapped.h";
-+  deffile="wrapdef.h";
-+  structfile="wrapstruct.h";
-+  tmpffile="wraptmpf.h";
-+  FS=";";
-+  WARNING="/* Automatically generated file. Do not edit. Edit wrapawk/wrapfunc.inp. */";
-+  print WARNING > headerfile;
-+  print "#ifndef WRAPPED_H" > headerfile;
-+  print "#define WRAPPED_H" > headerfile;
-+  print WARNING > deffile;
-+  print "#ifndef WRAPDEF_H" > deffile;
-+  print "#define WRAPDEF_H" > deffile;
-+  print WARNING > tmpffile;
-+  print "#ifndef WRAPTMPF_H" > tmpffile;
-+  print "#define WRAPTMPF_H" > tmpffile;
-+  print WARNING > structfile;
-+  print "#ifndef WRAPSTRUCT_H" > structfile;
-+  print "#define WRAPSTRUCT_H" > structfile;
-+  print "struct next_wrap_st next_wrap[]= {" > structfile;
-+}
-+
-+/\/\*/{
-+}
-+/^(\#)/{
-+  print $0 > structfile;
-+  print $0 > tmpffile;
-+  print $0 > deffile;
-+  print $0 > headerfile;
-+
-+}
-+/^[^\/].*;.*;.*;/{
-+  name=$1;
-+  ret=$2;
-+  argtype=$3;
-+  argname=$4;
-+  MACRO=$5;
-+  openat_extra=$6;
-+  if(openat_extra){
-+    print "  {(void(*))&next_" name ", \"" name "\"},"  > structfile;
-+    print "extern " ret " (*next_" name ")" openat_extra ";" > headerfile;
-+    print ret " (*next_" name ")" openat_extra "=tmp_" name ";"> deffile;
-+
-+    print ret " tmp_" name,  openat_extra "{"           > tmpffile;
-+    print "  mode_t mode = 0;"                          > tmpffile;
-+    print "  if (flags & O_CREAT) {"                    > tmpffile;
-+    print "    va_list args;"                           > tmpffile;
-+    print "    va_start(args, flags);"                  > tmpffile;
-+    print "    mode = va_arg(args, int);"               > tmpffile;
-+    print "    va_end(args);"                           > tmpffile;
-+    print "  }"                                         > tmpffile;
-+    print "  load_library_symbols();"                   > tmpffile;
-+    print "  return  next_" name,  argname ";"          > tmpffile;
-+    print "}"                                           > tmpffile;
-+    print ""                                            > tmpffile;
-+  } else if(MACRO){
-+    print "  {(void(*))&NEXT_" MACRO "_NOARG, " name "_QUOTE},"  > structfile;
-+    print "extern " ret " (*NEXT_" MACRO "_NOARG)" argtype ";" > headerfile;
-+    print ret " (*NEXT_" MACRO "_NOARG)" argtype "=TMP_" MACRO ";"> deffile;
-+    
-+    print ret " TMP_" MACRO,  argtype "{"                 > tmpffile;
-+    print "  load_library_symbols();"                   > tmpffile;
-+    print "  return  NEXT_" MACRO "_NOARG "  argname ";"           > tmpffile;
-+    print "}"                                           > tmpffile;
-+    print ""                                            > tmpffile;
-+  } else {
-+    print "  {(void(*))&next_" name ", \"" name "\"},"  > structfile;
-+    print "extern " ret " (*next_" name ")" argtype ";" > headerfile;
-+    print ret " (*next_" name ")" argtype "=tmp_" name ";"> deffile;
-+    
-+    print ret " tmp_" name,  argtype "{"                 > tmpffile;
-+    print "  load_library_symbols();"                   > tmpffile;
-+    print "  return  next_" name,  argname ";"           > tmpffile;
-+    print "}"                                           > tmpffile;
-+    print ""                                            > tmpffile;
-+  }
-+}
-+
-+/^ *$/{
-+  print > structfile;
-+  print > headerfile;
-+  print > deffile;  
-+  print > tmpffile;
-+}
-+
-+END{
-+  print "  {NULL, NULL}," > structfile;
-+  print "};"              > structfile;
-+  print "#endif"          > structfile;
-+  print "#endif"          > tmpffile;
-+  print "#endif"          > deffile;
-+  print "#endif"          > headerfile;
-+}
diff --git a/pkgs/by-name/fa/fakeroot/package.nix b/pkgs/by-name/fa/fakeroot/package.nix
index 8ff043709eb9..5886c86f8ef7 100644
--- a/pkgs/by-name/fa/fakeroot/package.nix
+++ b/pkgs/by-name/fa/fakeroot/package.nix
@@ -23,14 +23,13 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "salsa.debian.org";
     owner = "clint";
     repo = "fakeroot";
-    tag = "upstream/${finalAttrs.version}";
-    hash = "sha256-sAzXeONjDT753lbu7amQY6yXpaTNCa4wFOzB01SRbCs=";
+    # The upstream/1.38.1 tag has been rewritten twice (gbp re-imports),
+    # so pin the commit it currently points to instead of the tag.
+    rev = "225d248bdacff1240e27a4473a736326aac940f5"; # upstream/1.38.1
+    hash = "sha256-1Xmb8OPZSVP4xtSBGuwwKwdVQXixEugMgQfvAJueJAg=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isLinux [
-    ./add-missing-wrapawk.patch
-    ./einval.patch
-  ];
+  patches = lib.optionals stdenv.hostPlatform.isLinux [ ./einval.patch ];
 
   nativeBuildInputs = [
     autoreconfHook
