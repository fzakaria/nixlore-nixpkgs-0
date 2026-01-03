From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qoi: add patch with installation target
Date: Sat, 03 Jan 2026 11:39:45 +0000
Message-ID: <476559.patch.34d2011c68d6@nixpkgs.nixlore.dev>
In-Reply-To: <476559@nixpkgs.nixlore.dev>
References: <476559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476559/commits/34d2011c68d6bae71188873943f3ecc758410b9b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 .../add-install-target-and-pc-module.patch    | 65 +++++++++++++++++++
 pkgs/by-name/qo/qoi/package.nix               | 22 +++----
 2 files changed, 74 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/qo/qoi/add-install-target-and-pc-module.patch

diff --git a/pkgs/by-name/qo/qoi/add-install-target-and-pc-module.patch b/pkgs/by-name/qo/qoi/add-install-target-and-pc-module.patch
new file mode 100644
index 000000000000..f910080d3074
--- /dev/null
+++ b/pkgs/by-name/qo/qoi/add-install-target-and-pc-module.patch
@@ -0,0 +1,65 @@
+diff --git a/.gitignore b/.gitignore
+index 9234e61..f137e88 100644
+--- a/.gitignore
++++ b/.gitignore
+@@ -3,3 +3,4 @@ stb_image.h
+ stb_image_write.h
+ qoibench
+ qoiconv
++qoi.pc
+diff --git a/Makefile b/Makefile
+index fb4b4d8..4660180 100644
+--- a/Makefile
++++ b/Makefile
+@@ -7,6 +7,11 @@ LFLAGS_CONV ?= $(LDFLAGS)
+ TARGET_BENCH ?= qoibench
+ TARGET_CONV ?= qoiconv
+ 
++PREFIX ?= /usr/local
++BINDIR ?= $(PREFIX)/bin
++INCLUDEDIR ?= $(PREFIX)/include
++LIBDIR ?= $(PREFIX)/lib
++
+ all: $(TARGET_BENCH) $(TARGET_CONV)
+ 
+ bench: $(TARGET_BENCH)
+@@ -17,6 +22,24 @@ conv: $(TARGET_CONV)
+ $(TARGET_CONV):$(TARGET_CONV).c qoi.h
+ 	$(CC) $(CFLAGS_CONV) $(CFLAGS) $(TARGET_CONV).c -o $(TARGET_CONV) $(LFLAGS_CONV)
+ 
++qoi.pc: qoi.pc.in
++	sed < qoi.pc.in > qoi.pc \
++		-e 's|@PREFIX@|$(PREFIX)|g' \
++		-e 's|@INCLUDEDIR@|$(INCLUDEDIR:$(PREFIX)%=$${prefix}%)|g'
++
++.PHONY: install
++install: install-tools install-header
++
++.PHONY: install-tools
++install-tools: all
++	install -Dm 755 $(TARGET_CONV) $(DESTDIR)$(BINDIR)/$(TARGET_CONV)
++	install -Dm 755 $(TARGET_BENCH) $(DESTDIR)$(BINDIR)/$(TARGET_BENCH)
++
++.PHONY: install-header
++install-header: qoi.h qoi.pc
++	install -Dm 644 qoi.h $(DESTDIR)$(INCLUDEDIR)/qoi.h
++	install -Dm 644 qoi.pc $(DESTDIR)$(LIBDIR)/pkgconfig/qoi.pc
++
+ .PHONY: clean
+ clean:
+ 	$(RM) $(TARGET_BENCH) $(TARGET_CONV)
+diff --git a/qoi.pc.in b/qoi.pc.in
+new file mode 100755
+index 0000000..dd83a36
+--- /dev/null
++++ b/qoi.pc.in
+@@ -0,0 +1,9 @@
++prefix=@PREFIX@
++includedir=@INCLUDEDIR@
++
++Name: qoi
++Description: The "Quite OK Image Format" for fast, lossless image compression
++Version: 0
++URL: https://qoiformat.org/
++License: MIT
++Cflags: -I${includedir}
diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index 8d28b7406898..e74596ae7a7d 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-E1hMtjMuDS2zma2s5hlHby/sroRGhtyZm9gLQ+VztsM=";
   };
 
+  patches = [
+    # https://github.com/phoboslab/qoi/pull/322
+    ./add-install-target-and-pc-module.patch
+  ];
+
   outputs = [
     "out"
     "dev"
@@ -27,22 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libpng ];
 
-  installPhase = ''
-    runHook preInstall
-
-    # Conversion utility for images->qoi. Not usually needed for development.
-    mkdir -p ${placeholder "out"}/bin
-    install qoiconv ${placeholder "out"}/bin
-
-    # The actual single-header implementation. Nothing to compile, just install.
-    mkdir -p ${placeholder "dev"}/include/
-    install qoi.h ${placeholder "dev"}/include
-
-    runHook postInstall
-  '';
+  # Don't bloat the header-only output with binaries
+  propagatedBuildOutputs = [ ];
 
   makeFlags = [
     "CFLAGS=-I${lib.getDev stb}/include/stb"
+    "PREFIX=${placeholder "dev"}"
+    "BINDIR=${placeholder "out"}/bin"
   ];
 
   meta = {
