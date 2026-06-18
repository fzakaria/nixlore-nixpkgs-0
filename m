From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pfixtools: pcre -> pcre2
Date: Thu, 18 Jun 2026 00:16:25 +0000
Message-ID: <532824.patch.3710ad594c86@nixpkgs.nixlore.dev>
In-Reply-To: <532824@nixpkgs.nixlore.dev>
References: <532824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532824/commits/3710ad594c8668227adf77230c6fdb8cd859f74e
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these patches were constructed by Claude from the following prompts:

> Can you scope out what would be involved in migrating
  https://github.com/Fruneau/pfixtools and
  https://github.com/Fruneau/libcommon to use pcre2?

> tell me more about the code unit width definition.

> okay, that makes sense.  please prepare a patch against libcommon
  that carries out this migration.

> please prepare a patch for the pfixtools repo as well.

the key bit of explanation from the 2nd prompt was:

> For this codebase, 8 is the only sensible choice. The strings being
  matched are email addresses and SMTP protocol data — plain
  ASCII/UTF-8 byte strings, exactly what PCRE1 was already treating
  them as.

the changes look plausible to me, but I have not done any real C
programming since college 25+ years ago.  link to full chat session:
https://claude.ai/share/9ec35d1c-e9fe-442a-ab33-3ecf4468c015

no attempt is being made to upstream these changes, as neither repo
has seen any activity in 10 years.

Assisted-by: Claude:claude-4.6-sonnet
---
 .../pf/pfixtools/0002-libcommon-pcre2.patch   | 82 +++++++++++++++++++
 .../pf/pfixtools/0003-pfixtools-pcre2.patch   | 26 ++++++
 pkgs/by-name/pf/pfixtools/package.nix         | 10 ++-
 3 files changed, 115 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/pf/pfixtools/0002-libcommon-pcre2.patch
 create mode 100644 pkgs/by-name/pf/pfixtools/0003-pfixtools-pcre2.patch

