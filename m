From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hspell: split out lib and dict outputs, find dictionary via XDG data dirs
Date: Tue, 08 Dec 2026 22:14:34 +0000
Message-ID: <599594.patch.ea16dabd7c4d@nixpkgs.nixlore.dev>
In-Reply-To: <599594@nixpkgs.nixlore.dev>
References: <599594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599594/commits/ea16dabd7c4d2d75c7611cdd7e963eddb1c58878
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 doc/release-notes/rl-2705.section.md          |   4 +
 .../find-dictionary-in-xdg-data-dirs.patch    | 108 ++++++++++++++++++
 pkgs/by-name/hs/hspell/package.nix            |  44 ++++++-
 .../hs/hspell/test-dictionary-lookup.nix      |  40 +++++++
 4 files changed, 195 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/hs/hspell/find-dictionary-in-xdg-data-dirs.patch
 create mode 100644 pkgs/by-name/hs/hspell/test-dictionary-lookup.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 858e31b45923..fbd336dd57b0 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -14,6 +14,10 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `hspell` now has separate `lib`, `dev` and `dict` outputs, and libhspell looks for the Hebrew dictionary (`hspell/hebrew.wgz`) in `$XDG_DATA_HOME` and `$XDG_DATA_DIRS` instead of a path built into the library.
+  As a result, `enchant` no longer offers Hebrew unconditionally, and no longer pulls the dictionary into its closure.
+  To spell-check Hebrew through enchant, for example in GTK applications, install `hspell`, which includes the dictionary, or only `hspell.dict`.
+
 - `nvtopPackages` has been replaced by a single `nvtop` package that supports all GPU families.
   `nvtopPackages.full` and the per-family variants are now deprecated aliases of `nvtop`.
   Use `nvtop.override` to disable the GPU families you don't need, for example `nvtop.override { nvidia = false; }`.
