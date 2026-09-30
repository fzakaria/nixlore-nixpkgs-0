From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] openjdk: move patches
Date: Wed, 30 Sep 2026 17:19:05 +0000
Message-ID: <568738.patch.a35a1b81b920@nixpkgs.nixlore.dev>
In-Reply-To: <568738@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738/commits/a35a1b81b9204c25098af1ff9ee26227f824f137
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves patches to new filenames based on the previous patch refactor commit
---
 .../patches/currency-date-range-jdk10.patch   | 13 ----
 .../11/patches/currency-date-range.patch      | 13 ++++
 .../11/patches/fix-java-home-jdk10.patch      | 14 -----
 .../openjdk/11/patches/fix-java-home.patch    | 14 +++++
 .../11/patches/fix-library-path-jdk11.patch   | 55 -----------------
 .../openjdk/11/patches/fix-library-path.patch | 55 +++++++++++++++++
 .../read-truststore-from-env-jdk10.patch      | 30 ---------
 .../11/patches/read-truststore-from-env.patch | 30 +++++++++
 .../17/patches/fix-library-path-jdk17.patch   | 61 -------------------
 .../openjdk/17/patches/fix-library-path.patch | 61 +++++++++++++++++++
 .../ignore-LegalNoticeFilePlugin-jdk17.patch  | 21 -------
 .../ignore-LegalNoticeFilePlugin.patch        | 21 +++++++
 .../patches/increase-javadoc-heap-jdk13.patch | 12 ----
 .../17/patches/increase-javadoc-heap.patch    | 12 ++++
 .../21/patches/fix-java-home-jdk21.patch      | 14 -----
 .../openjdk/21/patches/fix-java-home.patch    | 14 +++++
 .../ignore-LegalNoticeFilePlugin-jdk18.patch  | 21 -------
 .../ignore-LegalNoticeFilePlugin.patch        | 21 +++++++
 .../25/patches/fix-java-home-jdk25.patch      | 13 ----
 .../openjdk/25/patches/fix-java-home.patch    | 13 ++++
 .../read-truststore-from-env-jdk25.patch      | 30 ---------
 .../25/patches/read-truststore-from-env.patch | 30 +++++++++
 .../8/patches/currency-date-range-jdk8.patch  | 14 -----
 .../8/patches/currency-date-range.patch       | 14 +++++
 .../8/patches/fix-java-home-jdk8.patch        | 15 -----
 .../openjdk/8/patches/fix-java-home.patch     | 15 +++++
 .../8/patches/fix-library-path-jdk8.patch     | 45 --------------
 .../openjdk/8/patches/fix-library-path.patch  | 45 ++++++++++++++
 .../read-truststore-from-env-jdk8.patch       | 30 ---------
 .../8/patches/read-truststore-from-env.patch  | 30 +++++++++
 .../development/compilers/openjdk/patches.nix |  2 +-
 31 files changed, 389 insertions(+), 389 deletions(-)
 delete mode 100644 pkgs/development/compilers/openjdk/11/patches/currency-date-range-jdk10.patch
 create mode 100644 pkgs/development/compilers/openjdk/11/patches/currency-date-range.patch
 delete mode 100644 pkgs/development/compilers/openjdk/11/patches/fix-java-home-jdk10.patch
 create mode 100644 pkgs/development/compilers/openjdk/11/patches/fix-java-home.patch
 delete mode 100644 pkgs/development/compilers/openjdk/11/patches/fix-library-path-jdk11.patch
 create mode 100644 pkgs/development/compilers/openjdk/11/patches/fix-library-path.patch
 delete mode 100644 pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env-jdk10.patch
 create mode 100644 pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env.patch
 delete mode 100644 pkgs/development/compilers/openjdk/17/patches/fix-library-path-jdk17.patch
 create mode 100644 pkgs/development/compilers/openjdk/17/patches/fix-library-path.patch
 delete mode 100644 pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin-jdk17.patch
 create mode 100644 pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin.patch
 delete mode 100644 pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap-jdk13.patch
 create mode 100644 pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap.patch
 delete mode 100644 pkgs/development/compilers/openjdk/21/patches/fix-java-home-jdk21.patch
 create mode 100644 pkgs/development/compilers/openjdk/21/patches/fix-java-home.patch
 delete mode 100644 pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin-jdk18.patch
 create mode 100644 pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin.patch
 delete mode 100644 pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch
 create mode 100644 pkgs/development/compilers/openjdk/25/patches/fix-java-home.patch
 delete mode 100644 pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch
 create mode 100644 pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env.patch
 delete mode 100644 pkgs/development/compilers/openjdk/8/patches/currency-date-range-jdk8.patch
 create mode 100644 pkgs/development/compilers/openjdk/8/patches/currency-date-range.patch
 delete mode 100644 pkgs/development/compilers/openjdk/8/patches/fix-java-home-jdk8.patch
 create mode 100644 pkgs/development/compilers/openjdk/8/patches/fix-java-home.patch
 delete mode 100644 pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch
 create mode 100644 pkgs/development/compilers/openjdk/8/patches/fix-library-path.patch
 delete mode 100644 pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env-jdk8.patch
 create mode 100644 pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env.patch

