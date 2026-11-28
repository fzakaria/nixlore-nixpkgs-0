From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libwpd_08: migrate to by-name
Date: Sat, 28 Nov 2026 15:13:19 +0000
Message-ID: <594602.patch.eaafc4cc617e@nixpkgs.nixlore.dev>
In-Reply-To: <594602@nixpkgs.nixlore.dev>
References: <594602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594602/commits/eaafc4cc617eae72fd2fbb165fd7bc8ef1994053
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwpd_08/gcc-0.8.patch       | 13 ++++++
 pkgs/by-name/li/libwpd_08/package.nix         | 43 +++++++++++++++++++
 pkgs/development/libraries/libwpd/0.8.nix     | 43 -------------------
 .../libraries/libwpd/gcc-0.8.patch            | 13 ------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 56 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/li/libwpd_08/gcc-0.8.patch
 create mode 100644 pkgs/by-name/li/libwpd_08/package.nix
 delete mode 100644 pkgs/development/libraries/libwpd/0.8.nix
 delete mode 100644 pkgs/development/libraries/libwpd/gcc-0.8.patch

diff --git a/pkgs/by-name/li/libwpd_08/gcc-0.8.patch b/pkgs/by-name/li/libwpd_08/gcc-0.8.patch
new file mode 100644
index 000000000000..05eb3293ed7c
--- /dev/null
+++ b/pkgs/by-name/li/libwpd_08/gcc-0.8.patch
@@ -0,0 +1,13 @@
+diff --git a/src/lib/WPXTable.h b/src/lib/WPXTable.h
+index 6d1e921..0234ad7 100644
+--- a/src/lib/WPXTable.h
++++ b/src/lib/WPXTable.h
+@@ -76,7 +76,7 @@ public:
+ 	WPXTableList & operator=(const WPXTableList & tableList);
+ 	virtual ~WPXTableList();
+ 
+-	WPXTable * operator[](size_t i) { return (*m_tableList)[i]; }
++	WPXTable * operator[](std::size_t i) { return (*m_tableList)[i]; }
+ 	void add(WPXTable *table) { m_tableList->push_back(table); }
+ 
+ private:
diff --git a/pkgs/by-name/li/libwpd_08/package.nix b/pkgs/by-name/li/libwpd_08/package.nix
new file mode 100644
index 000000000000..cc72a6077fca
--- /dev/null
+++ b/pkgs/by-name/li/libwpd_08/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  glib,
+  libgsf,
+  libxml2,
+  bzip2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libwpd";
+  version = "0.8.14";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/libwpd/libwpd-${version}.tar.gz";
+    hash = "sha256-AXRPpjetFqj/rvsap7m0KlbpLwoqGHU/ZyCoWqKJ1Os=";
+  };
+
+  patches = [ ./gcc-0.8.patch ];
+
+  buildInputs = [
+    glib
+    libgsf
+    libxml2
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    bzip2
+  ];
+
+  meta = {
+    description = "Library for importing WordPerfect documents";
+    homepage = "https://libwpd.sourceforge.net";
+    license = with lib.licenses; [
+      lgpl21
+      mpl20
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libwpd/0.8.nix b/pkgs/development/libraries/libwpd/0.8.nix
deleted file mode 100644
index cc72a6077fca..000000000000
--- a/pkgs/development/libraries/libwpd/0.8.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  glib,
-  libgsf,
-  libxml2,
-  bzip2,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libwpd";
-  version = "0.8.14";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/libwpd/libwpd-${version}.tar.gz";
-    hash = "sha256-AXRPpjetFqj/rvsap7m0KlbpLwoqGHU/ZyCoWqKJ1Os=";
-  };
-
-  patches = [ ./gcc-0.8.patch ];
-
-  buildInputs = [
-    glib
-    libgsf
-    libxml2
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    bzip2
-  ];
-
-  meta = {
-    description = "Library for importing WordPerfect documents";
-    homepage = "https://libwpd.sourceforge.net";
-    license = with lib.licenses; [
-      lgpl21
-      mpl20
-    ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/development/libraries/libwpd/gcc-0.8.patch b/pkgs/development/libraries/libwpd/gcc-0.8.patch
deleted file mode 100644
index 05eb3293ed7c..000000000000
--- a/pkgs/development/libraries/libwpd/gcc-0.8.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/lib/WPXTable.h b/src/lib/WPXTable.h
-index 6d1e921..0234ad7 100644
---- a/src/lib/WPXTable.h
-+++ b/src/lib/WPXTable.h
-@@ -76,7 +76,7 @@ public:
- 	WPXTableList & operator=(const WPXTableList & tableList);
- 	virtual ~WPXTableList();
- 
--	WPXTable * operator[](size_t i) { return (*m_tableList)[i]; }
-+	WPXTable * operator[](std::size_t i) { return (*m_tableList)[i]; }
- 	void add(WPXTable *table) { m_tableList->push_back(table); }
- 
- private:
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 298ddfefe2e6..23cb8d6e9105 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5632,8 +5632,6 @@ with pkgs;
   libva = libva-minimal.override { minimal = false; };
   libwpd = callPackage ../development/libraries/libwpd { };
 
-  libwpd_08 = callPackage ../development/libraries/libwpd/0.8.nix { };
-
   libxcrypt = callPackage ../development/libraries/libxcrypt {
     fetchurl = stdenv.fetchurlBoot;
     perl = buildPackages.perl.override {