diff --git a/pkgs/by-name/hs/hspell/find-dictionary-in-xdg-data-dirs.patch b/pkgs/by-name/hs/hspell/find-dictionary-in-xdg-data-dirs.patch
new file mode 100644
index 000000000000..c9d2de18cb27
--- /dev/null
+++ b/pkgs/by-name/hs/hspell/find-dictionary-in-xdg-data-dirs.patch
@@ -0,0 +1,108 @@
+--- a/libhspell.c
++++ b/libhspell.c
+@@ -4,6 +4,7 @@
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <string.h>
++#include <limits.h>
+ 
+ #include "dict_radix.h"
+ 
+@@ -20,11 +21,66 @@
+    hspell_init() to determine where that function loads the dictionary
+    from. hspell_get_dictionary_path() queries the current setting.
+ */
+-static const char *hspell_dictionary = DICTIONARY_BASE;
++static const char *hspell_dictionary = NULL;
++
++#ifndef PATH_MAX
++#define PATH_MAX 4096
++#endif
++
++/* Return a malloc'd "<dir><sub>/hspell/hebrew.wgz" if that file exists. */
++static char *
++hspell_try_data_dir(const char *dir, const char *sub)
++{
++	char path[PATH_MAX];
++	FILE *fp;
++	int n;
++
++	if (dir[0] != '/')	/* XDG: empty and relative paths are ignored */
++		return NULL;
++	n = snprintf(path, sizeof(path), "%s%s/hspell/hebrew.wgz", dir, sub);
++	if (n < 0 || n >= (int)sizeof(path))
++		return NULL;
++	if ((fp = fopen(path, "r")) == NULL)
++		return NULL;
++	fclose(fp);
++	return strdup(path);
++}
++
++/* Look for the dictionary in $XDG_DATA_HOME, then $XDG_DATA_DIRS, so that
++   it can be installed separately from the library. Returns "" when it is
++   not found (so hspell_init() fails, and the result is still cached);
++   never returns NULL. */
++static const char *
++hspell_find_dictionary(void)
++{
++	const char *env;
++	char *dirs, *dir, *sep, *found = NULL;
++
++	if ((env = getenv("XDG_DATA_HOME")) && *env)
++		found = hspell_try_data_dir(env, "");
++	else if ((env = getenv("HOME")) && *env)
++		found = hspell_try_data_dir(env, "/.local/share");
++	if (found)
++		return found;
++
++	if (!(env = getenv("XDG_DATA_DIRS")) || !*env)
++		env = "/usr/local/share:/usr/share";
++	if ((dirs = strdup(env)) == NULL)
++		return "";
++	for (dir = dirs; dir && !found; dir = sep) {
++		if ((sep = strchr(dir, ':')) != NULL)
++			*sep++ = '\0';
++		found = hspell_try_data_dir(dir, "");
++	}
++	free(dirs);
++	return found ? found : "";
++}
+ 
+ const char *
+ hspell_get_dictionary_path(void)
+ {
++	if (hspell_dictionary == NULL)	/* first use, nothing set */
++		hspell_dictionary = hspell_find_dictionary();
+ 	return hspell_dictionary;
+ }
+ 
+@@ -46,13 +102,19 @@
+ load_data(struct dict_radix **dictp)
+ {
+ 	clock_t t1, t2;
++	const char *path = hspell_get_dictionary_path();
++	if(!*path){
++		fprintf(stderr,"Hspell: no dictionary found (looked for "
++			"hspell/hebrew.wgz in $XDG_DATA_HOME and $XDG_DATA_DIRS).\n");
++		return -1;
++	}
+ 	if(hspell_debug){
+ 		fprintf(stderr,"Loading data files... ");
+ 		t1=clock();
+ 	}
+ 
+ 	*dictp = new_dict_radix();
+-	if(!read_dict(*dictp, hspell_dictionary)){
++	if(!read_dict(*dictp, path)){
+ 		delete_dict_radix(*dictp);
+ 		return -1;
+ 	}
+@@ -467,7 +529,7 @@
+ 	build_prefix_tree(flags & HSPELL_OPT_HE_SHEELA);
+ #ifdef USE_LINGINFO
+ 	if (flags & HSPELL_OPT_LINGUISTICS) {
+-		if (!linginfo_init(hspell_dictionary)) return -1;
++		if (!linginfo_init(hspell_get_dictionary_path())) return -1;
+ 	}
+ #endif
+ 	return 0;
diff --git a/pkgs/by-name/hs/hspell/package.nix b/pkgs/by-name/hs/hspell/package.nix
index d63620734862..167a4cd2b01c 100644
--- a/pkgs/by-name/hs/hspell/package.nix
+++ b/pkgs/by-name/hs/hspell/package.nix
@@ -5,6 +5,8 @@
   perl,
   zlib,
   buildPackages,
+  makeBinaryWrapper,
+  callPackage,
 }:
 
 stdenv.mkDerivation rec {
@@ -13,6 +15,7 @@ stdenv.mkDerivation rec {
   passthru = {
     pname = "hspell";
     version = "1.4";
+    tests.dictionary-lookup = callPackage ./test-dictionary-lookup.nix { };
   };
 
   env.PERL_USE_UNSAFE_INC = "1";
@@ -22,7 +25,37 @@ stdenv.mkDerivation rec {
     hash = "sha256-cxD11YdA0h1tIVwReWWGAu99qXqBa8FJfIdkvpeqvqM=";
   };
 
-  patches = [ ./remove-shared-library-checks.patch ];
+  # out: hspell commands (wrapped to find dict); lib: libhspell.a;
+  # dev: headers; dict: the Hebrew dictionary. Linking libhspell (dev, lib)
+  # must not pull in the commands or the dictionary.
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "dict"
+  ];
+  propagatedBuildOutputs = [ "lib" ];
+  outputChecks = {
+    lib.disallowedReferences = [
+      "out"
+      "dict"
+    ];
+    dev.disallowedReferences = [
+      "out"
+      "dict"
+    ];
+  };
+
+  patches = [
+    ./remove-shared-library-checks.patch
+    # Search $XDG_DATA_HOME and $XDG_DATA_DIRS for hspell/hebrew.wgz instead of
+    # using a compiled-in path, and report no dictionary when it is not found.
+    # Programs linking libhspell (e.g. enchant) then offer Hebrew only when
+    # the dictionary is installed, like aspell and hunspell dictionaries, and
+    # do not pull it into their closure.
+    ./find-dictionary-in-xdg-data-dirs.patch
+  ];
+
   postPatch = "patchShebangs .";
   preBuild = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
     make CC='${buildPackages.stdenv.cc}/bin/cc -I${lib.getDev buildPackages.zlib}/include -L${buildPackages.zlib}/lib' find_sizes
@@ -36,8 +69,11 @@ stdenv.mkDerivation rec {
   '';
   postInstall = ''
     patchShebangs --update $out/bin/multispell
+    moveToOutput share/hspell "$dict"
+    wrapProgram $out/bin/hspell --suffix XDG_DATA_DIRS : "$dict/share"
   '';
   nativeBuildInputs = [
+    makeBinaryWrapper
     perl
     zlib
   ];
@@ -54,5 +90,11 @@ stdenv.mkDerivation rec {
     homepage = "http://hspell.ivrix.org.il/";
     platforms = lib.platforms.all;
     license = lib.licenses.gpl2;
+    # The dictionary is a separate output so that libraries can link libhspell
+    # without it; installing hspell itself should still give a working setup.
+    outputsToInstall = [
+      "out"
+      "dict"
+    ];
   };
 }
diff --git a/pkgs/by-name/hs/hspell/test-dictionary-lookup.nix b/pkgs/by-name/hs/hspell/test-dictionary-lookup.nix
new file mode 100644
index 000000000000..f1bd0f3e56d3
--- /dev/null
+++ b/pkgs/by-name/hs/hspell/test-dictionary-lookup.nix
@@ -0,0 +1,40 @@
+{
+  runCommand,
+  enchant,
+  hspell,
+}:
+
+# enchant must offer Hebrew only when hspell's dict output is in the XDG data
+# dirs, and the wrapped hspell command must find its own dictionary.
+runCommand "hspell-test-dictionary-lookup"
+  {
+    nativeBuildInputs = [ enchant ];
+  }
+  ''
+    export HOME=$TMPDIR/home XDG_DATA_HOME=$TMPDIR/data
+    mkdir -p $TMPDIR/empty
+
+    echo "without dict:"
+    XDG_DATA_DIRS=$TMPDIR/empty enchant-lsmod-2 -list-dicts | tee without
+    if grep -q '^he' without; then
+      echo "FAIL: Hebrew offered without hspell.dict"
+      exit 1
+    fi
+
+    echo "with dict:"
+    export XDG_DATA_DIRS=$TMPDIR/empty:${hspell.dict}/share
+    enchant-lsmod-2 -list-dicts | tee with
+    grep -q '^he (hspell)' with
+    grep -q '^he_IL (hspell)' with
+
+    # "shalom" is a word, "zzzzt" is not (UTF-8 Hebrew).
+    printf '\327\251\327\234\327\225\327\235\n' | enchant-2 -d he -l > shalom
+    [ ! -s shalom ]
+    printf '\327\226\327\226\327\226\327\226\327\230\n' | enchant-2 -d he -l > zzzzt
+    [ -s zzzzt ]
+
+    echo "hspell command, no XDG_DATA_DIRS:"
+    printf '\371\354\345\355\n' | env -u XDG_DATA_DIRS ${hspell}/bin/hspell -l
+
+    touch $out
+  ''
