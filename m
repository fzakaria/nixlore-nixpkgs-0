From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] netbsd.libcMinimal: build libc against the 11.0 tree
Date: Tue, 13 Oct 2026 18:40:44 +0000
Message-ID: <573715.patch.3eb8f134a0e6@nixpkgs.nixlore.dev>
In-Reply-To: <573715@nixpkgs.nixlore.dev>
References: <573715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573715/commits/3eb8f134a0e6beac80b4bba80e793b3957011593
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three things 11.0 needs that 9.2 did not.

`genassym` was already an argument but never reached
`nativeBuildInputs`. 9.2 got away with it; 11.0's libc has
`arch/x86_64/genassym.cf`, so `assym.h` is now generated while building
libc rather than only the kernel, and the build died with
`genassym: command not found`.

`lib/csu` joins `extraPaths`. 11.0 added `lib/csu/common/csu-common.h`
and made `lib/libc/gen` include it. The include path already pointed at
`lib/csu/common`; the sources simply were not in the filtered tree.

`nslexer-declare-strdup.patch` declares `_strdup`. `nslexer.l` calls
`strdup`, which `namespace.h` rewrites to `_strdup` -- fine when the
file's own includes come first, because `<string.h>` is then read after
the rename. Built with flex instead of NetBSD's lex it is not: flex's
skeleton emits `#include <string.h>` ahead of the `%{ %}` block, so
`strdup` is declared under its ordinary name and the later `<string.h>`
is a no-op behind its guard.

Declaring the renamed symbol fixes the actual defect. The alternative,
demoting `-Wimplicit-function-declaration` and `-Wint-conversion` to
warnings, is far too blunt for a libc build -- `-Wno-error=int-conversion`
would hide genuine pointer/integer confusion everywhere else in the tree.

This one is not version-specific: `nslexer.l` is byte-identical in 9.2,
10, 11 and -current. It depends on our flex, not on NetBSD's release.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../libcMinimal/nslexer-declare-strdup.patch  | 49 +++++++++++++++++++
 .../bsd/netbsd/pkgs/libcMinimal/package.nix   | 11 +++++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/nslexer-declare-strdup.patch

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/nslexer-declare-strdup.patch b/pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/nslexer-declare-strdup.patch
new file mode 100644
index 000000000000..1914364c69e4
--- /dev/null
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/nslexer-declare-strdup.patch
@@ -0,0 +1,49 @@
+From 90d1cc3b426d3ae167c8e057d644fde0b5ad1f78 Mon Sep 17 00:00:00 2001
+From: John Ericson <John.Ericson@Obsidian.Systems>
+Date: Tue, 13 Oct 2026 15:12:41 -0400
+Subject: [PATCH] Declare _strdup in nslexer.l
+
+`nslexer.l` calls `strdup`, which `"namespace.h"` rewrites to `_strdup`. That
+works when the file's own includes are the first thing in the translation unit,
+because `<string.h>` is then read *after* the rename and declares the internal
+name.
+
+Built with flex rather than NetBSD's own lex, it is not: flex's skeleton emits
+`#include <string.h>` near the top of the generated `.c`, ahead of the `%{ %}`
+block, so `strdup` is declared under its ordinary name and the later
+`<string.h>` here is a no-op thanks to the header guard. `_strdup` is then
+never declared:
+
+    namespace.h:681:33: error: implicit declaration of function '_strdup'
+    nslexer.l:78:32: error: assignment to 'char *' from 'int' ...
+
+Both were warnings until GCC 14 made them errors. Declaring the renamed symbol
+fixes the actual defect, rather than demoting the two diagnostics across all of
+libc -- `-Wno-error=int-conversion` in particular is far too blunt to want on a
+libc build, since it would hide genuine pointer/integer confusion everywhere
+else.
+
+Assisted-by: Claude Code (Claude Opus 5.5)
+---
+ lib/libc/net/nslexer.l | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/lib/libc/net/nslexer.l b/lib/libc/net/nslexer.l
+index 4c15aef7ad8d..2939fdef52f3 100644
+--- a/lib/libc/net/nslexer.l
++++ b/lib/libc/net/nslexer.l
+@@ -42,6 +42,14 @@ __RCSID("$NetBSD: nslexer.l,v 1.13 2012/06/25 22:32:45 abs Exp $");
+ #include <string.h>
+ #include <syslog.h>
+ 
++/*
++ * flex's skeleton emits its own #include <string.h> above this block, so by
++ * the time "namespace.h" renames strdup to _strdup the declaration has
++ * already been pulled in under the original name, and including <string.h>
++ * again is a no-op thanks to its guard. Declare the renamed symbol.
++ */
++char *_strdup(const char *);
++
+ #include "nsparser.h"
+ 
+ %}
diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/package.nix
index c1ef1744140e..ab2b00cc0c87 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/libcMinimal/package.nix
@@ -33,6 +33,10 @@ mkDerivation {
   MKPROFILE = "no";
   extraPaths = [
     "common"
+    # 11.0 added `lib/csu/common/csu-common.h` and made `lib/libc/gen`
+    # include it; the build already puts `lib/csu/common` on the include
+    # path, but the sources have to be present for that to resolve.
+    "lib/csu"
     "lib/i18n_module"
     "libexec/ld.elf_so"
     "sys"
@@ -45,6 +49,10 @@ mkDerivation {
     # The patch is vendored because the archive software inlined my
     # attachment so I am not sure how to programmatically download it.
     ./0001-Allow-building-libc-without-generating-tags.patch
+
+    # We build the lexers with flex, not NetBSD's lex, and the two disagree
+    # about where the generated file's own includes land.
+    ./nslexer-declare-strdup.patch
   ];
 
   nativeBuildInputs = [
@@ -59,6 +67,9 @@ mkDerivation {
     statHook
     flex
     byacc
+    # 11.0's libc has `arch/x86_64/genassym.cf`, which 9.2 did not, so `assym.h`
+    # is now generated as part of building libc rather than only the kernel.
+    genassym
     gencat
   ];
 
