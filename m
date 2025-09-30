From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] tzdata: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:40 +0000
Message-ID: <447520.patch.7a637ea30707@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/7a637ea30707a3753a169b08e627b2edbed0cd44
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tzdata/fix-cygwin-build.patch | 50 +++++++++++++++++++
 pkgs/by-name/tz/tzdata/package.nix            |  8 +--
 2 files changed, 55 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/tz/tzdata/fix-cygwin-build.patch

diff --git a/pkgs/by-name/tz/tzdata/fix-cygwin-build.patch b/pkgs/by-name/tz/tzdata/fix-cygwin-build.patch
new file mode 100644
index 000000000000..022371afc573
--- /dev/null
+++ b/pkgs/by-name/tz/tzdata/fix-cygwin-build.patch
@@ -0,0 +1,50 @@
+diff --git a/Makefile b/Makefile
+index 2130582..9a97470 100644
+--- a/Makefile
++++ b/Makefile
+@@ -642,7 +642,7 @@ VERSION_DEPS= \
+ 		ziguard.awk zishrink.awk \
+ 		zone.tab zone1970.tab zonenow.tab
+ 
+-all:		tzselect zic zdump libtz.a $(TABDATA) \
++all:		tzselect zic.exe zdump.exe libtz.a $(TABDATA) \
+ 		  vanguard.zi main.zi rearguard.zi
+ 
+ ALL:		all date $(ENCHILADA)
+@@ -658,8 +658,8 @@ install:	all $(DATA) $(REDO) $(MANS)
+ 			-t '$(DESTDIR)$(TZDEFAULT)'
+ 		cp -f $(TABDATA) '$(DESTDIR)$(TZDIR)/.'
+ 		cp tzselect '$(DESTDIR)$(BINDIR)/.'
+-		cp zdump '$(DESTDIR)$(ZDUMPDIR)/.'
+-		cp zic '$(DESTDIR)$(ZICDIR)/.'
++		cp zdump.exe '$(DESTDIR)$(ZDUMPDIR)/.'
++		cp zic.exe '$(DESTDIR)$(ZICDIR)/.'
+ 		cp libtz.a '$(DESTDIR)$(LIBDIR)/.'
+ 		$(RANLIB) '$(DESTDIR)$(LIBDIR)/libtz.a'
+ 		cp -f newctime.3 newtzset.3 '$(DESTDIR)$(MANDIR)/man3/.'
+@@ -727,10 +727,10 @@ version.h:	version
+ 		  >$@.out
+ 		mv $@.out $@
+ 
+-zdump:		$(TZDOBJS)
++zdump.exe:		$(TZDOBJS)
+ 		$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $(TZDOBJS) $(LDLIBS)
+ 
+-zic:		$(TZCOBJS)
++zic.exe:		$(TZCOBJS)
+ 		$(CC) -o $@ $(CFLAGS) $(LDFLAGS) $(TZCOBJS) $(LDLIBS)
+ 
+ leapseconds:	$(LEAP_DEPS)
+diff --git a/private.h b/private.h
+index 074da28..6f8b50d 100644
+--- a/private.h
++++ b/private.h
+@@ -299,7 +299,7 @@ extern int optind;
+ #ifndef HAVE_ISSETUGID
+ # if (defined __FreeBSD__ || defined __NetBSD__ || defined __OpenBSD__ \
+       || (defined __linux__ && !defined __GLIBC__) /* Android, musl, etc. */ \
+-      || (defined __APPLE__ && defined __MACH__) || defined __sun)
++      || (defined __APPLE__ && defined __MACH__) || defined __sun || defined __CYGWIN__)
+ #  define HAVE_ISSETUGID 1
+ # else
+ #  define HAVE_ISSETUGID 0
diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 146b46dc230d..5378cc27d32c 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -23,9 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
-  patches = lib.optionals stdenv.hostPlatform.isWindows [
-    ./0001-Add-exe-extension-for-MS-Windows-binaries.patch
-  ];
+  patches =
+    lib.optionals stdenv.hostPlatform.isWindows [
+      ./0001-Add-exe-extension-for-MS-Windows-binaries.patch
+    ]
+    ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;
 
   outputs = [
     "out"
