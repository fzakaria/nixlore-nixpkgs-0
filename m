From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] hspell: move to pkgs/by-name
Date: Sat, 17 Jan 2026 00:06:21 +0000
Message-ID: <480855.patch.ddeb59cfb615@nixpkgs.nixlore.dev>
In-Reply-To: <480855@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855/commits/ddeb59cfb6156b1566badd85e735296bf4362c5c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/hs/hspell/package.nix            | 58 +++++++++++++++++++
 .../hspell/remove-shared-library-checks.patch | 12 ++++
 pkgs/development/libraries/hspell/default.nix | 58 -------------------
 .../hspell/remove-shared-library-checks.patch | 12 ----
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/hs/hspell/package.nix
 create mode 100644 pkgs/by-name/hs/hspell/remove-shared-library-checks.patch
 delete mode 100644 pkgs/development/libraries/hspell/default.nix
 delete mode 100644 pkgs/development/libraries/hspell/remove-shared-library-checks.patch

diff --git a/pkgs/by-name/hs/hspell/package.nix b/pkgs/by-name/hs/hspell/package.nix
new file mode 100644
index 000000000000..d63620734862
--- /dev/null
+++ b/pkgs/by-name/hs/hspell/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  zlib,
+  buildPackages,
+}:
+
+stdenv.mkDerivation rec {
+  name = "${passthru.pname}-${passthru.version}";
+
+  passthru = {
+    pname = "hspell";
+    version = "1.4";
+  };
+
+  env.PERL_USE_UNSAFE_INC = "1";
+
+  src = fetchurl {
+    url = "${meta.homepage}${name}.tar.gz";
+    hash = "sha256-cxD11YdA0h1tIVwReWWGAu99qXqBa8FJfIdkvpeqvqM=";
+  };
+
+  patches = [ ./remove-shared-library-checks.patch ];
+  postPatch = "patchShebangs .";
+  preBuild = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    make CC='${buildPackages.stdenv.cc}/bin/cc -I${lib.getDev buildPackages.zlib}/include -L${buildPackages.zlib}/lib' find_sizes
+    mv find_sizes find_sizes_build
+    make clean
+
+    substituteInPlace Makefile --replace "./find_sizes" "./find_sizes_build"
+    substituteInPlace Makefile --replace "ar cr" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar cr"
+    substituteInPlace Makefile --replace "ranlib" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib"
+    substituteInPlace Makefile --replace "STRIP=strip" "STRIP=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip"
+  '';
+  postInstall = ''
+    patchShebangs --update $out/bin/multispell
+  '';
+  nativeBuildInputs = [
+    perl
+    zlib
+  ];
+  buildInputs = [
+    perl
+    zlib
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Hebrew spell checker";
+    homepage = "http://hspell.ivrix.org.il/";
+    platforms = lib.platforms.all;
+    license = lib.licenses.gpl2;
+  };
+}
diff --git a/pkgs/by-name/hs/hspell/remove-shared-library-checks.patch b/pkgs/by-name/hs/hspell/remove-shared-library-checks.patch
new file mode 100644
index 000000000000..b1f2fbe37147
--- /dev/null
+++ b/pkgs/by-name/hs/hspell/remove-shared-library-checks.patch
@@ -0,0 +1,12 @@
+--- a/Makefile.in	2017-06-22 22:32:50.000000000 +0100
++++ a/Makefile.in.patched	2024-01-20 21:41:59.135013186 +0000
+@@ -142,9 +142,6 @@
+ 	test -d $(DESTDIR)$(INCLUDEDIR) || mkdir -m 755 -p $(DESTDIR)$(INCLUDEDIR)
+ 	cp hspell.h linginfo.h $(DESTDIR)$(INCLUDEDIR)/
+ 	chmod 644 $(DESTDIR)$(INCLUDEDIR)/hspell.h $(DESTDIR)$(INCLUDEDIR)/linginfo.h
+-	test -f libhspell.so.0 && cp libhspell.so.0 $(DESTDIR)$(LIBDIR)/
+-	test -f libhspell.so.0 && chmod 755 $(DESTDIR)$(LIBDIR)/libhspell.so.0
+-	test -f libhspell.so.0 && ln -sf libhspell.so.0 $(DESTDIR)$(LIBDIR)/libhspell.so
+ 
+ 
+ ################################################
diff --git a/pkgs/development/libraries/hspell/default.nix b/pkgs/development/libraries/hspell/default.nix
deleted file mode 100644
index d63620734862..000000000000
--- a/pkgs/development/libraries/hspell/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  perl,
-  zlib,
-  buildPackages,
-}:
-
-stdenv.mkDerivation rec {
-  name = "${passthru.pname}-${passthru.version}";
-
-  passthru = {
-    pname = "hspell";
-    version = "1.4";
-  };
-
-  env.PERL_USE_UNSAFE_INC = "1";
-
-  src = fetchurl {
-    url = "${meta.homepage}${name}.tar.gz";
-    hash = "sha256-cxD11YdA0h1tIVwReWWGAu99qXqBa8FJfIdkvpeqvqM=";
-  };
-
-  patches = [ ./remove-shared-library-checks.patch ];
-  postPatch = "patchShebangs .";
-  preBuild = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    make CC='${buildPackages.stdenv.cc}/bin/cc -I${lib.getDev buildPackages.zlib}/include -L${buildPackages.zlib}/lib' find_sizes
-    mv find_sizes find_sizes_build
-    make clean
-
-    substituteInPlace Makefile --replace "./find_sizes" "./find_sizes_build"
-    substituteInPlace Makefile --replace "ar cr" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar cr"
-    substituteInPlace Makefile --replace "ranlib" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib"
-    substituteInPlace Makefile --replace "STRIP=strip" "STRIP=${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip"
-  '';
-  postInstall = ''
-    patchShebangs --update $out/bin/multispell
-  '';
-  nativeBuildInputs = [
-    perl
-    zlib
-  ];
-  buildInputs = [
-    perl
-    zlib
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Hebrew spell checker";
-    homepage = "http://hspell.ivrix.org.il/";
-    platforms = lib.platforms.all;
-    license = lib.licenses.gpl2;
-  };
-}
diff --git a/pkgs/development/libraries/hspell/remove-shared-library-checks.patch b/pkgs/development/libraries/hspell/remove-shared-library-checks.patch
deleted file mode 100644
index b1f2fbe37147..000000000000
--- a/pkgs/development/libraries/hspell/remove-shared-library-checks.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/Makefile.in	2017-06-22 22:32:50.000000000 +0100
-+++ a/Makefile.in.patched	2024-01-20 21:41:59.135013186 +0000
-@@ -142,9 +142,6 @@
- 	test -d $(DESTDIR)$(INCLUDEDIR) || mkdir -m 755 -p $(DESTDIR)$(INCLUDEDIR)
- 	cp hspell.h linginfo.h $(DESTDIR)$(INCLUDEDIR)/
- 	chmod 644 $(DESTDIR)$(INCLUDEDIR)/hspell.h $(DESTDIR)$(INCLUDEDIR)/linginfo.h
--	test -f libhspell.so.0 && cp libhspell.so.0 $(DESTDIR)$(LIBDIR)/
--	test -f libhspell.so.0 && chmod 755 $(DESTDIR)$(LIBDIR)/libhspell.so.0
--	test -f libhspell.so.0 && ln -sf libhspell.so.0 $(DESTDIR)$(LIBDIR)/libhspell.so
- 
- 
- ################################################
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbfe1d0f2057..c8f51059df05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7027,8 +7027,6 @@ with pkgs;
 
   highfive-mpi = highfive.override { hdf5 = hdf5-mpi; };
 
-  hspell = callPackage ../development/libraries/hspell { };
-
   hspellDicts = callPackage ../development/libraries/hspell/dicts.nix { };
 
   hunspellDicts = recurseIntoAttrs (callPackages ../by-name/hu/hunspell/dictionaries.nix { });