diff --git a/pkgs/development/compilers/openjdk/11/patches/currency-date-range-jdk10.patch b/pkgs/development/compilers/openjdk/11/patches/currency-date-range-jdk10.patch
deleted file mode 100644
index e058eff07466..000000000000
--- a/pkgs/development/compilers/openjdk/11/patches/currency-date-range-jdk10.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- ./make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
-+++ ./make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
-@@ -281,8 +281,8 @@
-             checkCurrencyCode(newCurrency);
-             String timeString = currencyInfo.substring(4, length - 4);
-             long time = format.parse(timeString).getTime();
--            if (Math.abs(time - System.currentTimeMillis()) > ((long) 10) * 365 * 24 * 60 * 60 * 1000) {
--                throw new RuntimeException("time is more than 10 years from present: " + time);
-+            if (Math.abs(time - System.currentTimeMillis()) > ((long) 20) * 365 * 24 * 60 * 60 * 1000) {
-+                throw new RuntimeException("time is more than 20 years from present: " + time);
-             }
-             specialCaseCutOverTimes[specialCaseCount] = time;
-             specialCaseOldCurrencies[specialCaseCount] = oldCurrency;
diff --git a/pkgs/development/compilers/openjdk/11/patches/currency-date-range.patch b/pkgs/development/compilers/openjdk/11/patches/currency-date-range.patch
new file mode 100644
index 000000000000..e058eff07466
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/11/patches/currency-date-range.patch
@@ -0,0 +1,13 @@
+--- ./make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
++++ ./make/jdk/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java
+@@ -281,8 +281,8 @@
+             checkCurrencyCode(newCurrency);
+             String timeString = currencyInfo.substring(4, length - 4);
+             long time = format.parse(timeString).getTime();
+-            if (Math.abs(time - System.currentTimeMillis()) > ((long) 10) * 365 * 24 * 60 * 60 * 1000) {
+-                throw new RuntimeException("time is more than 10 years from present: " + time);
++            if (Math.abs(time - System.currentTimeMillis()) > ((long) 20) * 365 * 24 * 60 * 60 * 1000) {
++                throw new RuntimeException("time is more than 20 years from present: " + time);
+             }
+             specialCaseCutOverTimes[specialCaseCount] = time;
+             specialCaseOldCurrencies[specialCaseCount] = oldCurrency;
diff --git a/pkgs/development/compilers/openjdk/11/patches/fix-java-home-jdk10.patch b/pkgs/development/compilers/openjdk/11/patches/fix-java-home-jdk10.patch
deleted file mode 100644
index c037fde29722..000000000000
--- a/pkgs/development/compilers/openjdk/11/patches/fix-java-home-jdk10.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:09:02.533972226 -0400
-+++ b/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:07:52.118338845 -0400
-@@ -2270,8 +2270,5 @@
-   assert(ret, "cannot locate libjvm");
-   char *rp = NULL;
-   if (ret && dli_fname[0] != '\0') {
--    rp = os::Posix::realpath(dli_fname, buf, buflen);
--  }
--  if (rp == NULL) {
--    return;
-+    snprintf(buf, buflen, "%s", dli_fname);
-   }
-
-   if (Arguments::sun_java_launcher_is_altjvm()) {
diff --git a/pkgs/development/compilers/openjdk/11/patches/fix-java-home.patch b/pkgs/development/compilers/openjdk/11/patches/fix-java-home.patch
new file mode 100644
index 000000000000..c037fde29722
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/11/patches/fix-java-home.patch
@@ -0,0 +1,14 @@
+--- a/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:09:02.533972226 -0400
++++ b/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:07:52.118338845 -0400
+@@ -2270,8 +2270,5 @@
+   assert(ret, "cannot locate libjvm");
+   char *rp = NULL;
+   if (ret && dli_fname[0] != '\0') {
+-    rp = os::Posix::realpath(dli_fname, buf, buflen);
+-  }
+-  if (rp == NULL) {
+-    return;
++    snprintf(buf, buflen, "%s", dli_fname);
+   }
+
+   if (Arguments::sun_java_launcher_is_altjvm()) {
diff --git a/pkgs/development/compilers/openjdk/11/patches/fix-library-path-jdk11.patch b/pkgs/development/compilers/openjdk/11/patches/fix-library-path-jdk11.patch
deleted file mode 100644
index ce30edb7f1d9..000000000000
--- a/pkgs/development/compilers/openjdk/11/patches/fix-library-path-jdk11.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From 83f97773ea99fe2191a49e551ea43d51c9a765cd Mon Sep 17 00:00:00 2001
-Subject: [PATCH] strip some hard-coded default paths for libs and extensions
-
----
- src/hotspot/os/linux/os_linux.cpp | 12 ++++++------
- 1 file changed, 6 insertions(+), 6 deletions(-)
-
-diff --git a/src/hotspot/os/linux/os_linux.cpp b/src/hotspot/os/linux/os_linux.cpp
-index 476b1c2175..2695ed2301 100644
---- a/src/hotspot/os/linux/os_linux.cpp
-+++ b/src/hotspot/os/linux/os_linux.cpp
-@@ -417,20 +417,20 @@ void os::init_system_properties_values() {
-   //        ...
-   //        7: The default directories, normally /lib and /usr/lib.
- #if defined(AMD64) || (defined(_LP64) && defined(SPARC)) || defined(PPC64) || defined(S390)
--  #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
-+  #define DEFAULT_LIBPATH ""
- #else
- #if defined(AARCH64)
-   // Use 32-bit locations first for AARCH64 (a 64-bit architecture), since some systems
-   // might not adhere to the FHS and it would be a change in behaviour if we used
-   // DEFAULT_LIBPATH of other 64-bit architectures which prefer the 64-bit paths.
--  #define DEFAULT_LIBPATH "/lib:/usr/lib:/usr/lib64:/lib64"
-+  #define DEFAULT_LIBPATH ""
- #else
--  #define DEFAULT_LIBPATH "/lib:/usr/lib"
-+  #define DEFAULT_LIBPATH ""
- #endif // AARCH64
- #endif
- 
- // Base path of extensions installed on the system.
--#define SYS_EXT_DIR     "/usr/java/packages"
-+#define SYS_EXT_DIR     ""
- #define EXTENSIONS_DIR  "/lib/ext"
- 
-   // Buffer that fits several sprintfs.
-@@ -490,13 +490,13 @@ void os::init_system_properties_values() {
-                                                      strlen(v) + 1 +
-                                                      sizeof(SYS_EXT_DIR) + sizeof("/lib/") + sizeof(DEFAULT_LIBPATH) + 1,
-                                                      mtInternal);
--    sprintf(ld_library_path, "%s%s" SYS_EXT_DIR "/lib:" DEFAULT_LIBPATH, v, v_colon);
-+    sprintf(ld_library_path, "%s", v);
-     Arguments::set_library_path(ld_library_path);
-     FREE_C_HEAP_ARRAY(char, ld_library_path);
-   }
- 
-   // Extensions directories.
--  sprintf(buf, "%s" EXTENSIONS_DIR ":" SYS_EXT_DIR EXTENSIONS_DIR, Arguments::get_java_home());
-+  sprintf(buf, "%s" EXTENSIONS_DIR, Arguments::get_java_home());
-   Arguments::set_ext_dirs(buf);
- 
-   FREE_C_HEAP_ARRAY(char, buf);
---
-2.35.1
-
diff --git a/pkgs/development/compilers/openjdk/11/patches/fix-library-path.patch b/pkgs/development/compilers/openjdk/11/patches/fix-library-path.patch
new file mode 100644
index 000000000000..ce30edb7f1d9
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/11/patches/fix-library-path.patch
@@ -0,0 +1,55 @@
+From 83f97773ea99fe2191a49e551ea43d51c9a765cd Mon Sep 17 00:00:00 2001
+Subject: [PATCH] strip some hard-coded default paths for libs and extensions
+
+---
+ src/hotspot/os/linux/os_linux.cpp | 12 ++++++------
+ 1 file changed, 6 insertions(+), 6 deletions(-)
+
+diff --git a/src/hotspot/os/linux/os_linux.cpp b/src/hotspot/os/linux/os_linux.cpp
+index 476b1c2175..2695ed2301 100644
+--- a/src/hotspot/os/linux/os_linux.cpp
++++ b/src/hotspot/os/linux/os_linux.cpp
+@@ -417,20 +417,20 @@ void os::init_system_properties_values() {
+   //        ...
+   //        7: The default directories, normally /lib and /usr/lib.
+ #if defined(AMD64) || (defined(_LP64) && defined(SPARC)) || defined(PPC64) || defined(S390)
+-  #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
++  #define DEFAULT_LIBPATH ""
+ #else
+ #if defined(AARCH64)
+   // Use 32-bit locations first for AARCH64 (a 64-bit architecture), since some systems
+   // might not adhere to the FHS and it would be a change in behaviour if we used
+   // DEFAULT_LIBPATH of other 64-bit architectures which prefer the 64-bit paths.
+-  #define DEFAULT_LIBPATH "/lib:/usr/lib:/usr/lib64:/lib64"
++  #define DEFAULT_LIBPATH ""
+ #else
+-  #define DEFAULT_LIBPATH "/lib:/usr/lib"
++  #define DEFAULT_LIBPATH ""
+ #endif // AARCH64
+ #endif
+ 
+ // Base path of extensions installed on the system.
+-#define SYS_EXT_DIR     "/usr/java/packages"
++#define SYS_EXT_DIR     ""
+ #define EXTENSIONS_DIR  "/lib/ext"
+ 
+   // Buffer that fits several sprintfs.
+@@ -490,13 +490,13 @@ void os::init_system_properties_values() {
+                                                      strlen(v) + 1 +
+                                                      sizeof(SYS_EXT_DIR) + sizeof("/lib/") + sizeof(DEFAULT_LIBPATH) + 1,
+                                                      mtInternal);
+-    sprintf(ld_library_path, "%s%s" SYS_EXT_DIR "/lib:" DEFAULT_LIBPATH, v, v_colon);
++    sprintf(ld_library_path, "%s", v);
+     Arguments::set_library_path(ld_library_path);
+     FREE_C_HEAP_ARRAY(char, ld_library_path);
+   }
+ 
+   // Extensions directories.
+-  sprintf(buf, "%s" EXTENSIONS_DIR ":" SYS_EXT_DIR EXTENSIONS_DIR, Arguments::get_java_home());
++  sprintf(buf, "%s" EXTENSIONS_DIR, Arguments::get_java_home());
+   Arguments::set_ext_dirs(buf);
+ 
+   FREE_C_HEAP_ARRAY(char, buf);
+--
+2.35.1
+
diff --git a/pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env-jdk10.patch b/pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env-jdk10.patch
deleted file mode 100644
index 6203064f5c06..000000000000
--- a/pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env-jdk10.patch
+++ /dev/null
@@ -1,30 +0,0 @@
---- a/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
-+++ b/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
-@@ -71,6 +71,7 @@
-      *
-      * The preference of the default trusted KeyStore is:
-      *    javax.net.ssl.trustStore
-+     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
-      *    jssecacerts
-      *    cacerts
-      */
-@@ -132,7 +133,8 @@
-                 public TrustStoreDescriptor run() {
-                     // Get the system properties for trust store.
-                     String storePropName = System.getProperty(
--                            "javax.net.ssl.trustStore", jsseDefaultStore);
-+                            "javax.net.ssl.trustStore",
-+                            System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
-                     String storePropType = System.getProperty(
-                             "javax.net.ssl.trustStoreType",
-                             KeyStore.getDefaultType());
-@@ -144,6 +146,9 @@
-                     String temporaryName = "";
-                     File temporaryFile = null;
-                     long temporaryTime = 0L;
-+                    if (storePropName == null) {
-+                        storePropName = jsseDefaultStore;
-+                    }
-                     if (!"NONE".equals(storePropName)) {
-                         String[] fileNames =
-                                 new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env.patch b/pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env.patch
new file mode 100644
index 000000000000..6203064f5c06
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/11/patches/read-truststore-from-env.patch
@@ -0,0 +1,30 @@
+--- a/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
++++ b/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
+@@ -71,6 +71,7 @@
+      *
+      * The preference of the default trusted KeyStore is:
+      *    javax.net.ssl.trustStore
++     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
+      *    jssecacerts
+      *    cacerts
+      */
+@@ -132,7 +133,8 @@
+                 public TrustStoreDescriptor run() {
+                     // Get the system properties for trust store.
+                     String storePropName = System.getProperty(
+-                            "javax.net.ssl.trustStore", jsseDefaultStore);
++                            "javax.net.ssl.trustStore",
++                            System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
+                     String storePropType = System.getProperty(
+                             "javax.net.ssl.trustStoreType",
+                             KeyStore.getDefaultType());
+@@ -144,6 +146,9 @@
+                     String temporaryName = "";
+                     File temporaryFile = null;
+                     long temporaryTime = 0L;
++                    if (storePropName == null) {
++                        storePropName = jsseDefaultStore;
++                    }
+                     if (!"NONE".equals(storePropName)) {
+                         String[] fileNames =
+                                 new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/17/patches/fix-library-path-jdk17.patch b/pkgs/development/compilers/openjdk/17/patches/fix-library-path-jdk17.patch
deleted file mode 100644
index 71d96631ef89..000000000000
--- a/pkgs/development/compilers/openjdk/17/patches/fix-library-path-jdk17.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-diff --git a/src/hotspot/os/linux/os_linux.cpp b/src/hotspot/os/linux/os_linux.cpp
-index 7c951cee51..bcc61ff43d 100644
---- a/src/hotspot/os/linux/os_linux.cpp
-+++ b/src/hotspot/os/linux/os_linux.cpp
-@@ -416,18 +416,8 @@
-   //        1: ...
-   //        ...
-   //        7: The default directories, normally /lib and /usr/lib.
--#ifndef OVERRIDE_LIBPATH
--  #if defined(_LP64)
--    #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
--  #else
--    #define DEFAULT_LIBPATH "/lib:/usr/lib"
--  #endif
--#else
--  #define DEFAULT_LIBPATH OVERRIDE_LIBPATH
--#endif
- 
- // Base path of extensions installed on the system.
--#define SYS_EXT_DIR     "/usr/java/packages"
- #define EXTENSIONS_DIR  "/lib/ext"
- 
-   // Buffer that fits several snprintfs.
-@@ -435,7 +425,7 @@
-   // by the nulls included by the sizeof operator.
-   const size_t bufsize =
-     MAX2((size_t)MAXPATHLEN,  // For dll_dir & friends.
--         (size_t)MAXPATHLEN + sizeof(EXTENSIONS_DIR) + sizeof(SYS_EXT_DIR) + sizeof(EXTENSIONS_DIR)); // extensions dir
-+         (size_t)MAXPATHLEN + sizeof(EXTENSIONS_DIR) + sizeof(EXTENSIONS_DIR)); // extensions dir
-   char *buf = NEW_C_HEAP_ARRAY(char, bufsize, mtInternal);
- 
-   // sysclasspath, java_home, dll_dir
-@@ -482,24 +472,20 @@
-     // should always exist (until the legacy problem cited above is
-     // addressed).
-     const char *v = ::getenv("LD_LIBRARY_PATH");
--    const char *v_colon = ":";
--    if (v == NULL) { v = ""; v_colon = ""; }
--    // That's +1 for the colon and +1 for the trailing '\0'.
--    size_t pathsize = strlen(v) + 1 + sizeof(SYS_EXT_DIR) + sizeof("/lib/") + sizeof(DEFAULT_LIBPATH) + 1;
-+    if (v == NULL) { v = ""; }
-+    size_t pathsize = strlen(v) + 1;
-     char *ld_library_path = NEW_C_HEAP_ARRAY(char, pathsize, mtInternal);
--    os::snprintf_checked(ld_library_path, pathsize, "%s%s" SYS_EXT_DIR "/lib:" DEFAULT_LIBPATH, v, v_colon);
-+    os::snprintf_checked(ld_library_path, pathsize, "%s", v);
-     Arguments::set_library_path(ld_library_path);
-     FREE_C_HEAP_ARRAY(char, ld_library_path);
-   }
- 
-   // Extensions directories.
--  os::snprintf_checked(buf, bufsize, "%s" EXTENSIONS_DIR ":" SYS_EXT_DIR EXTENSIONS_DIR, Arguments::get_java_home());
-+  os::snprintf_checked(buf, bufsize, "%s" EXTENSIONS_DIR, Arguments::get_java_home());
-   Arguments::set_ext_dirs(buf);
- 
-   FREE_C_HEAP_ARRAY(char, buf);
- 
--#undef DEFAULT_LIBPATH
--#undef SYS_EXT_DIR
- #undef EXTENSIONS_DIR
- }
- 
diff --git a/pkgs/development/compilers/openjdk/17/patches/fix-library-path.patch b/pkgs/development/compilers/openjdk/17/patches/fix-library-path.patch
new file mode 100644
index 000000000000..71d96631ef89
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/17/patches/fix-library-path.patch
@@ -0,0 +1,61 @@
+diff --git a/src/hotspot/os/linux/os_linux.cpp b/src/hotspot/os/linux/os_linux.cpp
+index 7c951cee51..bcc61ff43d 100644
+--- a/src/hotspot/os/linux/os_linux.cpp
++++ b/src/hotspot/os/linux/os_linux.cpp
+@@ -416,18 +416,8 @@
+   //        1: ...
+   //        ...
+   //        7: The default directories, normally /lib and /usr/lib.
+-#ifndef OVERRIDE_LIBPATH
+-  #if defined(_LP64)
+-    #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
+-  #else
+-    #define DEFAULT_LIBPATH "/lib:/usr/lib"
+-  #endif
+-#else
+-  #define DEFAULT_LIBPATH OVERRIDE_LIBPATH
+-#endif
+ 
+ // Base path of extensions installed on the system.
+-#define SYS_EXT_DIR     "/usr/java/packages"
+ #define EXTENSIONS_DIR  "/lib/ext"
+ 
+   // Buffer that fits several snprintfs.
+@@ -435,7 +425,7 @@
+   // by the nulls included by the sizeof operator.
+   const size_t bufsize =
+     MAX2((size_t)MAXPATHLEN,  // For dll_dir & friends.
+-         (size_t)MAXPATHLEN + sizeof(EXTENSIONS_DIR) + sizeof(SYS_EXT_DIR) + sizeof(EXTENSIONS_DIR)); // extensions dir
++         (size_t)MAXPATHLEN + sizeof(EXTENSIONS_DIR) + sizeof(EXTENSIONS_DIR)); // extensions dir
+   char *buf = NEW_C_HEAP_ARRAY(char, bufsize, mtInternal);
+ 
+   // sysclasspath, java_home, dll_dir
+@@ -482,24 +472,20 @@
+     // should always exist (until the legacy problem cited above is
+     // addressed).
+     const char *v = ::getenv("LD_LIBRARY_PATH");
+-    const char *v_colon = ":";
+-    if (v == NULL) { v = ""; v_colon = ""; }
+-    // That's +1 for the colon and +1 for the trailing '\0'.
+-    size_t pathsize = strlen(v) + 1 + sizeof(SYS_EXT_DIR) + sizeof("/lib/") + sizeof(DEFAULT_LIBPATH) + 1;
++    if (v == NULL) { v = ""; }
++    size_t pathsize = strlen(v) + 1;
+     char *ld_library_path = NEW_C_HEAP_ARRAY(char, pathsize, mtInternal);
+-    os::snprintf_checked(ld_library_path, pathsize, "%s%s" SYS_EXT_DIR "/lib:" DEFAULT_LIBPATH, v, v_colon);
++    os::snprintf_checked(ld_library_path, pathsize, "%s", v);
+     Arguments::set_library_path(ld_library_path);
+     FREE_C_HEAP_ARRAY(char, ld_library_path);
+   }
+ 
+   // Extensions directories.
+-  os::snprintf_checked(buf, bufsize, "%s" EXTENSIONS_DIR ":" SYS_EXT_DIR EXTENSIONS_DIR, Arguments::get_java_home());
++  os::snprintf_checked(buf, bufsize, "%s" EXTENSIONS_DIR, Arguments::get_java_home());
+   Arguments::set_ext_dirs(buf);
+ 
+   FREE_C_HEAP_ARRAY(char, buf);
+ 
+-#undef DEFAULT_LIBPATH
+-#undef SYS_EXT_DIR
+ #undef EXTENSIONS_DIR
+ }
+ 
diff --git a/pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin-jdk17.patch b/pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin-jdk17.patch
deleted file mode 100644
index 3bb610ee35c0..000000000000
--- a/pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin-jdk17.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
-+++ b/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
-@@ -112,18 +112,6 @@
-             .filter(e -> Arrays.equals(e.contentBytes(), entry.contentBytes()))
-             .findFirst();
-         if (!otarget.isPresent()) {
--            if (errorIfNotSameContent) {
--                // all legal notices of the same file name are expected
--                // to contain the same content
--                Optional<ResourcePoolEntry> ores =
--                    entries.stream().filter(e -> e.linkedTarget() == null)
--                           .findAny();
--
--                if (ores.isPresent()) {
--                    throw new PluginException(ores.get().path() + " " +
--                        entry.path() + " contain different content");
--                }
--            }
-             entries.add(entry);
-         } else {
-             entries.add(ResourcePoolEntry.createSymLink(entry.path(),
diff --git a/pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin.patch b/pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin.patch
new file mode 100644
index 000000000000..3bb610ee35c0
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/17/patches/ignore-LegalNoticeFilePlugin.patch
@@ -0,0 +1,21 @@
+--- a/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
++++ b/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
+@@ -112,18 +112,6 @@
+             .filter(e -> Arrays.equals(e.contentBytes(), entry.contentBytes()))
+             .findFirst();
+         if (!otarget.isPresent()) {
+-            if (errorIfNotSameContent) {
+-                // all legal notices of the same file name are expected
+-                // to contain the same content
+-                Optional<ResourcePoolEntry> ores =
+-                    entries.stream().filter(e -> e.linkedTarget() == null)
+-                           .findAny();
+-
+-                if (ores.isPresent()) {
+-                    throw new PluginException(ores.get().path() + " " +
+-                        entry.path() + " contain different content");
+-                }
+-            }
+             entries.add(entry);
+         } else {
+             entries.add(ResourcePoolEntry.createSymLink(entry.path(),
diff --git a/pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap-jdk13.patch b/pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap-jdk13.patch
deleted file mode 100644
index 6e48db6ac3b9..000000000000
--- a/pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap-jdk13.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -uw -r a/make/Docs.gmk b/make/Docs.gmk
---- a/make/Docs.gmk	2019-10-09 08:05:43.107349180 -0400
-+++ b/make/Docs.gmk	2019-10-09 08:09:29.330118790 -0400
-@@ -277,7 +277,7 @@
-   $1_ALL_MODULES := $$(sort $$($1_MODULES) $$($1_INDIRECT_EXPORTS))
- 
-   $1_JAVA_ARGS := -Dextlink.spec.version=$$(VERSION_SPECIFICATION) \
--	-Djspec.version=$$(VERSION_SPECIFICATION)
-+	-Djspec.version=$$(VERSION_SPECIFICATION) -Xmx1G
- 
-   ifeq ($$(ENABLE_FULL_DOCS), true)
-     # Tell the ModuleGraph taglet to generate html links to soon-to-be-created
diff --git a/pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap.patch b/pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap.patch
new file mode 100644
index 000000000000..6e48db6ac3b9
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/17/patches/increase-javadoc-heap.patch
@@ -0,0 +1,12 @@
+diff -uw -r a/make/Docs.gmk b/make/Docs.gmk
+--- a/make/Docs.gmk	2019-10-09 08:05:43.107349180 -0400
++++ b/make/Docs.gmk	2019-10-09 08:09:29.330118790 -0400
+@@ -277,7 +277,7 @@
+   $1_ALL_MODULES := $$(sort $$($1_MODULES) $$($1_INDIRECT_EXPORTS))
+ 
+   $1_JAVA_ARGS := -Dextlink.spec.version=$$(VERSION_SPECIFICATION) \
+-	-Djspec.version=$$(VERSION_SPECIFICATION)
++	-Djspec.version=$$(VERSION_SPECIFICATION) -Xmx1G
+ 
+   ifeq ($$(ENABLE_FULL_DOCS), true)
+     # Tell the ModuleGraph taglet to generate html links to soon-to-be-created
diff --git a/pkgs/development/compilers/openjdk/21/patches/fix-java-home-jdk21.patch b/pkgs/development/compilers/openjdk/21/patches/fix-java-home-jdk21.patch
deleted file mode 100644
index ede201ed1ada..000000000000
--- a/pkgs/development/compilers/openjdk/21/patches/fix-java-home-jdk21.patch
+++ /dev/null
@@ -1,14 +0,0 @@
---- a/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:09:02.533972226 -0400
-+++ b/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:07:52.118338845 -0400
-@@ -2270,8 +2270,5 @@
-   assert(ret, "cannot locate libjvm");
-   char *rp = nullptr;
-   if (ret && dli_fname[0] != '\0') {
--    rp = os::Posix::realpath(dli_fname, buf, buflen);
--  }
--  if (rp == nullptr) {
--    return;
-+    snprintf(buf, buflen, "%s", dli_fname);
-   }
-
-   if (Arguments::sun_java_launcher_is_altjvm()) {
diff --git a/pkgs/development/compilers/openjdk/21/patches/fix-java-home.patch b/pkgs/development/compilers/openjdk/21/patches/fix-java-home.patch
new file mode 100644
index 000000000000..ede201ed1ada
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/21/patches/fix-java-home.patch
@@ -0,0 +1,14 @@
+--- a/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:09:02.533972226 -0400
++++ b/src/hotspot/os/linux/os_linux.cpp	2017-07-04 23:07:52.118338845 -0400
+@@ -2270,8 +2270,5 @@
+   assert(ret, "cannot locate libjvm");
+   char *rp = nullptr;
+   if (ret && dli_fname[0] != '\0') {
+-    rp = os::Posix::realpath(dli_fname, buf, buflen);
+-  }
+-  if (rp == nullptr) {
+-    return;
++    snprintf(buf, buflen, "%s", dli_fname);
+   }
+
+   if (Arguments::sun_java_launcher_is_altjvm()) {
diff --git a/pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin-jdk18.patch b/pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin-jdk18.patch
deleted file mode 100644
index cda93580efb1..000000000000
--- a/pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin-jdk18.patch
+++ /dev/null
@@ -1,21 +0,0 @@
---- a/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
-+++ b/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
-@@ -112,18 +112,6 @@
-             .filter(e -> Arrays.equals(e.contentBytes(), entry.contentBytes()))
-             .findFirst();
-         if (otarget.isEmpty()) {
--            if (errorIfNotSameContent) {
--                // all legal notices of the same file name are expected
--                // to contain the same content
--                Optional<ResourcePoolEntry> ores =
--                    entries.stream().filter(e -> e.linkedTarget() == null)
--                           .findAny();
--
--                if (ores.isPresent()) {
--                    throw new PluginException(ores.get().path() + " " +
--                        entry.path() + " contain different content");
--                }
--            }
-             entries.add(entry);
-         } else {
-             entries.add(ResourcePoolEntry.createSymLink(entry.path(),
diff --git a/pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin.patch b/pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin.patch
new file mode 100644
index 000000000000..cda93580efb1
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/21/patches/ignore-LegalNoticeFilePlugin.patch
@@ -0,0 +1,21 @@
+--- a/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
++++ b/src/jdk.jlink/share/classes/jdk/tools/jlink/internal/plugins/LegalNoticeFilePlugin.java
+@@ -112,18 +112,6 @@
+             .filter(e -> Arrays.equals(e.contentBytes(), entry.contentBytes()))
+             .findFirst();
+         if (otarget.isEmpty()) {
+-            if (errorIfNotSameContent) {
+-                // all legal notices of the same file name are expected
+-                // to contain the same content
+-                Optional<ResourcePoolEntry> ores =
+-                    entries.stream().filter(e -> e.linkedTarget() == null)
+-                           .findAny();
+-
+-                if (ores.isPresent()) {
+-                    throw new PluginException(ores.get().path() + " " +
+-                        entry.path() + " contain different content");
+-                }
+-            }
+             entries.add(entry);
+         } else {
+             entries.add(ResourcePoolEntry.createSymLink(entry.path(),
diff --git a/pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch b/pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch
deleted file mode 100644
index 8196ffba753c..000000000000
--- a/pkgs/development/compilers/openjdk/25/patches/fix-java-home-jdk25.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:06.765198522 +0200
-+++ b/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:27.890301990 +0200
-@@ -2758,9 +2758,7 @@
-   assert(ret, "cannot locate libjvm");
-   char *rp = nullptr;
-   if (ret && dli_fname[0] != '\0') {
--    rp = os::realpath(dli_fname, buf, buflen);
--  }
--  if (rp == nullptr) {
-+    snprintf(buf, buflen, "%s", dli_fname);
-     return;
-   }
- 
diff --git a/pkgs/development/compilers/openjdk/25/patches/fix-java-home.patch b/pkgs/development/compilers/openjdk/25/patches/fix-java-home.patch
new file mode 100644
index 000000000000..8196ffba753c
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/25/patches/fix-java-home.patch
@@ -0,0 +1,13 @@
+--- a/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:06.765198522 +0200
++++ b/src/hotspot/os/linux/os_linux.cpp	2025-04-08 14:43:27.890301990 +0200
+@@ -2758,9 +2758,7 @@
+   assert(ret, "cannot locate libjvm");
+   char *rp = nullptr;
+   if (ret && dli_fname[0] != '\0') {
+-    rp = os::realpath(dli_fname, buf, buflen);
+-  }
+-  if (rp == nullptr) {
++    snprintf(buf, buflen, "%s", dli_fname);
+     return;
+   }
+ 
diff --git a/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch b/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch
deleted file mode 100644
index 7ca74359c529..000000000000
--- a/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env-jdk25.patch
+++ /dev/null
@@ -1,30 +0,0 @@
---- a/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
-+++ b/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
-@@ -71,6 +71,7 @@
-      *
-      * The preference of the default trusted KeyStore is:
-      *    javax.net.ssl.trustStore
-+     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
-      *    jssecacerts
-      *    cacerts
-      */
-@@ -125,7 +126,8 @@
-         static TrustStoreDescriptor run() {
-             // Get the system properties for trust store.
-             String storePropName = System.getProperty(
--                    "javax.net.ssl.trustStore", jsseDefaultStore);
-+                    "javax.net.ssl.trustStore",
-+                    System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
-             String storePropType = System.getProperty(
-                     "javax.net.ssl.trustStoreType",
-                     KeyStore.getDefaultType());
-@@ -137,6 +139,9 @@
-             String temporaryName = "";
-             File temporaryFile = null;
-             long temporaryTime = 0L;
-+            if (storePropName == null) {
-+                storePropName = jsseDefaultStore;
-+            }
-             if (!"NONE".equals(storePropName)) {
-                 String[] fileNames =
-                         new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env.patch b/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env.patch
new file mode 100644
index 000000000000..7ca74359c529
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/25/patches/read-truststore-from-env.patch
@@ -0,0 +1,30 @@
+--- a/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
++++ b/src/java.base/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
+@@ -71,6 +71,7 @@
+      *
+      * The preference of the default trusted KeyStore is:
+      *    javax.net.ssl.trustStore
++     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
+      *    jssecacerts
+      *    cacerts
+      */
+@@ -125,7 +126,8 @@
+         static TrustStoreDescriptor run() {
+             // Get the system properties for trust store.
+             String storePropName = System.getProperty(
+-                    "javax.net.ssl.trustStore", jsseDefaultStore);
++                    "javax.net.ssl.trustStore",
++                    System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
+             String storePropType = System.getProperty(
+                     "javax.net.ssl.trustStoreType",
+                     KeyStore.getDefaultType());
+@@ -137,6 +139,9 @@
+             String temporaryName = "";
+             File temporaryFile = null;
+             long temporaryTime = 0L;
++            if (storePropName == null) {
++                storePropName = jsseDefaultStore;
++            }
+             if (!"NONE".equals(storePropName)) {
+                 String[] fileNames =
+                         new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/8/patches/currency-date-range-jdk8.patch b/pkgs/development/compilers/openjdk/8/patches/currency-date-range-jdk8.patch
deleted file mode 100644
index 2ff0fcc3d411..000000000000
--- a/pkgs/development/compilers/openjdk/8/patches/currency-date-range-jdk8.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff -Naur openjdk-7u65-b32-upstream/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java openjdk-7u65-b32/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java
---- openjdk-7u65-b32-upstream/jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java	2014-07-17 05:42:14.000000000 -0430
-+++ openjdk-7u65-b32/jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java	2014-12-30 10:15:50.327905933 -0430
-@@ -281,8 +281,8 @@
-             checkCurrencyCode(newCurrency);
-             String timeString = currencyInfo.substring(4, length - 4);
-             long time = format.parse(timeString).getTime();
--            if (Math.abs(time - System.currentTimeMillis()) > ((long) 10) * 365 * 24 * 60 * 60 * 1000) {
--                throw new RuntimeException("time is more than 10 years from present: " + time);
-+            if (Math.abs(time - System.currentTimeMillis()) > ((long) 20) * 365 * 24 * 60 * 60 * 1000) {
-+                throw new RuntimeException("time is more than 20 years from present: " + time);
-             }
-             specialCaseCutOverTimes[specialCaseCount] = time;
-             specialCaseOldCurrencies[specialCaseCount] = oldCurrency;
diff --git a/pkgs/development/compilers/openjdk/8/patches/currency-date-range.patch b/pkgs/development/compilers/openjdk/8/patches/currency-date-range.patch
new file mode 100644
index 000000000000..2ff0fcc3d411
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/8/patches/currency-date-range.patch
@@ -0,0 +1,14 @@
+diff -Naur openjdk-7u65-b32-upstream/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java openjdk-7u65-b32/jdk/make/tools/src/build/tools/generatecurrencydata/GenerateCurrencyData.java
+--- openjdk-7u65-b32-upstream/jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java	2014-07-17 05:42:14.000000000 -0430
++++ openjdk-7u65-b32/jdk/make/src/classes/build/tools/generatecurrencydata/GenerateCurrencyData.java	2014-12-30 10:15:50.327905933 -0430
+@@ -281,8 +281,8 @@
+             checkCurrencyCode(newCurrency);
+             String timeString = currencyInfo.substring(4, length - 4);
+             long time = format.parse(timeString).getTime();
+-            if (Math.abs(time - System.currentTimeMillis()) > ((long) 10) * 365 * 24 * 60 * 60 * 1000) {
+-                throw new RuntimeException("time is more than 10 years from present: " + time);
++            if (Math.abs(time - System.currentTimeMillis()) > ((long) 20) * 365 * 24 * 60 * 60 * 1000) {
++                throw new RuntimeException("time is more than 20 years from present: " + time);
+             }
+             specialCaseCutOverTimes[specialCaseCount] = time;
+             specialCaseOldCurrencies[specialCaseCount] = oldCurrency;
diff --git a/pkgs/development/compilers/openjdk/8/patches/fix-java-home-jdk8.patch b/pkgs/development/compilers/openjdk/8/patches/fix-java-home-jdk8.patch
deleted file mode 100644
index 6189412c999c..000000000000
--- a/pkgs/development/compilers/openjdk/8/patches/fix-java-home-jdk8.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- a/hotspot/src/os/linux/vm/os_linux.cpp  2015-02-04 21:14:39.000000000 +0100
-+++ b/hotspot/src/os/linux/vm/os_linux.cpp  2015-05-19 16:17:29.960107613 +0200
-@@ -2304,10 +2304,8 @@
-   assert(ret, "cannot locate libjvm");
-   char *rp = NULL;
-   if (ret && dli_fname[0] != '\0') {
--    rp = realpath(dli_fname, buf);
-+    snprintf(buf, buflen, "%s", dli_fname);
-   }
--  if (rp == NULL)
--    return;
-
-   if (Arguments::created_by_gamma_launcher()) {
-     // Support for the gamma launcher.  Typical value for buf is
-
diff --git a/pkgs/development/compilers/openjdk/8/patches/fix-java-home.patch b/pkgs/development/compilers/openjdk/8/patches/fix-java-home.patch
new file mode 100644
index 000000000000..6189412c999c
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/8/patches/fix-java-home.patch
@@ -0,0 +1,15 @@
+--- a/hotspot/src/os/linux/vm/os_linux.cpp  2015-02-04 21:14:39.000000000 +0100
++++ b/hotspot/src/os/linux/vm/os_linux.cpp  2015-05-19 16:17:29.960107613 +0200
+@@ -2304,10 +2304,8 @@
+   assert(ret, "cannot locate libjvm");
+   char *rp = NULL;
+   if (ret && dli_fname[0] != '\0') {
+-    rp = realpath(dli_fname, buf);
++    snprintf(buf, buflen, "%s", dli_fname);
+   }
+-  if (rp == NULL)
+-    return;
+
+   if (Arguments::created_by_gamma_launcher()) {
+     // Support for the gamma launcher.  Typical value for buf is
+
diff --git a/pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch b/pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch
deleted file mode 100644
index e4223717caeb..000000000000
--- a/pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/hotspot/src/os/linux/vm/os_linux.cpp b/hotspot/src/os/linux/vm/os_linux.cpp
-index 4cd90ba9..6d659c5d 100644
---- a/hotspot/src/os/linux/vm/os_linux.cpp
-+++ b/hotspot/src/os/linux/vm/os_linux.cpp
-@@ -364,20 +364,20 @@ void os::init_system_properties_values() {
-   //        ...
-   //        7: The default directories, normally /lib and /usr/lib.
- #if defined(AMD64) || defined(_LP64) && (defined(SPARC) || defined(PPC) || defined(S390))
--  #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
-+  #define DEFAULT_LIBPATH ""
- #else
- #if defined(AARCH64)
-   // Use 32-bit locations first for AARCH64 (a 64-bit architecture), since some systems
-   // might not adhere to the FHS and it would be a change in behaviour if we used
-   // DEFAULT_LIBPATH of other 64-bit architectures which prefer the 64-bit paths.
--  #define DEFAULT_LIBPATH "/lib:/usr/lib:/usr/lib64:/lib64"
-+  #define DEFAULT_LIBPATH ""
- #else
--  #define DEFAULT_LIBPATH "/lib:/usr/lib"
-+  #define DEFAULT_LIBPATH ""
- #endif // AARCH64
- #endif
- 
- // Base path of extensions installed on the system.
--#define SYS_EXT_DIR     "/usr/java/packages"
-+#define SYS_EXT_DIR     ""
- #define EXTENSIONS_DIR  "/lib/ext"
- #define ENDORSED_DIR    "/lib/endorsed"
- 
-@@ -440,13 +440,13 @@ void os::init_system_properties_values() {
-                                                      strlen(v) + 1 +
-                                                      sizeof(SYS_EXT_DIR) + sizeof("/lib/") + strlen(cpu_arch) + sizeof(DEFAULT_LIBPATH) + 1,
-                                                      mtInternal);
--    sprintf(ld_library_path, "%s%s" SYS_EXT_DIR "/lib/%s:" DEFAULT_LIBPATH, v, v_colon, cpu_arch);
-+    sprintf(ld_library_path, "%s", v);
-     Arguments::set_library_path(ld_library_path);
-     FREE_C_HEAP_ARRAY(char, ld_library_path, mtInternal);
-   }
- 
-   // Extensions directories.
--  sprintf(buf, "%s" EXTENSIONS_DIR ":" SYS_EXT_DIR EXTENSIONS_DIR, Arguments::get_java_home());
-+  sprintf(buf, "%s" EXTENSIONS_DIR, Arguments::get_java_home());
-   Arguments::set_ext_dirs(buf);
- 
-   // Endorsed standards default directory.
diff --git a/pkgs/development/compilers/openjdk/8/patches/fix-library-path.patch b/pkgs/development/compilers/openjdk/8/patches/fix-library-path.patch
new file mode 100644
index 000000000000..e4223717caeb
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/8/patches/fix-library-path.patch
@@ -0,0 +1,45 @@
+diff --git a/hotspot/src/os/linux/vm/os_linux.cpp b/hotspot/src/os/linux/vm/os_linux.cpp
+index 4cd90ba9..6d659c5d 100644
+--- a/hotspot/src/os/linux/vm/os_linux.cpp
++++ b/hotspot/src/os/linux/vm/os_linux.cpp
+@@ -364,20 +364,20 @@ void os::init_system_properties_values() {
+   //        ...
+   //        7: The default directories, normally /lib and /usr/lib.
+ #if defined(AMD64) || defined(_LP64) && (defined(SPARC) || defined(PPC) || defined(S390))
+-  #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
++  #define DEFAULT_LIBPATH ""
+ #else
+ #if defined(AARCH64)
+   // Use 32-bit locations first for AARCH64 (a 64-bit architecture), since some systems
+   // might not adhere to the FHS and it would be a change in behaviour if we used
+   // DEFAULT_LIBPATH of other 64-bit architectures which prefer the 64-bit paths.
+-  #define DEFAULT_LIBPATH "/lib:/usr/lib:/usr/lib64:/lib64"
++  #define DEFAULT_LIBPATH ""
+ #else
+-  #define DEFAULT_LIBPATH "/lib:/usr/lib"
++  #define DEFAULT_LIBPATH ""
+ #endif // AARCH64
+ #endif
+ 
+ // Base path of extensions installed on the system.
+-#define SYS_EXT_DIR     "/usr/java/packages"
++#define SYS_EXT_DIR     ""
+ #define EXTENSIONS_DIR  "/lib/ext"
+ #define ENDORSED_DIR    "/lib/endorsed"
+ 
+@@ -440,13 +440,13 @@ void os::init_system_properties_values() {
+                                                      strlen(v) + 1 +
+                                                      sizeof(SYS_EXT_DIR) + sizeof("/lib/") + strlen(cpu_arch) + sizeof(DEFAULT_LIBPATH) + 1,
+                                                      mtInternal);
+-    sprintf(ld_library_path, "%s%s" SYS_EXT_DIR "/lib/%s:" DEFAULT_LIBPATH, v, v_colon, cpu_arch);
++    sprintf(ld_library_path, "%s", v);
+     Arguments::set_library_path(ld_library_path);
+     FREE_C_HEAP_ARRAY(char, ld_library_path, mtInternal);
+   }
+ 
+   // Extensions directories.
+-  sprintf(buf, "%s" EXTENSIONS_DIR ":" SYS_EXT_DIR EXTENSIONS_DIR, Arguments::get_java_home());
++  sprintf(buf, "%s" EXTENSIONS_DIR, Arguments::get_java_home());
+   Arguments::set_ext_dirs(buf);
+ 
+   // Endorsed standards default directory.
diff --git a/pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env-jdk8.patch b/pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env-jdk8.patch
deleted file mode 100644
index 08cf554a18fe..000000000000
--- a/pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env-jdk8.patch
+++ /dev/null
@@ -1,30 +0,0 @@
---- a/jdk/src/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
-+++ b/jdk/src/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
-@@ -71,6 +71,7 @@
-      *
-      * The preference of the default trusted KeyStore is:
-      *    javax.net.ssl.trustStore
-+     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
-      *    jssecacerts
-      *    cacerts
-      */
-@@ -132,7 +133,8 @@
-                 public TrustStoreDescriptor run() {
-                     // Get the system properties for trust store.
-                     String storePropName = System.getProperty(
--                            "javax.net.ssl.trustStore", jsseDefaultStore);
-+                            "javax.net.ssl.trustStore",
-+                            System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
-                     String storePropType = System.getProperty(
-                             "javax.net.ssl.trustStoreType",
-                             KeyStore.getDefaultType());
-@@ -144,6 +146,9 @@
-                     String temporaryName = "";
-                     File temporaryFile = null;
-                     long temporaryTime = 0L;
-+                    if (storePropName == null) {
-+                        storePropName = jsseDefaultStore;
-+                    }
-                     if (!"NONE".equals(storePropName)) {
-                         String[] fileNames =
-                                 new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env.patch b/pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env.patch
new file mode 100644
index 000000000000..08cf554a18fe
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/8/patches/read-truststore-from-env.patch
@@ -0,0 +1,30 @@
+--- a/jdk/src/share/classes/sun/security/ssl/TrustStoreManager.java	2017-06-26 21:48:25.000000000 -0400
++++ b/jdk/src/share/classes/sun/security/ssl/TrustStoreManager.java	2017-07-05 20:45:57.491295030 -0400
+@@ -71,6 +71,7 @@
+      *
+      * The preference of the default trusted KeyStore is:
+      *    javax.net.ssl.trustStore
++     *    system environment variable JAVAX_NET_SSL_TRUSTSTORE
+      *    jssecacerts
+      *    cacerts
+      */
+@@ -132,7 +133,8 @@
+                 public TrustStoreDescriptor run() {
+                     // Get the system properties for trust store.
+                     String storePropName = System.getProperty(
+-                            "javax.net.ssl.trustStore", jsseDefaultStore);
++                            "javax.net.ssl.trustStore",
++                            System.getenv("JAVAX_NET_SSL_TRUSTSTORE"));
+                     String storePropType = System.getProperty(
+                             "javax.net.ssl.trustStoreType",
+                             KeyStore.getDefaultType());
+@@ -144,6 +146,9 @@
+                     String temporaryName = "";
+                     File temporaryFile = null;
+                     long temporaryTime = 0L;
++                    if (storePropName == null) {
++                        storePropName = jsseDefaultStore;
++                    }
+                     if (!"NONE".equals(storePropName)) {
+                         String[] fileNames =
+                                 new String[] {storePropName, defaultStore};
diff --git a/pkgs/development/compilers/openjdk/patches.nix b/pkgs/development/compilers/openjdk/patches.nix
index e8b9884fa59f..6356c4b80b9f 100644
--- a/pkgs/development/compilers/openjdk/patches.nix
+++ b/pkgs/development/compilers/openjdk/patches.nix
@@ -117,7 +117,7 @@
       };
     }
   ];
-  "gnumake-4.4-fix.patch" = [
+  "make-4.4.1.patch" = [
     {
       atLeast = "25";
       path = ./25;
