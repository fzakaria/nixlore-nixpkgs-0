From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eli: fix build failure on GCC 15
Date: Thu, 01 Jan 2026 17:02:20 +0000
Message-ID: <475959.patch.a468fc0bdefc@nixpkgs.nixlore.dev>
In-Reply-To: <475959@nixpkgs.nixlore.dev>
References: <475959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475959/commits/a468fc0bdefc96c51591aea34305c8bd185117d5
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../el/eli/function-declarations.patch        | 231 ++++++++++++++++++
 pkgs/by-name/el/eli/package.nix               |  12 +-
 2 files changed, 242 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/el/eli/function-declarations.patch

diff --git a/pkgs/by-name/el/eli/function-declarations.patch b/pkgs/by-name/el/eli/function-declarations.patch
new file mode 100644
index 000000000000..df84cd241780
--- /dev/null
+++ b/pkgs/by-name/el/eli/function-declarations.patch
@@ -0,0 +1,231 @@
+diff --git a/Eli/pkg/Input/Include.fw b/Eli/pkg/Input/Include.fw
+index 7b841d9..17740c4 100644
+--- a/Eli/pkg/Input/Include.fw
++++ b/Eli/pkg/Input/Include.fw
+@@ -58,6 +58,7 @@ extern char *auxEOF();
+ #include "clp_dapto.h"
+ #endif
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ 
+ /* Action to switch to a new input file: */
+ 
+diff --git a/Eli/pkg/burg/burg/be.c b/Eli/pkg/burg/burg/be.c
+index 8540f5b..55b1332 100644
+--- a/Eli/pkg/burg/burg/be.c
++++ b/Eli/pkg/burg/burg/be.c
+@@ -332,7 +332,7 @@ makeLHSmap()
+ 	fprintf(outfile, "};\n\n");
+ }
+ 
+-static int seminal(from, to)
++static int seminal(int from, int to)
+ {
+ 	return allpairs[from][to].rule ? allpairs[from][to].rule->erulenum : 0;
+ 
+diff --git a/Eli/pkg/cola/option/derivedSrcs/clpintf.c b/Eli/pkg/cola/option/derivedSrcs/clpintf.c
+index 77b28ce..ba988eb 100644
+--- a/Eli/pkg/cola/option/derivedSrcs/clpintf.c
++++ b/Eli/pkg/cola/option/derivedSrcs/clpintf.c
+@@ -53,6 +53,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ /*
+  * SetFileErr
+  */
+diff --git a/Eli/pkg/cola/trafos/pgs2cmr/derivedSrcs/clpintf.c b/Eli/pkg/cola/trafos/pgs2cmr/derivedSrcs/clpintf.c
+index 77b28ce..ba988eb 100644
+--- a/Eli/pkg/cola/trafos/pgs2cmr/derivedSrcs/clpintf.c
++++ b/Eli/pkg/cola/trafos/pgs2cmr/derivedSrcs/clpintf.c
+@@ -53,6 +53,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ /*
+  * SetFileErr
+  */
+diff --git a/Eli/pkg/eli/treebuild.c b/Eli/pkg/eli/treebuild.c
+index 9718bf0..c789a6b 100644
+--- a/Eli/pkg/eli/treebuild.c
++++ b/Eli/pkg/eli/treebuild.c
+@@ -40,6 +40,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ #endif
+ 
+ extern void Zerteiler ELI_ARG((void));
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ 
+ void
+ #ifdef PROTO_OK
+diff --git a/Eli/pkg/gla/frontend/clpintf.c b/Eli/pkg/gla/frontend/clpintf.c
+index 77b28ce..ba988eb 100644
+--- a/Eli/pkg/gla/frontend/clpintf.c
++++ b/Eli/pkg/gla/frontend/clpintf.c
+@@ -53,6 +53,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ /*
+  * SetFileErr
+  */
+diff --git a/Eli/pkg/info/texinfo/makeinfo.c b/Eli/pkg/info/texinfo/makeinfo.c
+index 9b2923f..d58e371 100644
+--- a/Eli/pkg/info/texinfo/makeinfo.c
++++ b/Eli/pkg/info/texinfo/makeinfo.c
+@@ -4788,7 +4788,7 @@ int px_ref_flag = 0;		/* Controls initial output string. */
+ 
+ /* Make a cross reference. */
+ int
+-cm_xref (arg)
++cm_xref (int arg)
+ {
+   if (arg == START)
+     {
+diff --git a/Eli/pkg/info/texinfo/texindex.c b/Eli/pkg/info/texinfo/texindex.c
+index 7bd6a00..d2003e3 100644
+--- a/Eli/pkg/info/texinfo/texindex.c
++++ b/Eli/pkg/info/texinfo/texindex.c
+@@ -897,6 +897,7 @@ readline (linebuffer, stream)
+ void
+ sort_offline (infile, nfiles, total, outfile)
+      char *infile;
++     int nfiles;
+      long total;
+      char *outfile;
+ {
+diff --git a/Eli/pkg/kwd/derivedSrcs/clpintf.c b/Eli/pkg/kwd/derivedSrcs/clpintf.c
+index 77b28ce..ba988eb 100644
+--- a/Eli/pkg/kwd/derivedSrcs/clpintf.c
++++ b/Eli/pkg/kwd/derivedSrcs/clpintf.c
+@@ -53,6 +53,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ /*
+  * SetFileErr
+  */
+diff --git a/Eli/pkg/liga/frontend/derivedSrcs/treebuild.c b/Eli/pkg/liga/frontend/derivedSrcs/treebuild.c
+index 71ac16e..a463673 100644
+--- a/Eli/pkg/liga/frontend/derivedSrcs/treebuild.c
++++ b/Eli/pkg/liga/frontend/derivedSrcs/treebuild.c
+@@ -40,6 +40,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ #endif
+ 
+ extern void Zerteiler ELI_ARG((void));
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ 
+ void
+ #ifdef PROTO_OK
+diff --git a/Eli/pkg/liga/idl/lookup_idl.c b/Eli/pkg/liga/idl/lookup_idl.c
+index 839bc7f..9350b8e 100644
+--- a/Eli/pkg/liga/idl/lookup_idl.c
++++ b/Eli/pkg/liga/idl/lookup_idl.c
+@@ -161,7 +161,7 @@ void free_did_table()
+ *****************************************/
+ 
+ Def 
+-lookup_def(did)
++lookup_def(int did)
+ {
+ 
+    /* returns a pointer to the definition with id did */
+@@ -175,7 +175,7 @@ lookup_def(did)
+ *****************************************/
+ 
+ Attrdef 
+-lookup_attrdef(did)
++lookup_attrdef(int did)
+ {
+ 
+    /* returns a pointer to the attributedefinition with id did */
+diff --git a/Eli/pkg/liga/ligaProd/derivedSrcs/treebuild.c b/Eli/pkg/liga/ligaProd/derivedSrcs/treebuild.c
+index 9718bf0..c789a6b 100644
+--- a/Eli/pkg/liga/ligaProd/derivedSrcs/treebuild.c
++++ b/Eli/pkg/liga/ligaProd/derivedSrcs/treebuild.c
+@@ -40,6 +40,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ #endif
+ 
+ extern void Zerteiler ELI_ARG((void));
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ 
+ void
+ #ifdef PROTO_OK
+diff --git a/Eli/pkg/liga/middle/order/initdp.c b/Eli/pkg/liga/middle/order/initdp.c
+index 38358eb..0cfd822 100644
+--- a/Eli/pkg/liga/middle/order/initdp.c
++++ b/Eli/pkg/liga/middle/order/initdp.c
+@@ -313,7 +313,7 @@ char * pr_graphstate_text(graph_state)
+ ************************************************************************/
+ static
+ void enter_dp_matrix (seqexpr, pid, tosymptr, toaid)
+-	SEQExpr seqexpr; SLNODE *tosymptr; int toaid;
++	SEQExpr seqexpr; int pid; SLNODE *tosymptr; int toaid;
+ /*
+ on entry:	pid is the current rule,
+ 		row is the graph row of the target attribute,
+diff --git a/Eli/pkg/liga/option/derivedSrcs/treebuild.c b/Eli/pkg/liga/option/derivedSrcs/treebuild.c
+index 512803e..f64bddf 100644
+--- a/Eli/pkg/liga/option/derivedSrcs/treebuild.c
++++ b/Eli/pkg/liga/option/derivedSrcs/treebuild.c
+@@ -40,6 +40,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ #endif
+ 
+ extern void Zerteiler ELI_ARG((void));
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ 
+ void
+ #ifdef PROTO_OK
+diff --git a/Eli/pkg/maptool/complete/clpintf.c b/Eli/pkg/maptool/complete/clpintf.c
+index 77b28ce..1e83aea 100644
+--- a/Eli/pkg/maptool/complete/clpintf.c
++++ b/Eli/pkg/maptool/complete/clpintf.c
+@@ -53,6 +53,8 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
++
+ /*
+  * SetFileErr
+  */
+diff --git a/Eli/pkg/maptool/ebnf/clpintf.c b/Eli/pkg/maptool/ebnf/clpintf.c
+index 77b28ce..ba988eb 100644
+--- a/Eli/pkg/maptool/ebnf/clpintf.c
++++ b/Eli/pkg/maptool/ebnf/clpintf.c
+@@ -53,6 +53,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ /*
+  * SetFileErr
+  */
+diff --git a/Eli/pkg/pdl/derivedSrcs/clpintf.c b/Eli/pkg/pdl/derivedSrcs/clpintf.c
+index ca18187..1920382 100644
+--- a/Eli/pkg/pdl/derivedSrcs/clpintf.c
++++ b/Eli/pkg/pdl/derivedSrcs/clpintf.c
+@@ -53,6 +53,8 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
++
+ /*
+  * SetFileErr
+  */
+diff --git a/Eli/pkg/ptg/derivedSrcs/clpintf.c b/Eli/pkg/ptg/derivedSrcs/clpintf.c
+index 77b28ce..ba988eb 100644
+--- a/Eli/pkg/ptg/derivedSrcs/clpintf.c
++++ b/Eli/pkg/ptg/derivedSrcs/clpintf.c
+@@ -53,6 +53,7 @@ Suite 330, Boston, MA 02111-1307, USA.  */
+ static CONST char *fileerrmsg;
+ static int fileerrmsgusage;
+ 
++extern void _dapto_source_changed(const char *, int, int, int, int, int);
+ /*
+  * SetFileErr
+  */
diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index 40bc6e607c94..28973f67f1d3 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -38,6 +38,12 @@ stdenv.mkDerivation rec {
     sha256 = "1vran8583hbwrr5dciji4zkhz3f88w4mn8n9sdpr6zw0plpf1whj";
   };
 
+  patches = [
+    # Newer GCC will reject function parameters with an implicit type of `int` and undefined
+    # references to undeclared functions.
+    ./function-declarations.patch
+  ];
+
   buildInputs = [
     ncurses
     fontconfig
@@ -59,7 +65,11 @@ stdenv.mkDerivation rec {
 
   # Workaround build failure on -fno-common toolchains:
   #   ld: cexp.o:(.bss+0x40): multiple definition of `obstck'; cccp.o:(.bss+0x0): first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
+  # Workaround build failure on "function definitions with identifier lists":
+  #   C23 throws errors on "function definitions with identifier lists". As it is pervasively used
+  #   in the upstream codebase, it's impossible to fix that legacy syntax without a full treewide
+  #   refactor. So the currently fix is to pin the standard to C17.
+  env.NIX_CFLAGS_COMPILE = "-fcommon --std=gnu17";
 
   preConfigure = ''
     configureFlagsArray=(
