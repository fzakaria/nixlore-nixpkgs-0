From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] speech-tools: patch for removing register specifier
Date: Sun, 03 May 2026 18:43:30 +0000
Message-ID: <516188.patch.9122eb0ce1cd@nixpkgs.nixlore.dev>
In-Reply-To: <516188@nixpkgs.nixlore.dev>
References: <516188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516188/commits/9122eb0ce1cddcbfeca11cf1181dbb70e41c9e0c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speech-tools/package.nix      |  2 +
 .../remove-register-specifier.patch           | 56 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/sp/speech-tools/remove-register-specifier.patch

diff --git a/pkgs/by-name/sp/speech-tools/package.nix b/pkgs/by-name/sp/speech-tools/package.nix
index 7d55117771d7..c11751b7b5f2 100644
--- a/pkgs/by-name/sp/speech-tools/package.nix
+++ b/pkgs/by-name/sp/speech-tools/package.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-c23.patch
     # Fix "unbonded variable" error in some scripts
     ./fix-unbonded-variable.patch
+    # Fix "ISO C++17 does not allow 'register' storage class specifier
+    ./remove-register-specifier.patch
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/sp/speech-tools/remove-register-specifier.patch b/pkgs/by-name/sp/speech-tools/remove-register-specifier.patch
new file mode 100644
index 000000000000..d1ef449845be
--- /dev/null
+++ b/pkgs/by-name/sp/speech-tools/remove-register-specifier.patch
@@ -0,0 +1,56 @@
+diff --git a/base_class/string/EST_strcasecmp.c b/base_class/string/EST_strcasecmp.c
+index 72a9b7c..e196c3a 100755
+--- a/base_class/string/EST_strcasecmp.c
++++ b/base_class/string/EST_strcasecmp.c
+@@ -86,7 +86,7 @@ static const unsigned char def_charmap[] = {
+ int
+ EST_strcasecmp(const char *s1, const char *s2, const unsigned char *charmap)
+ {
+-	register const unsigned char *cm = charmap?charmap:def_charmap,
++	const unsigned char *cm = charmap?charmap:def_charmap,
+ 			*us1 = (const unsigned char *)s1,
+ 			*us2 = (const unsigned char *)s2;
+ 	int r;
+@@ -102,7 +102,7 @@ int
+ EST_strncasecmp(const char *s1, const char *s2, size_t n, const unsigned char *charmap)
+ {
+ 	if (n != 0) {
+-		register const unsigned char *cm = charmap?charmap:def_charmap,
++		const unsigned char *cm = charmap?charmap:def_charmap,
+ 				*us1 = (const unsigned char *)s1,
+ 				*us2 = (const unsigned char *)s2;
+ 
+diff --git a/base_class/string/regexp.cc b/base_class/string/regexp.cc
+index 8b8f15f..c6211fa 100644
+--- a/base_class/string/regexp.cc
++++ b/base_class/string/regexp.cc
+@@ -175,7 +175,7 @@ STATIC char *regbranch(int *flagp);
+ STATIC char *regpiece(int *flagp);
+ STATIC char *regatom(int *flagp);
+ STATIC char *regnode(char op);
+-STATIC char *regnext(register char *p);
++STATIC char *regnext(char *p);
+ STATIC void regc(char b);
+ STATIC void reginsert(char op, char *opnd);
+ STATIC void regtail(char *p, char *val);
+diff --git a/base_class/string/regsub.c b/base_class/string/regsub.c
+index 017cea2..ed7cc9b 100644
+--- a/base_class/string/regsub.c
++++ b/base_class/string/regsub.c
+@@ -38,11 +38,11 @@ const hs_regexp *prog;
+ const char *source;
+ char *dest;
+ {
+-	register char *src;
+-	register char *dst;
+-	register char c;
+-	register int no;
+-	register int len;
++	char *src;
++	char *dst;
++	char c;
++	int no;
++	int len;
+ 
+ 	if (prog == NULL || source == NULL || dest == NULL) {
+ 		hs_regerror("NULL parm to regsub");
