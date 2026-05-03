From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] speech-tools: fix build with gcc15
Date: Sun, 03 May 2026 18:43:28 +0000
Message-ID: <516188.patch.c0bbffa07160@nixpkgs.nixlore.dev>
In-Reply-To: <516188@nixpkgs.nixlore.dev>
References: <516188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516188/commits/c0bbffa0716092fbc94abd8d8316225d66fbc3f6
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speech-tools/fix-c23.patch | 46 ++++++++++++++++++++++
 pkgs/by-name/sp/speech-tools/package.nix   |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sp/speech-tools/fix-c23.patch

diff --git a/pkgs/by-name/sp/speech-tools/fix-c23.patch b/pkgs/by-name/sp/speech-tools/fix-c23.patch
new file mode 100644
index 000000000000..c3cb82512c90
--- /dev/null
+++ b/pkgs/by-name/sp/speech-tools/fix-c23.patch
@@ -0,0 +1,46 @@
+diff --git a/siod/editline.c b/siod/editline.c
+index 6a1b847..964fe5e 100644
+--- a/siod/editline.c
++++ b/siod/editline.c
+@@ -176,7 +176,7 @@ STATIC STATUS h_next();
+ STATIC STATUS h_prev();
+ STATIC STATUS h_first();
+ STATIC STATUS h_last();
+-STATIC int substrcmp(char *text, char *pat, int len);
++STATIC int substrcmp(const char *text, const char *pat, size_t len);
+ STATIC ECHAR *search_hist(ECHAR *search, ECHAR *(*move)());
+ STATIC STATUS h_search();
+ STATIC STATUS fd_char();
+@@ -224,10 +224,10 @@ int		rl_meta_chars = 0;
+ */
+ STATIC ECHAR	*editinput();
+ #if	defined(USE_TERMCAP)
+-extern char	*getenv();
+-extern char	*tgetstr();
+-extern int	tgetent();
+-extern int	tgetnum();
++extern char	*getenv(const char *);
++extern char	*tgetstr(char *, char **);
++extern int	tgetent(char *, const char *);
++extern int	tgetnum(char *);
+ #endif	/* defined(USE_TERMCAP) */
+
+ /*
+@@ -806,7 +806,7 @@ STATIC STATUS h_last()
+ /*
+ **  Return zero if pat appears as a substring in text.
+ */
+-STATIC int substrcmp(char *text, char *pat, int len)
++STATIC int substrcmp(const char *text, const char *pat, size_t len)
+ {
+     ECHAR	c;
+
+@@ -823,7 +823,7 @@ STATIC ECHAR *search_hist(ECHAR *search, ECHAR *(*move)())
+     static ECHAR	*old_search;
+     int		len;
+     int		pos;
+-    int		(*match)();
++    int		(*match)(const char *, const char *, size_t);
+     char	*pat;
+
+     /* Save or get remembered search pattern. */
\ No newline at end of file
diff --git a/pkgs/by-name/sp/speech-tools/package.nix b/pkgs/by-name/sp/speech-tools/package.nix
index 0ca6112566f7..44cad0adedae 100644
--- a/pkgs/by-name/sp/speech-tools/package.nix
+++ b/pkgs/by-name/sp/speech-tools/package.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/festvox/speech_tools/commit/06141f69d21bf507a9becb5405265dc362edb0df.patch";
       hash = "sha256-tRestCBuRhak+2ccsB6mvDxGm/TIYX4eZ3oppCOEP9s=";
     })
+    # Fix C23 compatibility: https://github.com/festvox/speech_tools/pull/58
+    ./fix-c23.patch
   ];
 
   buildInputs = [
