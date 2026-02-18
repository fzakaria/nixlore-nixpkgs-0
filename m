From: "Soham S Gumaste" <sg@sohamg.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkg/hare: Update to 0.26.0
Date: Wed, 18 Feb 2026 03:17:24 +0000
Message-ID: <491596.patch.2437b91803c4@nixpkgs.nixlore.dev>
In-Reply-To: <491596@nixpkgs.nixlore.dev>
References: <491596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491596/commits/2437b91803c40f3a18890e2894f0d2b2cb701a06
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ha/hare/0001-disable-haredoc.patch        | 75 +++++++++++++++++++
 pkgs/by-name/ha/hare/001-tzdata.patch         | 45 -----------
 .../ha/hare/002-dont-build-haredoc.patch      | 43 -----------
 .../ha/hare/003-hardcode-qbe-and-harec.patch  | 24 ------
 .../hare/004-use-mailcap-for-mimetypes.patch  | 30 --------
 pkgs/by-name/ha/hare/package.nix              | 32 ++++----
 6 files changed, 89 insertions(+), 160 deletions(-)
 create mode 100644 pkgs/by-name/ha/hare/0001-disable-haredoc.patch
 delete mode 100644 pkgs/by-name/ha/hare/001-tzdata.patch
 delete mode 100644 pkgs/by-name/ha/hare/002-dont-build-haredoc.patch
 delete mode 100644 pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch
 delete mode 100644 pkgs/by-name/ha/hare/004-use-mailcap-for-mimetypes.patch