diff --git a/pkgs/by-name/pf/pfixtools/0002-libcommon-pcre2.patch b/pkgs/by-name/pf/pfixtools/0002-libcommon-pcre2.patch
new file mode 100644
index 000000000000..b2761127956c
--- /dev/null
+++ b/pkgs/by-name/pf/pfixtools/0002-libcommon-pcre2.patch
@@ -0,0 +1,82 @@
+diff --git a/regexp.c b/regexp.c
+index f9b4e55..cbe17d5 100644
+--- a/common/regexp.c
++++ b/common/regexp.c
+@@ -42,8 +42,8 @@ regexp_t *regexp_new(void)
+ 
+ void regexp_wipe(regexp_t *re)
+ {
+-    pcre_free(re->re);
+-    pcre_free(re->extra);
++    pcre2_code_free(re->re);
++    re->re = NULL;
+ }
+ 
+ void regexp_delete(regexp_t **re)
+@@ -56,21 +56,20 @@ void regexp_delete(regexp_t **re)
+ 
+ bool regexp_compile(regexp_t *re, const char *str, bool cs)
+ {
+-    const char *error = NULL;
+-    int erroffset = 0;
++    int errcode = 0;
++    PCRE2_SIZE erroffset = 0;
++    PCRE2_UCHAR errbuf[256];
+ 
+-    int flags = (cs ? 0 : PCRE_CASELESS);
++    uint32_t flags = (cs ? 0 : PCRE2_CASELESS);
+ 
+     debug("compiling regexp: %s", str);
+-    re->re = pcre_compile(str, flags, &error, &erroffset, NULL);
++    re->re = pcre2_compile((PCRE2_SPTR)str, PCRE2_ZERO_TERMINATED,
++                           flags, &errcode, &erroffset, NULL);
+     if (re->re == NULL) {
+-        err("cannot compile regexp: %s (at %d)", error, erroffset);
++        pcre2_get_error_message(errcode, errbuf, sizeof(errbuf));
++        err("cannot compile regexp: %s (at %zu)", errbuf, erroffset);
+         return false;
+     }
+-    re->extra = pcre_study(re->re, 0, &error);
+-    if (re->extra == NULL && error != NULL) {
+-        warn("regexp inspection failed: %s", error);
+-    }
+     return true;
+ }
+ 
+@@ -89,8 +88,12 @@ bool regexp_compile_str(regexp_t *re, const clstr_t *str, bool cs)
+ 
+ bool regexp_match_str(const regexp_t *re, const clstr_t *str)
+ {
+-    return 0 == pcre_exec(re->re, re->extra, str->str, str->len,
+-                          0, 0, NULL, 0);
++    pcre2_match_data *md =
++        pcre2_match_data_create_from_pattern(re->re, NULL);
++    int rc = pcre2_match(re->re, (PCRE2_SPTR)str->str, str->len,
++                         0, 0, md, NULL);
++    pcre2_match_data_free(md);
++    return rc >= 0;
+ }
+ 
+ bool regexp_match(const regexp_t *re, const char *str)
+diff --git a/regexp.h b/regexp.h
+index 488f38b..2f49ab5 100644
+--- a/common/regexp.h
++++ b/common/regexp.h
+@@ -36,14 +36,14 @@
+ #ifndef PFIXTOOLS_REGEXP_H
+ #define PFIXTOOLS_REGEXP_H
+ 
+-#include <pcre.h>
++#define PCRE2_CODE_UNIT_WIDTH 8
++#include <pcre2.h>
+ #include "str.h"
+ #include "array.h"
+ #include "buffer.h"
+ 
+ struct regexp_t {
+-    pcre *re;
+-    pcre_extra *extra;
++    pcre2_code *re;
+ };
+ 
+ typedef struct regexp_t regexp_t;
diff --git a/pkgs/by-name/pf/pfixtools/0003-pfixtools-pcre2.patch b/pkgs/by-name/pf/pfixtools/0003-pfixtools-pcre2.patch
new file mode 100644
index 000000000000..6a0868c8bc7c
--- /dev/null
+++ b/pkgs/by-name/pf/pfixtools/0003-pfixtools-pcre2.patch
@@ -0,0 +1,26 @@
+diff --git a/postlicyd/Makefile b/postlicyd/Makefile
+index 4f9f87e..5843bac 100644
+--- a/postlicyd/Makefile
++++ b/postlicyd/Makefile
+@@ -55,7 +55,7 @@ libpostlicyd_SOURCES = filter.c config.c query.c resources.c db.c dns.c \
+ 					   spf-proto.c $(FILTERS) $(GENERATED)
+ 
+ postlicyd_SOURCES = main-postlicyd.c libpostlicyd.a ../common/lib.a
+-postlicyd_LIBADD  = $(TC_LIBS) -lev -lpcre -lunbound -lsrs2
++postlicyd_LIBADD  = $(TC_LIBS) -lev -lpcre2-8 -lunbound -lsrs2
+ 
+ all:
+ 
+diff --git a/tests/Makefile b/tests/Makefile
+index ba734fb..12e9d93 100644
+--- a/tests/Makefile
++++ b/tests/Makefile
+@@ -36,7 +36,7 @@
+ include ../common/mk/tc.mk
+ 
+ TESTS = trie regexp spf rbl filters greylist qf
+-TESTLIBS=$(TC_LIBS) -lunbound -lev -lpcre -lsrs2
++TESTLIBS=$(TC_LIBS) -lunbound -lev -lpcre2-8 -lsrs2
+ 
+ all:
+ 
diff --git a/pkgs/by-name/pf/pfixtools/package.nix b/pkgs/by-name/pf/pfixtools/package.nix
index d443ec850bcb..4967a674ca5f 100644
--- a/pkgs/by-name/pf/pfixtools/package.nix
+++ b/pkgs/by-name/pf/pfixtools/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   git,
   gperf,
-  pcre,
+  pcre2,
   unbound,
   libev,
   tokyocabinet,
@@ -40,13 +40,17 @@ stdenv.mkDerivation {
 
   src = pfixtoolsSrc;
 
-  patches = [ ./0001-Fix-build-with-unbound-1.6.1.patch ];
+  patches = [
+    ./0001-Fix-build-with-unbound-1.6.1.patch
+    ./0002-libcommon-pcre2.patch
+    ./0003-pfixtools-pcre2.patch
+  ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     git
     gperf
-    pcre
+    pcre2
     unbound
     libev
     tokyocabinet
