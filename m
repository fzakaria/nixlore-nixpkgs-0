From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/32] swftools: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:14 +0000
Message-ID: <483842.patch.777f5590d305@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/777f5590d305c71bf9008d31c12733a4e785c87b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/sw/swftools/package.nix     | 50 ++++++++++++++++++++++++
 pkgs/by-name/sw/swftools/swftools.patch  | 17 ++++++++
 pkgs/tools/video/swftools/default.nix    | 50 ------------------------
 pkgs/tools/video/swftools/swftools.patch | 17 --------
 pkgs/top-level/all-packages.nix          |  4 --
 5 files changed, 67 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/sw/swftools/package.nix
 create mode 100644 pkgs/by-name/sw/swftools/swftools.patch
 delete mode 100644 pkgs/tools/video/swftools/default.nix
 delete mode 100644 pkgs/tools/video/swftools/swftools.patch

diff --git a/pkgs/by-name/sw/swftools/package.nix b/pkgs/by-name/sw/swftools/package.nix
new file mode 100644
index 000000000000..4f9b6a76d073
--- /dev/null
+++ b/pkgs/by-name/sw/swftools/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  freetype,
+  libjpeg,
+  zlib,
+}:
+
+gccStdenv.mkDerivation rec {
+  pname = "swftools";
+  version = "0.9.2";
+
+  src = fetchurl {
+    url = "http://www.swftools.org/${pname}-${version}.tar.gz";
+    sha256 = "1w81dyi81019a6jmnm5z7fzarswng27lg1d4k4d5llxzqszr2s5z";
+  };
+
+  patches = [ ./swftools.patch ];
+
+  buildInputs = [
+    freetype
+    libjpeg
+    zlib
+  ];
+
+  meta = {
+    description = "Collection of SWF manipulation and creation utilities";
+    homepage = "http://www.swftools.org/about.html";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.koral ];
+    platforms = lib.platforms.unix;
+    knownVulnerabilities = [
+      "CVE-2017-10976"
+      "CVE-2017-11096"
+      "CVE-2017-11097"
+      "CVE-2017-11098"
+      "CVE-2017-11099"
+      "CVE-2017-11100"
+      "CVE-2017-11101"
+      "CVE-2017-16711"
+      "CVE-2017-16793"
+      "CVE-2017-16794"
+      "CVE-2017-16796"
+      "CVE-2017-16797"
+      "CVE-2017-16868"
+      "CVE-2017-16890"
+    ];
+  };
+}
diff --git a/pkgs/by-name/sw/swftools/swftools.patch b/pkgs/by-name/sw/swftools/swftools.patch
new file mode 100644
index 000000000000..c7eb89f9b3e0
--- /dev/null
+++ b/pkgs/by-name/sw/swftools/swftools.patch
@@ -0,0 +1,17 @@
+--- a/swfs/Makefile.in.orig
++++ b/swfs/Makefile.in
+@@ -41,10 +41,10 @@ install:
+ 	$(INSTALL_DATA) ./PreLoaderTemplate.swf $(pkgdatadir)/swfs/PreLoaderTemplate.swf
+ 	$(INSTALL_DATA) ./tessel_loader.swf $(pkgdatadir)/swfs/tessel_loader.swf
+ 	$(INSTALL_DATA) ./swft_loader.swf $(pkgdatadir)/swfs/swft_loader.swf
+-	rm -f $(pkgdatadir)/swfs/default_viewer.swf -o -L $(pkgdatadir)/swfs/default_viewer.swf
+-	$(LN_S) $(pkgdatadir)/swfs/simple_viewer.swf $(pkgdatadir)/swfs/default_viewer.swf
+-	rm -f $(pkgdatadir)/swfs/default_loader.swf -o -L $(pkgdatadir)/swfs/default_loader.swf
+-	$(LN_S) $(pkgdatadir)/swfs/tessel_loader.swf $(pkgdatadir)/swfs/default_loader.swf
++	rm -f $(pkgdatadir)/swfs/default_viewer.swf # -o -L $(pkgdatadir)/swfs/default_viewer.swf
++	$(LN_S) $(pkgdatadir)/swfs/simple_viewer.swf $(pkgdatadir)/swfs/default_viewer.swf
++	rm -f $(pkgdatadir)/swfs/default_loader.swf # -o -L $(pkgdatadir)/swfs/default_loader.swf
++	$(LN_S) $(pkgdatadir)/swfs/tessel_loader.swf $(pkgdatadir)/swfs/default_loader.swf
+ 		
+ uninstall:
+ 	$(UNINSTALL_DATA) $(pkgdatadir)/swfs/simple_viewer.swf
diff --git a/pkgs/tools/video/swftools/default.nix b/pkgs/tools/video/swftools/default.nix
deleted file mode 100644
index 60ab7234fa84..000000000000
--- a/pkgs/tools/video/swftools/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  freetype,
-  libjpeg,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "swftools";
-  version = "0.9.2";
-
-  src = fetchurl {
-    url = "http://www.swftools.org/${pname}-${version}.tar.gz";
-    sha256 = "1w81dyi81019a6jmnm5z7fzarswng27lg1d4k4d5llxzqszr2s5z";
-  };
-
-  patches = [ ./swftools.patch ];
-
-  buildInputs = [
-    freetype
-    libjpeg
-    zlib
-  ];
-
-  meta = {
-    description = "Collection of SWF manipulation and creation utilities";
-    homepage = "http://www.swftools.org/about.html";
-    license = lib.licenses.gpl2Only;
-    maintainers = [ lib.maintainers.koral ];
-    platforms = lib.platforms.unix;
-    knownVulnerabilities = [
-      "CVE-2017-10976"
-      "CVE-2017-11096"
-      "CVE-2017-11097"
-      "CVE-2017-11098"
-      "CVE-2017-11099"
-      "CVE-2017-11100"
-      "CVE-2017-11101"
-      "CVE-2017-16711"
-      "CVE-2017-16793"
-      "CVE-2017-16794"
-      "CVE-2017-16796"
-      "CVE-2017-16797"
-      "CVE-2017-16868"
-      "CVE-2017-16890"
-    ];
-  };
-}
diff --git a/pkgs/tools/video/swftools/swftools.patch b/pkgs/tools/video/swftools/swftools.patch
deleted file mode 100644
index c7eb89f9b3e0..000000000000
--- a/pkgs/tools/video/swftools/swftools.patch
+++ /dev/null
@@ -1,17 +0,0 @@
---- a/swfs/Makefile.in.orig
-+++ b/swfs/Makefile.in
-@@ -41,10 +41,10 @@ install:
- 	$(INSTALL_DATA) ./PreLoaderTemplate.swf $(pkgdatadir)/swfs/PreLoaderTemplate.swf
- 	$(INSTALL_DATA) ./tessel_loader.swf $(pkgdatadir)/swfs/tessel_loader.swf
- 	$(INSTALL_DATA) ./swft_loader.swf $(pkgdatadir)/swfs/swft_loader.swf
--	rm -f $(pkgdatadir)/swfs/default_viewer.swf -o -L $(pkgdatadir)/swfs/default_viewer.swf
--	$(LN_S) $(pkgdatadir)/swfs/simple_viewer.swf $(pkgdatadir)/swfs/default_viewer.swf
--	rm -f $(pkgdatadir)/swfs/default_loader.swf -o -L $(pkgdatadir)/swfs/default_loader.swf
--	$(LN_S) $(pkgdatadir)/swfs/tessel_loader.swf $(pkgdatadir)/swfs/default_loader.swf
-+	rm -f $(pkgdatadir)/swfs/default_viewer.swf # -o -L $(pkgdatadir)/swfs/default_viewer.swf
-+	$(LN_S) $(pkgdatadir)/swfs/simple_viewer.swf $(pkgdatadir)/swfs/default_viewer.swf
-+	rm -f $(pkgdatadir)/swfs/default_loader.swf # -o -L $(pkgdatadir)/swfs/default_loader.swf
-+	$(LN_S) $(pkgdatadir)/swfs/tessel_loader.swf $(pkgdatadir)/swfs/default_loader.swf
- 		
- uninstall:
- 	$(UNINSTALL_DATA) $(pkgdatadir)/swfs/simple_viewer.swf
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a5ab01cdb65..703108f292c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6259,10 +6259,6 @@ with pkgs;
     stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
   };
 
-  swftools = callPackage ../tools/video/swftools {
-    stdenv = gccStdenv;
-  };
-
   teensyduino = arduino-core.override {
     withGui = true;
     withTeensyduino = true;
