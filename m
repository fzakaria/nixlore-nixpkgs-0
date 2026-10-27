From: "Mariappan Ramasamy" <1221719+nappairam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: fix darwin-cross-build.patch for glibc 2.44
Date: Tue, 27 Oct 2026 12:15:29 +0000
Message-ID: <579637.patch.00185c82abf3@nixpkgs.nixlore.dev>
In-Reply-To: <579637@nixpkgs.nixlore.dev>
References: <579637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579637/commits/00185c82abf38b139b553f98304ac94944738626
X-GitHub-Login: nappairam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2.44 backports include upstream commit 25c42d04c45f ("Makefile:
Order the top-level stamp files before the subdirectory fan-out",
f34027b27fef on release/2.44/master). It makes each subdirectory
target depend on $(common-objpfx)stamp$(o) for every libc object
suffix, including .oS.

darwin-cross-build.patch renames the .oS stamps to .o_S, so nothing
creates stamp.oS and cross-building glibc on Darwin fails with:

  make[1]: *** No rule to make target '.../build/stamp.oS', needed by 'csu/subdir_lib'.  Stop.

On a case-insensitive APFS volume make can still resolve stamp.oS to
stamp.os if that file has been written already, so the failure depends
on job scheduling. On a case-sensitive volume it fails every time.

Apply the same .oS -> .o_S rename to the new Makefile rule.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../libraries/glibc/darwin-cross-build.patch          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/glibc/darwin-cross-build.patch b/pkgs/development/libraries/glibc/darwin-cross-build.patch
index 10ce2cbe5ef7..87b9d699a101 100644
--- a/pkgs/development/libraries/glibc/darwin-cross-build.patch
+++ b/pkgs/development/libraries/glibc/darwin-cross-build.patch
@@ -4,6 +4,17 @@ enable cross-compilation of glibc on Darwin (build=Darwin, host=Linux)
 * build system uses stamp.os and stamp.oS files, which only differ in case;
   this fails on macOS, so replace .oS with .o_S
 
+--- a/Makefile
++++ b/Makefile
+@@ -581,7 +581,7 @@
+ # stamps.  Create the top-level ones before the fan-out.
+ $(foreach t,$(+elf_last_subdir_targets),$(eval \
+   $(addsuffix /$(t),$(subdirs)): \
+-    $(foreach o,$(object-suffixes-for-libc),$(common-objpfx)stamp$(o))))
++    $(foreach o,$(object-suffixes-for-libc),$(common-objpfx)stamp$(subst .oS,.o_S,$(o)))))
+
+ # Pass barriers: a subdirectory 'others' build links programs against
+ # the libraries, so the 'lib' pass (including the top-level libc.so
 --- a/Makefile.in	2026-01-26 09:08:32.283335000 +0100
 +++ b/Makefile.in	2026-01-26 09:08:44.281448649 +0100
 @@ -17,10 +17,12 @@
