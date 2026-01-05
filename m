From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnijfilter2: 6.40 -> 6.90
Date: Mon, 05 Jan 2026 07:39:01 +0000
Message-ID: <477061.patch.2ab02844b9e2@nixpkgs.nixlore.dev>
In-Reply-To: <477061@nixpkgs.nixlore.dev>
References: <477061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477061/commits/2ab02844b9e2182f1daa9bed977293b4ee373f18
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cnijfilter2/package.nix           |  5 +++--
 .../cn/cnijfilter2/patches/gcc15-fix.patch        | 15 +++++++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/cn/cnijfilter2/patches/gcc15-fix.patch

diff --git a/pkgs/by-name/cn/cnijfilter2/package.nix b/pkgs/by-name/cn/cnijfilter2/package.nix
index aca035cd916f..91dc97bb7e7d 100644
--- a/pkgs/by-name/cn/cnijfilter2/package.nix
+++ b/pkgs/by-name/cn/cnijfilter2/package.nix
@@ -15,10 +15,10 @@
 stdenv.mkDerivation {
   pname = "cnijfilter2";
 
-  version = "6.40";
+  version = "6.90";
 
   src = fetchzip {
-    url = "https://gdlp01.c-wss.com/gds/1/0100011381/01/cnijfilter2-source-6.40-1.tar.gz";
+    url = "https://gdlp01.c-wss.com/gds/1/0100011381/01/cnijfilter2-source-6.90-1.tar.gz";
     sha256 = "3RoG83jLOsdTEmvUkkxb7wa8oBrJA4v1mGtxTGwSowU=";
   };
 
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
   patches = [
     ./patches/get_protocol.patch
     ./patches/add_missing_import.patch
+    ./patches/gcc15-fix.patch
   ];
 
   # lgmon3's --enable-libdir flag is used solely for specifying in which
diff --git a/pkgs/by-name/cn/cnijfilter2/patches/gcc15-fix.patch b/pkgs/by-name/cn/cnijfilter2/patches/gcc15-fix.patch
new file mode 100644
index 000000000000..18203151e5de
--- /dev/null
+++ b/pkgs/by-name/cn/cnijfilter2/patches/gcc15-fix.patch
@@ -0,0 +1,15 @@
+--- cnijfilter2-source-6.90-1/lgmon3/src/common/libcnnet2_type.h	2025-06-30 16:56:58.000000000 +1200
++++ cnijfilter2-source-6.90-1.new/lgmon3/src/common/libcnnet2_type.h	2025-11-02 01:38:14.944227622 +1300
+@@ -47,8 +47,10 @@
+   CNNET2_SETTING_FLAG_DISCOVER_PACKET_WAIT_MILLIS,         /*æ¤œç´¢ãƒ‘ã‚±ãƒƒãƒˆè¤‡æ•°é€ä¿¡æ™‚ã®å¾…ã¡æ™‚é–“*/
+ } CNNET2_SETTING_FLAGS;
+ 
+-#ifndef __cplusplus
+-typedef char bool;
++#if defined(__GNUC__) && __GNUC__ < 15
++  #ifndef __cplusplus
++  typedef char bool;
++  #endif
+ #endif
+ 
+ typedef struct {
