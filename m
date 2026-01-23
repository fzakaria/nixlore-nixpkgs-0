From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bdf2ttf: apply `gcc-``5 build fix
Date: Fri, 23 Jan 2026 06:53:05 +0000
Message-ID: <482945.patch.f29b0fe7d14f@nixpkgs.nixlore.dev>
In-Reply-To: <482945@nixpkgs.nixlore.dev>
References: <482945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482945/commits/f29b0fe7d14fc8fca4fc6b0d85f89fae73b416b4
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the build fails as https://hydra.nixos.org/build/317973907
on `master as:

    gcc    -c -o src/bdf.o src/bdf.c
    src/bdf.c:131:1: error: conflicting types for 'glyph_open'; have 'bdf_glyph_t *(int,  int)' {aka 'struct _bdf_glyph_t *(int,  int)'}
      131 | glyph_open(int width, int height)
          | ^~~~~~~~~~
---
 pkgs/by-name/bd/bdf2ttf/gcc-15.patch | 38 ++++++++++++++++++++++++++++
 pkgs/by-name/bd/bdf2ttf/package.nix  |  5 ++++
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/bd/bdf2ttf/gcc-15.patch

diff --git a/pkgs/by-name/bd/bdf2ttf/gcc-15.patch b/pkgs/by-name/bd/bdf2ttf/gcc-15.patch
new file mode 100644
index 000000000000..92ffb22a9aad
--- /dev/null
+++ b/pkgs/by-name/bd/bdf2ttf/gcc-15.patch
@@ -0,0 +1,38 @@
+Fetched as:
+$ curl -L https://patch-diff.githubusercontent.com/raw/koron/bdf2ttf/pull/9.patch
+
+From 87d9f987517c78c444d1d425e33c9a5f06ced3ce Mon Sep 17 00:00:00 2001
+From: Sergei Trofimovich <slyich@gmail.com>
+Date: Thu, 22 Jan 2026 06:35:12 +0000
+Subject: [PATCH] bdf.c: fix the build against -std=c23
+
+`gcc-15` switched to `c23` by default and `bdf2tff`
+started to fail the build as:
+
+````
+src/bdf.c:131:1: error: conflicting types for 'glyph_open'; have 'bdf_glyph_t *(int,  int)' {aka 'struct _bdf_glyph_t *(int,  int)'}
+  131 | glyph_open(int width, int height)
+      | ^~~~~~~~~~
+src/bdf.c:60:25: note: previous declaration of 'glyph_open' with type 'bdf_glyph_t *(void)' {aka 'struct _bdf_glyph_t *(void)'}
+   60 | static bdf_glyph_t*     glyph_open();
+      |                         ^~~~~~~~~~
+````
+
+THe change fixed explicit prototype for a forward declaration.
+---
+ src/bdf.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/bdf.c b/src/bdf.c
+index 0832092..08272ed 100644
+--- a/src/bdf.c
++++ b/src/bdf.c
+@@ -57,7 +57,7 @@ static width_table_t cell_width_table[] = {
+ 
+ static int	bdf_load_fh(bdf_t* font, FILE* fp);
+ static void	count_validglyph(bdf_t* font);
+-static bdf_glyph_t*	glyph_open();
++static bdf_glyph_t*	glyph_open(int width, int height);
+ static void		glyph_close(bdf_glyph_t *glyph);
+ static char*	iscmd(char* target, char* keyword);
+ static int	atoi_next(char** str);
diff --git a/pkgs/by-name/bd/bdf2ttf/package.nix b/pkgs/by-name/bd/bdf2ttf/package.nix
index e34ec6856808..6e07635481dd 100644
--- a/pkgs/by-name/bd/bdf2ttf/package.nix
+++ b/pkgs/by-name/bd/bdf2ttf/package.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation {
     hash = "sha256-235BTcTaC/30yLlgo0OO2cp3YCHWa87GFJGBx5lmz6o=";
   };
 
+  patches = [
+    # gcc-15 build fix: https://github.com/koron/bdf2ttf/pull/9
+    ./gcc-15.patch
+  ];
+
   dontConfigure = true;
 
   makeFlags = [ "gcc" ];
