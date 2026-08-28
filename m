From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/82] trurl: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:03 +0000
Message-ID: <557451.patch.ac80cd0e9557@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/ac80cd0e95571b5427d70234a8e9ea4caa185498
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344213650
---
 ...build-constify-strchr-memchr-results.patch | 146 ++++++++++++++++++
 pkgs/by-name/tr/trurl/package.nix             |   9 +-
 2 files changed, 154 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch

diff --git a/pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch b/pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch
new file mode 100644
index 000000000000..eb43174b2f28
--- /dev/null
+++ b/pkgs/by-name/tr/trurl/0001-build-constify-strchr-memchr-results.patch
@@ -0,0 +1,146 @@
+From f081fc506e0e53f671f02ebac8b324f3fd421ee8 Mon Sep 17 00:00:00 2001
+From: Viktor Szakats <commit@vsz.me>
+Date: Sun, 1 Mar 2026 11:39:41 +0100
+Subject: [PATCH] build: constify `strchr()`/`memchr()` results
+
+To fix building with glibc-2.43.
+(also seen with gcc 16 on Fedora rawhide/f44)
+
+Also:
+- scope a variable while there.
+- fix altering the const format buffer on bad syntax.
+
+Reported-by: Gustavo Costa
+Fixes #430
+Reported-by: Michael Ablassmeier
+Fixes #431
+
+Closes #432
+---
+ trurl.c | 37 +++++++++++++++++++------------------
+ 1 file changed, 19 insertions(+), 18 deletions(-)
+
+diff --git a/trurl.c b/trurl.c
+index b5a716c..d150a93 100644
+--- a/trurl.c
++++ b/trurl.c
+@@ -483,7 +483,7 @@ static void pathadd(struct option *o, const char *path)
+ 
+ static char *encodeassign(const char *query)
+ {
+-  char *p = strchr(query, '=');
++  const char *p = strchr(query, '=');
+   char *urle;
+   if(p) {
+     /* URL encode the left and the right side of the '=' separately */
+@@ -600,7 +600,7 @@ static int getarg(struct option *o,
+     gap = false;
+   }
+   else if((flag[0] == '-') && (flag[1] == '-')) {
+-    char *equals = strchr(&flag[2], '=');
++    const char *equals = strchr(&flag[2], '=');
+     if(equals) {
+       arg = (char *)&equals[1];
+       gap = false;
+@@ -861,9 +861,10 @@ static void get(struct option *o, CURLU *uh)
+       else {
+         /* this is meant as a variable to output */
+         const char *start = ptr;
+-        char *end;
+-        char *cl;
++        const char *end;
++        const char *cl;
+         size_t vlen;
++        size_t badlen = 0;
+         bool isquery = false;
+         bool queryall = false;
+         bool strict = false; /* strict mode, fail on URL decode problems */
+@@ -923,7 +924,7 @@ static void get(struct option *o, CURLU *uh)
+             else {
+               /* syntax error */
+               vlen = 0;
+-              end[1] = '\0';
++              badlen = end - start + 1;
+             }
+             break;
+           }
+@@ -938,7 +939,7 @@ static void get(struct option *o, CURLU *uh)
+                    queryall);
+         }
+         else if(!vlen)
+-          errorf(o, ERROR_GET, "Bad --get syntax: %s", start);
++          errorf(o, ERROR_GET, "Bad --get syntax: %.*s", (int)badlen, start);
+         else if(!strncmp(ptr, "url", vlen))
+           showurl(stream, o, mods, uh);
+         else {
+@@ -1022,7 +1023,7 @@ static void get(struct option *o, CURLU *uh)
+ static const struct var *setone(CURLU *uh, const char *setline,
+                                 struct option *o)
+ {
+-  char *ptr = strchr(setline, '=');
++  const char *ptr = strchr(setline, '=');
+   const struct var *v = NULL;
+   if(ptr && (ptr > setline)) {
+     size_t vlen = ptr - setline;
+@@ -1269,9 +1270,9 @@ static bool trim(struct option *o)
+           inslen--;
+       }
+ 
+-      for(i = 0 ; i < nqpairs; i++) {
+-        char *q = qpairs[i].str;
+-        char *sep = strchr(q, '=');
++      for(i = 0; i < nqpairs; i++) {
++        const char *q = qpairs[i].str;
++        const char *sep = strchr(q, '=');
+         size_t qlen;
+         if(sep)
+           qlen = sep - q;
+@@ -1546,10 +1547,9 @@ static bool extractqpairs(CURLU *uh, struct option *o)
+   /* extract the query */
+   if(!curl_url_get(uh, CURLUPART_QUERY, &q, 0)) {
+     char *p = q;
+-    char *amp;
+     while(*p) {
+       size_t len;
+-      amp = strchr(p, o->qsep[0]);
++      char *amp = strchr(p, o->qsep[0]);
+       if(!amp)
+         len = strlen(p);
+       else
+@@ -1684,7 +1684,7 @@ static char *canonical_path(const char *path)
+ {
+   /* split the path per slash, URL decode + encode, then put together again */
+   size_t len = strlen(path);
+-  char *sl;
++  const char *sl;
+   char *dupe = NULL;
+ 
+   do {
+@@ -1810,7 +1810,8 @@ static void singleurl(struct option *o,
+       size_t plen;
+       const char *w;
+       size_t wlen;
+-      char *sep;
++      const char *sep;
++      char *sepw;
+       bool urlencode = true;
+       const struct var *v;
+ 
+@@ -1852,10 +1853,10 @@ static void singleurl(struct option *o,
+         w = iinfo->ptr;
+       }
+ 
+-      sep = strchr(w, ' ');
+-      if(sep) {
+-        wlen = sep - w;
+-        iinfo->ptr = sep + 1; /* next word is here */
++      sepw = strchr(w, ' ');
++      if(sepw) {
++        wlen = sepw - w;
++        iinfo->ptr = sepw + 1; /* next word is here */
+       }
+       else {
+         /* last word */
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/tr/trurl/package.nix b/pkgs/by-name/tr/trurl/package.nix
index 5cddcd00a35e..bd2e932fd697 100644
--- a/pkgs/by-name/tr/trurl/package.nix
+++ b/pkgs/by-name/tr/trurl/package.nix
@@ -6,7 +6,6 @@
   curl,
   python3,
   perl,
-  trurl,
   versionCheckHook,
 }:
 
@@ -22,6 +21,14 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
+    # fix build w/ glibc-2.44
+    # https://github.com/curl/trurl/commit/6e1479cc3bdece8d9a7602e6f8f799305d5a5b7d, but rebased
+    ./0001-build-constify-strchr-memchr-results.patch
+    (fetchpatch {
+      url = "https://github.com/curl/trurl/commit/b3c2faf7ee519e4686248957ee079a2452741d61.patch";
+      hash = "sha256-khA77XHPVF+2Vn492UuPrhVAEUijRBA2P8lvPlKYSQM=";
+    })
+
     (fetchpatch {
       url = "https://github.com/curl/trurl/commit/f22a2c45956f35702e437fb83ac05376f1956ec5.patch";
       hash = "sha256-7CkUs5tMk77WKc7SlgE2NslHtU5cViKSGhHj3IBlpWo=";
