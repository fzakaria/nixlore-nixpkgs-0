From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/82] rPackages.FLAMES: update patch
Date: Fri, 31 Oct 2025 23:05:44 +0000
Message-ID: <457385.patch.36e7e1c00cc0@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/36e7e1c00cc07927a199c5f336003c3860a86a2b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Original file changed
- Removed the target that includes the /usr/bin/strip
- This is OK, because nix should strip anyway
---
 .../r-modules/patches/FLAMES.patch            | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/r-modules/patches/FLAMES.patch b/pkgs/development/r-modules/patches/FLAMES.patch
index 334ea5156f9a..38325464b179 100644
--- a/pkgs/development/r-modules/patches/FLAMES.patch
+++ b/pkgs/development/r-modules/patches/FLAMES.patch
@@ -1,17 +1,13 @@
 diff --git a/src/Makevars b/src/Makevars
-index 4f3fa42ce752..e48e45561292 100755
+index ce72c93..b52a2c6 100755
 --- a/src/Makevars
 +++ b/src/Makevars
-@@ -24,12 +24,6 @@ FILES = $(CFILES) $(CPPFILES)
- SOURCES = $(FILES)
- OBJECTS = $(CPPFILES:.cpp=.o) $(CFILES:.c=.o)
+@@ -42,7 +42,7 @@ RUST_OK := $(shell [ "$(RUST_VERSION)" != "" ] && \
+                    [ "$$(printf '%s\n' 1.77.0 $(RUST_VERSION) | sort -V | head -n1)" = "1.77.0" ] && echo "yes" || echo "no")
  
--strippedLib: $(SHLIB)
--	if test -e "/usr/bin/strip" & test -e "/bin/uname" & [[ `uname` == "Linux" ]] ; then /usr/bin/strip --strip-debug $(SHLIB); fi
--clean:
--	rm $(OBJECTS)
--.phony: strippedLib clean
--
- RHTSLIB_LIBS=$(shell "${R_HOME}/bin${R_ARCH_BIN}/Rscript" -e \
-     'Rhtslib::pkgconfig("PKG_LIBS")')
- RHTSLIB_CPPFLAGS=$(shell "${R_HOME}/bin${R_ARCH_BIN}/Rscript" -e \
+ # Targets
+-all: strippedLib ../inst/bin/minimap2 ../inst/bin/oarfish
++all: ../inst/bin/minimap2 ../inst/bin/oarfish
+ 
+ strippedLib: $(SHLIB)
+ 	if test -e "/usr/bin/strip" & test -e "/bin/uname" & [[ `uname` == "Linux" ]] ; then /usr/bin/strip --strip-debug $(SHLIB); fi