diff --git a/pkgs/by-name/ha/hare/0001-disable-haredoc.patch b/pkgs/by-name/ha/hare/0001-disable-haredoc.patch
new file mode 100644
index 000000000000..1000301f84bc
--- /dev/null
+++ b/pkgs/by-name/ha/hare/0001-disable-haredoc.patch
@@ -0,0 +1,75 @@
+diff --git a/Makefile b/Makefile
+index d1f50f5e..4ed60069 100644
+--- a/Makefile
++++ b/Makefile
+@@ -5,7 +5,7 @@ all:
+ include config.mk
+ include makefiles/$(PLATFORM).$(ARCH).mk
+ 
+-all: $(BINOUT)/hare-configured $(BINOUT)/haredoc docs
++all: $(BINOUT)/hare-configured docs
+ 
+ HARE_DEFINES = \
+ 	-D PLATFORM:str='"$(PLATFORM)"' \
+@@ -57,39 +57,18 @@ $(BINOUT)/hare-configured: $(BINOUT)/hare
+ 	@env $(HARE_BUILD_ENV) \
+ 		$(BINOUT)/hare build $(HARE_DEFINES) $(HAREFLAGS) -o $@ ./cmd/hare
+ 
+-$(BINOUT)/haredoc: $(BINOUT)/hare
+-	@mkdir -p $(BINOUT)
+-	@printf 'HARE\t%s\n' "$@"
+-	@env $(HARE_BUILD_ENV) $(BINOUT)/hare build \
+-		$(HARE_DEFINES) $(HAREFLAGS) -o $@ ./cmd/haredoc
+-
+-docs/html: $(BINOUT)/haredoc
+-	mkdir -p docs/html
+-	$(BINOUT)/haredoc -Fhtml > docs/html/index.html
+-	for d in $$(scripts/moddirs); do \
+-		find $$d -type d | sed -E '/(\+|-)/d'; \
+-	done \
+-	| while read path; do \
+-		mod=$$(echo $$path | sed -E 's@/@::@g'); \
+-		echo $$mod; \
+-		mkdir -p docs/html/$$path; \
+-		$(BINOUT)/haredoc -Fhtml $$mod > docs/html/$$path/index.html; \
+-	done
+-
+ docs: \
+ 	docs/hare.1 \
+ 	docs/hare-build.1 \
+ 	docs/hare-cache.1 \
+ 	docs/hare-deps.1 \
+ 	docs/hare-tool.1 \
+-	docs/haredoc.1 \
+ 	docs/hare-run.1 \
+ 	docs/hare-test.1 \
+-	docs/haredoc.5 \
+ 	docs/hare-module.5
+ 
+-MAN1 = hare hare-build hare-cache hare-deps haredoc hare-run hare-test hare-tool
+-MAN5 = haredoc hare-module
++MAN1 = hare hare-build hare-cache hare-deps hare-run hare-test hare-tool
++MAN5 = hare-module
+ 
+ bootstrap:
+ 	@BINOUT=$(BINOUT) ./scripts/genbootstrap
+@@ -110,7 +89,6 @@ install-cmd: all $(BINOUT)/hare-configured
+ 		'$(DESTDIR)$(BINDIR)' '$(DESTDIR)$(MANDIR)/man1' \
+ 		'$(DESTDIR)$(BINDIR)' '$(DESTDIR)$(MANDIR)/man5'
+ 	install -m755 '$(BINOUT)/hare-configured' '$(DESTDIR)$(BINDIR)/hare'
+-	install -m755 '$(BINOUT)/haredoc' '$(DESTDIR)$(BINDIR)/haredoc'
+ 	for i in $(MAN1); do install -m644 docs/$$i.1 '$(DESTDIR)$(MANDIR)'/man1/$$i.1; done
+ 	for i in $(MAN5); do install -m644 docs/$$i.5 '$(DESTDIR)$(MANDIR)'/man5/$$i.5; done
+ 
+@@ -121,10 +99,9 @@ install-mods:
+ 
+ uninstall:
+ 	rm -- '$(DESTDIR)$(BINDIR)/hare'
+-	rm -- '$(DESTDIR)$(BINDIR)/haredoc'
+ 	for i in $(MAN1); do rm -- '$(DESTDIR)$(MANDIR)'/man1/$$i.1; done
+ 	for i in $(MAN5); do rm -- '$(DESTDIR)$(MANDIR)'/man5/$$i.5; done
+ 	rm -r -- '$(DESTDIR)$(STDLIB)'
+ 
+-.PHONY: all $(BINOUT)/hare-configured $(BINOUT)/haredoc bootstrap clean check \
++.PHONY: all $(BINOUT)/hare-configured bootstrap clean check \
+ 	docs docs/html install start uninstall
diff --git a/pkgs/by-name/ha/hare/001-tzdata.patch b/pkgs/by-name/ha/hare/001-tzdata.patch
deleted file mode 100644
index c6560d52edd9..000000000000
--- a/pkgs/by-name/ha/hare/001-tzdata.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/time/chrono/+freebsd.ha b/time/chrono/+freebsd.ha
-index af49080e..3dde7963 100644
---- a/time/chrono/+freebsd.ha
-+++ b/time/chrono/+freebsd.ha
-@@ -2,8 +2,8 @@
- // (c) Hare authors <https://harelang.org>
-
- def LOCALTIME_PATH: str = "/etc/localtime";
--def TZDB_PATH: str = "/usr/share/zoneinfo/";
-+def TZDB_PATH: str = "@tzdata@/share/zoneinfo/";
-
- // The filepath of the system's "leap-seconds.list" file, which contains UTC/TAI
- // leap second data.
--export def UTC_LEAPSECS_PATH: str = "/var/db/ntpd.leap-seconds.list";
-+export def UTC_LEAPSECS_PATH: str = "@tzdata@/share/zoneinfo/leap-seconds.list";
-diff --git a/time/chrono/+linux.ha b/time/chrono/+linux.ha
-index 2756fd6f..1ea22385 100644
---- a/time/chrono/+linux.ha
-+++ b/time/chrono/+linux.ha
-@@ -2,8 +2,8 @@
- // (c) Hare authors <https://harelang.org>
-
- def LOCALTIME_PATH: str = "/etc/localtime";
--def TZDB_PATH: str = "/usr/share/zoneinfo/";
-+def TZDB_PATH: str = "@tzdata@/share/zoneinfo/";
-
- // The filepath of the system's "leap-seconds.list" file, which contains UTC/TAI
- // leap second data.
--export def UTC_LEAPSECS_PATH: str = "/usr/share/zoneinfo/leap-seconds.list";
-+export def UTC_LEAPSECS_PATH: str = "@tzdata@/share/zoneinfo/leap-seconds.list";
-diff --git a/time/chrono/+openbsd.ha b/time/chrono/+openbsd.ha
-index 2756fd6f..1ea22385 100644
---- a/time/chrono/+openbsd.ha
-+++ b/time/chrono/+openbsd.ha
-@@ -2,8 +2,8 @@
- // (c) Hare authors <https://harelang.org>
-
- def LOCALTIME_PATH: str = "/etc/localtime";
--def TZDB_PATH: str = "/usr/share/zoneinfo/";
-+def TZDB_PATH: str = "@tzdata@/share/zoneinfo/";
-
- // The filepath of the system's "leap-seconds.list" file, which contains UTC/TAI
- // leap second data.
--export def UTC_LEAPSECS_PATH: str = "/usr/share/zoneinfo/leap-seconds.list";
-+export def UTC_LEAPSECS_PATH: str = "@tzdata@/share/zoneinfo/leap-seconds.list";
diff --git a/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch b/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch
deleted file mode 100644
index 0e921477766e..000000000000
--- a/pkgs/by-name/ha/hare/002-dont-build-haredoc.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 2482be1f..9d58bc81 100644
---- a/Makefile
-+++ b/Makefile
-@@ -5,7 +5,7 @@ all:
- include config.mk
- include makefiles/$(PLATFORM).$(ARCH).mk
- 
--all: $(BINOUT)/hare $(BINOUT)/haredoc docs
-+all: $(BINOUT)/hare docs
- 
- HARE_DEFINES = \
- 	-D PLATFORM:str='"$(PLATFORM)"' \
-@@ -79,11 +79,10 @@ docs: \
- 	docs/haredoc.1 \
- 	docs/hare-run.1 \
- 	docs/hare-test.1 \
--	docs/haredoc.5 \
- 	docs/hare-module.5
- 
--MAN1 = hare hare-build hare-cache hare-deps haredoc hare-run hare-test
--MAN5 = haredoc hare-module
-+MAN1 = hare hare-build hare-cache hare-deps hare-run hare-test
-+MAN5 = hare-module
- 
- bootstrap:
- 	@BINOUT=$(BINOUT) ./scripts/genbootstrap
-@@ -104,7 +103,6 @@ install-cmd:
- 		'$(DESTDIR)$(BINDIR)' '$(DESTDIR)$(MANDIR)/man1' \
- 		'$(DESTDIR)$(BINDIR)' '$(DESTDIR)$(MANDIR)/man5'
- 	install -m755 '$(BINOUT)/hare' '$(DESTDIR)$(BINDIR)/hare'
--	install -m755 '$(BINOUT)/haredoc' '$(DESTDIR)$(BINDIR)/haredoc'
- 	for i in $(MAN1); do install -m644 docs/$$i.1 '$(DESTDIR)$(MANDIR)'/man1/$$i.1; done
- 	for i in $(MAN5); do install -m644 docs/$$i.5 '$(DESTDIR)$(MANDIR)'/man5/$$i.5; done
- 
-@@ -115,7 +113,6 @@ install-mods:
- 
- uninstall:
- 	rm -- '$(DESTDIR)$(BINDIR)/hare'
--	rm -- '$(DESTDIR)$(BINDIR)/haredoc'
- 	for i in $(MAN1); do rm -- '$(DESTDIR)$(MANDIR)'/man1/$$i.1; done
- 	for i in $(MAN5); do rm -- '$(DESTDIR)$(MANDIR)'/man5/$$i.5; done
- 	rm -r -- '$(DESTDIR)$(STDLIB)'
diff --git a/pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch b/pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch
deleted file mode 100644
index 90ba1f77707c..000000000000
--- a/pkgs/by-name/ha/hare/003-hardcode-qbe-and-harec.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/cmd/hare/build.ha b/cmd/hare/build.ha
-index ce19af9e..8631b325 100644
---- a/cmd/hare/build.ha
-+++ b/cmd/hare/build.ha
-@@ -36,7 +36,7 @@ fn build(name: str, cmd: *getopt::command) (void | error) = {
- 		case let ncpu: size =>
- 			yield ncpu;
- 		},
--		version = build::get_version(os::tryenv("HAREC", "harec"))?,
-+		version = build::get_version(os::tryenv("HAREC", "@harec_bin@"))?,
- 		arch = arch,
- 		platform = build::get_platform(os::sysname())?,
- 		...
-@@ -143,8 +143,8 @@ fn build(name: str, cmd: *getopt::command) (void | error) = {
- 	set_arch_tags(&ctx.ctx.tags, arch);
- 
- 	ctx.cmds = ["",
--		os::tryenv("HAREC", "harec"),
--		os::tryenv("QBE", "qbe"),
-+		os::tryenv("HAREC", "@harec_bin@"),
-+		os::tryenv("QBE", "@qbe_bin@"),
- 		os::tryenv("AS", arch.as_cmd),
- 		os::tryenv("LD", arch.ld_cmd),
- 	];
diff --git a/pkgs/by-name/ha/hare/004-use-mailcap-for-mimetypes.patch b/pkgs/by-name/ha/hare/004-use-mailcap-for-mimetypes.patch
deleted file mode 100644
index 2be82779768f..000000000000
--- a/pkgs/by-name/ha/hare/004-use-mailcap-for-mimetypes.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/mime/+freebsd.ha b/mime/+freebsd.ha
-index e536d9bd..022f18c4 100644
---- a/mime/+freebsd.ha
-+++ b/mime/+freebsd.ha
-@@ -2,4 +2,4 @@
- // (c) Hare authors <https://harelang.org>
- 
- // Path to the system MIME database.
--export def SYSTEM_DB: str = "/etc/mime.types";
-+export def SYSTEM_DB: str = "@mailcap@/etc/mime.types";
-diff --git a/mime/+linux.ha b/mime/+linux.ha
-index e536d9bd..022f18c4 100644
---- a/mime/+linux.ha
-+++ b/mime/+linux.ha
-@@ -2,4 +2,4 @@
- // (c) Hare authors <https://harelang.org>
- 
- // Path to the system MIME database.
--export def SYSTEM_DB: str = "/etc/mime.types";
-+export def SYSTEM_DB: str = "@mailcap@/etc/mime.types";
-diff --git a/mime/+openbsd.ha b/mime/+openbsd.ha
-index 611b2dce..022f18c4 100644
---- a/mime/+openbsd.ha
-+++ b/mime/+openbsd.ha
-@@ -2,4 +2,4 @@
- // (c) Hare authors <https://harelang.org>
- 
- // Path to the system MIME database.
--export def SYSTEM_DB: str = "/usr/share/misc/mime.types";
-+export def SYSTEM_DB: str = "@mailcap@/etc/mime.types";
diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index 406e7b72065c..70fe5407c9c1 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -75,7 +75,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "hare";
-  version = "0.24.2";
+  version = "0.26.0";
 
   outputs = [
     "out"
@@ -86,28 +86,24 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "~sircmpwn";
     repo = "hare";
     rev = finalAttrs.version;
-    hash = "sha256-61lckI0F+Ez5LR/8g6ftS0W7Q/+EU/1flTDFleBg6pc=";
+    hash = "sha256-3NrhnbAR0VIyr7JkAsY8NIkW8AelPSphzIYu8QMgXsU=";
   };
 
   patches = [
-    # Replace FHS paths with nix store
-    (replaceVars ./001-tzdata.patch {
-      inherit tzdata;
-    })
-    # Don't build haredoc since it uses the build `hare` bin, which breaks
-    # cross-compilation.
-    ./002-dont-build-haredoc.patch
-    # Hardcode harec and qbe.
-    (replaceVars ./003-hardcode-qbe-and-harec.patch {
-      harec_bin = lib.getExe harec;
-      qbe_bin = lib.getExe qbe;
-    })
-    # Use mailcap `/etc/mime.types` for Hare's mime module
-    (replaceVars ./004-use-mailcap-for-mimetypes.patch {
-      inherit mailcap;
-    })
+    ./0001-disable-haredoc.patch
   ];
 
+  preConfigure = ''
+    zoneinfoFiles=$(grep -lr --exclude-dir=.builds '/usr/share/zoneinfo' | tr '\n' ' ');
+    echo "DBG: $zoneinfoFiles"
+    substituteInPlace $zoneinfoFiles --replace-fail  '/usr/share/zoneinfo' '${tzdata}/share/zoneinfo'
+
+    mimetypeFiles=$(grep -lr --exclude-dir=.builds '/etc/mime.types' | tr '\n' ' ');
+    substituteInPlace $mimetypeFiles --replace-fail '/etc/mime.types' '${mailcap}/etc/mime.types'
+
+    substituteInPlace ./cmd/hare/build.ha --replace-fail '"harec"' '"${harec}/bin/harec"' --replace-fail '"qbe"' '"${qbe}/bin/qbe"'
+  '';
+
   nativeBuildInputs = [
     harec
     qbe
