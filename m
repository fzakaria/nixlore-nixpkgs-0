From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] unzip: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:06 +0000
Message-ID: <447520.patch.c25e61a31133@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/c25e61a311339ecdaa8e83952a0f04c2ea38b4e9
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unzip/fix-cygwin-build.patch | 26 ++++++++++++++++++++
 pkgs/by-name/un/unzip/package.nix            |  6 +++--
 2 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/un/unzip/fix-cygwin-build.patch

diff --git a/pkgs/by-name/un/unzip/fix-cygwin-build.patch b/pkgs/by-name/un/unzip/fix-cygwin-build.patch
new file mode 100644
index 000000000000..e53ba1942823
--- /dev/null
+++ b/pkgs/by-name/un/unzip/fix-cygwin-build.patch
@@ -0,0 +1,26 @@
+diff --git a/unix/unxcfg.h b/unix/unxcfg.h
+index bcdfe16..0e00744 100644
+--- a/unix/unxcfg.h
++++ b/unix/unxcfg.h
+@@ -107,6 +107,8 @@ typedef struct stat z_stat;
+ #  ifndef timezone
+ #    define timezone _timezone
+ #  endif
++#  include <utime.h>
++#  define GOT_UTIMBUF
+ #endif
+ 
+ #ifdef BSD
+diff --git a/unix/Makefile b/unix/Makefile
+index a0a6270..51f243d 100644
+--- a/unix/Makefile
++++ b/unix/Makefile
+@@ -125,7 +125,7 @@ prefix = /usr/local
+ BINDIR = $(prefix)/bin#			where to install executables
+ MANDIR = $(prefix)/man/man$(manext)#	where to install man pages
+ INSTALLEDBIN = $(BINDIR)/funzip$E $(BINDIR)/unzip$E $(BINDIR)/unzipsfx$E \
+-	$(BINDIR)/zipgrep$E $(BINDIR)/zipinfo$E
++	$(BINDIR)/zipgrep $(BINDIR)/zipinfo$E
+ INSTALLEDMAN = $(MANDIR)/funzip.$(manext) $(MANDIR)/unzip.$(manext) \
+ 	$(MANDIR)/unzipsfx.$(manext) $(MANDIR)/zipgrep.$(manext) \
+ 	$(MANDIR)/zipinfo.$(manext)
diff --git a/pkgs/by-name/un/unzip/package.nix b/pkgs/by-name/un/unzip/package.nix
index efe3226d6cdd..c6fd0b33ee42 100644
--- a/pkgs/by-name/un/unzip/package.nix
+++ b/pkgs/by-name/un/unzip/package.nix
@@ -67,7 +67,8 @@ stdenv.mkDerivation rec {
     url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/app-arch/unzip/files/unzip-6.0-natspec.patch?id=56bd759df1d0c750a065b8c845e93d5dfa6b549d";
     name = "unzip-6.0-natspec.patch";
     sha256 = "67ab260ae6adf8e7c5eda2d1d7846929b43562943ec4aff629bd7018954058b1";
-  });
+  })
+  ++ lib.optional stdenv.hostPlatform.isCygwin ./fix-cygwin-build.patch;
 
   # gcc-15 uses c23 standard, which removed non-prototype function declarations.
   postPatch = ''
@@ -96,7 +97,8 @@ stdenv.mkDerivation rec {
 
   installFlags = [
     "prefix=${placeholder "out"}"
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isCygwin "E=.exe";
 
   setupHook = ./setup-hook.sh;
 
