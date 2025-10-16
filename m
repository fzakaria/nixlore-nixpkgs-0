From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openj9_21: init at 21+0.53.0
Date: Thu, 16 Oct 2025 15:26:24 +0000
Message-ID: <452632.patch.b1f07e1e56f8@nixpkgs.nixlore.dev>
In-Reply-To: <452632@nixpkgs.nixlore.dev>
References: <452632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452632/commits/b1f07e1e56f80efbfadec4ee59ec5b3faa5b539d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openj9/package.nix            | 53 +++++++----
 .../op/openj9/patches/21/cmake-3.10.patch     | 88 +++++++++++++++++++
 .../21/currency-date-range-jdk10.patch        | 13 +++
 .../ignore-LegalNoticeFilePlugin-jdk18.patch  | 21 +++++
 .../21/increase-javadoc-heap-jdk13.patch      | 12 +++
 .../op/openj9/patches/21/openj9-version.diff  | 17 ++++
 .../21/read-truststore-from-env-jdk10.patch   | 30 +++++++
 .../openj9/patches/21/reproducible-nls.diff   | 11 +++
 .../patches/21/reproducible-version.patch     | 11 +++
 .../patches/21/swing-use-gtk-jdk13.patch      | 22 +++++
 .../op/openj9/patches/25/openj9-version.diff  | 17 ----
 .../openj9/patches/25/reproducible-nls.diff   | 11 ---
 .../patches/25/reproducible-version.patch     | 11 ---
 pkgs/by-name/op/openj9/sources/21.json        | 21 +++++
 pkgs/top-level/all-packages.nix               |  3 +
 15 files changed, 286 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/op/openj9/patches/21/cmake-3.10.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/21/currency-date-range-jdk10.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/21/ignore-LegalNoticeFilePlugin-jdk18.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/21/increase-javadoc-heap-jdk13.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/21/openj9-version.diff
 create mode 100644 pkgs/by-name/op/openj9/patches/21/read-truststore-from-env-jdk10.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/21/reproducible-nls.diff
 create mode 100644 pkgs/by-name/op/openj9/patches/21/reproducible-version.patch
 create mode 100644 pkgs/by-name/op/openj9/patches/21/swing-use-gtk-jdk13.patch
 delete mode 100644 pkgs/by-name/op/openj9/patches/25/openj9-version.diff
 delete mode 100644 pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff
 delete mode 100644 pkgs/by-name/op/openj9/patches/25/reproducible-version.patch
 create mode 100644 pkgs/by-name/op/openj9/sources/21.json

diff --git a/pkgs/by-name/op/openj9/package.nix b/pkgs/by-name/op/openj9/package.nix
index 2de3a1ac8ebf..88a94b23fb78 100644
--- a/pkgs/by-name/op/openj9/package.nix
+++ b/pkgs/by-name/op/openj9/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   jdk25,
+  jdk21,
   autoconf,
   cmake,
   m4,
@@ -52,6 +53,8 @@ let
     # Explicit, to make nixpkgs-vet happy
     if majorVersion == 25 then
       ./sources/25.json
+    else if majorVersion == 21 then
+      ./sources/21.json
     else
       throw "Unsupported Major version: ${toString majorVersion}";
   sourceData = lib.importJSON sourceFile;
@@ -59,9 +62,11 @@ let
   inherit (sourceData) version;
   bootstrapJdk =
     {
+      "21" = jdk21;
       "25" = jdk25;
     }
     .${toString majorVersion};
+  atLeast21 = majorVersion >= 21;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -75,22 +80,38 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r --no-preserve=mode ${sources.omr} $sourceRoot/omr
   '';
 
-  patches = lib.optionals (majorVersion == 25) [
-    ./patches/25/make-4.4.1.patch
-    ./patches/25/openj9-version.diff
-    # Fix build with libdwarf 2
-    (fetchpatch {
-      url = "https://github.com/eclipse-openj9/openj9-omr/commit/3619866c6c4c1b0183389fdbf18eca41e2be8f23.patch";
-      hash = "sha256-4dsurJFBfkb6bd/M933sAUFpCRM29McodkOLufzwscs=";
-      stripLen = 1;
-      extraPrefix = "omr/";
-    })
-    # From "https://code.opensuse.org/package/java-25-openj9/raw/0e2817a7edf1b5134a93e082526135e45d40b7cc/f/reproducible-version.patch";
-    ./patches/25/reproducible-version.patch
-    # Makes java*.properties files reproducible
-    ./patches/25/reproducible-nls.diff
-    ./patches/25/read-truststore-from-env-jdk25.patch
-  ];
+  patches =
+    lib.optionals (majorVersion == 21) [
+      ./patches/21/cmake-3.10.patch
+      ./patches/21/read-truststore-from-env-jdk10.patch
+      ./patches/21/currency-date-range-jdk10.patch
+      (fetchpatch {
+        name = "gnumake-4.4.1";
+        url = "https://github.com/openjdk/jdk/commit/9341d135b855cc208d48e47d30cd90aafa354c36.patch";
+        hash = "sha256-Qcm3ZmGCOYLZcskNjj7DYR85R4v07vYvvavrVOYL8vg=";
+      })
+    ]
+    ++ lib.optionals (majorVersion == 25) [
+      ./patches/25/make-4.4.1.patch
+      ./patches/25/read-truststore-from-env-jdk25.patch
+    ]
+    ++ lib.optionals atLeast21 [
+      # Fix build with libdwarf 2
+      (fetchpatch {
+        url = "https://github.com/eclipse-openj9/openj9-omr/commit/3619866c6c4c1b0183389fdbf18eca41e2be8f23.patch";
+        hash = "sha256-4dsurJFBfkb6bd/M933sAUFpCRM29McodkOLufzwscs=";
+        stripLen = 1;
+        extraPrefix = "omr/";
+      })
+      ./patches/21/openj9-version.diff
+      # From "https://code.opensuse.org/package/java-25-openj9/raw/0e2817a7edf1b5134a93e082526135e45d40b7cc/f/reproducible-version.patch";
+      ./patches/21/reproducible-version.patch
+      # Makes java*.properties files reproducible
+      ./patches/21/reproducible-nls.diff
+      ./patches/21/swing-use-gtk-jdk13.patch
+      ./patches/21/ignore-LegalNoticeFilePlugin-jdk18.patch
+      ./patches/21/increase-javadoc-heap-jdk13.patch
+    ];
 
   strictDeps = true;
   separateDebugInfo = true;
diff --git a/pkgs/by-name/op/openj9/patches/21/cmake-3.10.patch b/pkgs/by-name/op/openj9/patches/21/cmake-3.10.patch
new file mode 100644
index 000000000000..05faf2aaeb33
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/cmake-3.10.patch
@@ -0,0 +1,88 @@
+--- a/openj9/CMakeLists.txt
++++ b/openj9/CMakeLists.txt
+@@ -20,7 +20,7 @@
+ # SPDX-License-Identifier: EPL-2.0 OR Apache-2.0 OR GPL-2.0-only WITH Classpath-exception-2.0 OR GPL-2.0-only WITH OpenJDK-assembly-exception-1.0
+ ################################################################################
+ 
+-cmake_minimum_required(VERSION 3.4 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ 
+ project(openj9)
+ 
+--- a/omr/CMakeLists.txt
++++ b/omr/CMakeLists.txt
+@@ -23,7 +23,7 @@
+ # TODO: OMR_RTTI flag
+ # TODO: Version things
+ 
+-cmake_minimum_required(VERSION 3.2 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ 
+ message(STATUS "Starting with CMake version ${CMAKE_VERSION}")
+ 
+--- a/omr/cmake/modules/ddr/DDRSetStub.cmake.in
++++ b/omr/cmake/modules/ddr/DDRSetStub.cmake.in
+@@ -19,7 +19,7 @@
+ # SPDX-License-Identifier: EPL-2.0 OR Apache-2.0 OR GPL-2.0-only WITH Classpath-exception-2.0 OR GPL-2.0-only WITH OpenJDK-assembly-exception-1.0
+ #############################################################################
+ 
+-cmake_minimum_required(VERSION 3.3 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ 
+ set(OMR_EXE_LAUNCHER "@OMR_EXE_LAUNCHER@")
+ set(OMR_MODULES_DIR "@OMR_MODULES_DIR@")
+--- a/omr/fvtest/compilertriltest/CMakeLists.txt
++++ b/omr/fvtest/compilertriltest/CMakeLists.txt
+@@ -19,7 +19,7 @@
+ # SPDX-License-Identifier: EPL-2.0 OR Apache-2.0 OR GPL-2.0-only WITH Classpath-exception-2.0 OR GPL-2.0-only WITH OpenJDK-assembly-exception-1.0
+ ###############################################################################
+ 
+-cmake_minimum_required(VERSION 3.2 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ 
+ project(comptest LANGUAGES C CXX)
+ 
+--- a/omr/fvtest/compilerunittest/CMakeLists.txt
++++ b/omr/fvtest/compilerunittest/CMakeLists.txt
+@@ -19,7 +19,7 @@
+ # SPDX-License-Identifier: EPL-2.0 OR Apache-2.0 OR GPL-2.0-only WITH Classpath-exception-2.0 OR GPL-2.0-only WITH OpenJDK-assembly-exception-1.0
+ ###############################################################################
+ 
+-cmake_minimum_required(VERSION 3.2 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ 
+ project(compunittest LANGUAGES C CXX)
+ 
+--- a/omr/fvtest/tril/examples/incordec/CMakeLists.txt
++++ b/omr/fvtest/tril/examples/incordec/CMakeLists.txt
+@@ -19,7 +19,7 @@
+ # SPDX-License-Identifier: EPL-2.0 OR Apache-2.0 OR GPL-2.0-only WITH Classpath-exception-2.0 OR GPL-2.0-only WITH OpenJDK-assembly-exception-1.0
+ ###############################################################################
+ 
+-cmake_minimum_required(VERSION 3.2 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ 
+ project(tril_incordec LANGUAGES C CXX)
+ 
+--- a/omr/fvtest/tril/examples/mandelbrot/CMakeLists.txt
++++ b/omr/fvtest/tril/examples/mandelbrot/CMakeLists.txt
+@@ -19,7 +19,7 @@
+ # SPDX-License-Identifier: EPL-2.0 OR Apache-2.0 OR GPL-2.0-only WITH Classpath-exception-2.0 OR GPL-2.0-only WITH OpenJDK-assembly-exception-1.0
+ ###############################################################################
+ 
+-cmake_minimum_required(VERSION 3.2 FATAL_ERROR)
++cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ 
+ project(tril_mandelbrot LANGUAGES C CXX)
+ 
+--- a/omr/fvtest/tril/test/CMakeLists.txt
++++ b/omr/fvtest/tril/test/CMakeLists.txt
+@@ -19,7 +19,7 @@
+ # SPDX-License-Identifier: EPL-2.0 OR Apache-2.0 OR GPL-2.0-only WITH Classpath-exception-2.0 OR GPL-2.0-only WITH OpenJDK-assembly-exception-1.0
+ ###############################################################################
+ 
+-# cmake_minimum_required(VERSION 3.2 FATAL_ERROR)
++# cmake_minimum_required(VERSION 3.10 FATAL_ERROR)
+ #
+ # project(triltest LANGUAGES CXX)
+ 
diff --git a/pkgs/by-name/op/openj9/patches/21/currency-date-range-jdk10.patch b/pkgs/by-name/op/openj9/patches/21/currency-date-range-jdk10.patch
new file mode 100644
index 000000000000..e058eff07466
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/currency-date-range-jdk10.patch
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
diff --git a/pkgs/by-name/op/openj9/patches/21/ignore-LegalNoticeFilePlugin-jdk18.patch b/pkgs/by-name/op/openj9/patches/21/ignore-LegalNoticeFilePlugin-jdk18.patch
new file mode 100644
index 000000000000..cda93580efb1
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/ignore-LegalNoticeFilePlugin-jdk18.patch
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
diff --git a/pkgs/by-name/op/openj9/patches/21/increase-javadoc-heap-jdk13.patch b/pkgs/by-name/op/openj9/patches/21/increase-javadoc-heap-jdk13.patch
new file mode 100644
index 000000000000..6e48db6ac3b9
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/increase-javadoc-heap-jdk13.patch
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
diff --git a/pkgs/by-name/op/openj9/patches/21/openj9-version.diff b/pkgs/by-name/op/openj9/patches/21/openj9-version.diff
new file mode 100644
index 000000000000..96c11ae14625
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/openj9-version.diff
@@ -0,0 +1,17 @@
+diff --git a/closed/OpenJ9.gmk b/closed/OpenJ9.gmk
+index cf7492a33..6c3087942 100644
+--- a/closed/OpenJ9.gmk
++++ b/closed/OpenJ9.gmk
+@@ -61,9 +61,9 @@ define ShowVersions
+ 	@$(PRINTF) "    %-$(VersionLabelWidth)s - %s\n" $(VersionPairs)
+ endef # ShowVersions
+ 
+-$(call GetVersion, openjdk,  OPENJDK_SHA,   $(TOPDIR),           required)
+-$(call GetVersion, openj9,   OPENJ9_SHA,    $(OPENJ9_TOPDIR),    required)
+-$(call GetVersion, omr,      OPENJ9OMR_SHA, $(OPENJ9OMR_TOPDIR), required)
++$(call GetVersion, openjdk,  OPENJDK_SHA,   $(TOPDIR))
++$(call GetVersion, openj9,   OPENJ9_SHA,    $(OPENJ9_TOPDIR))
++$(call GetVersion, omr,      OPENJ9OMR_SHA, $(OPENJ9OMR_TOPDIR))
+ $(call GetVersion, openssl,  OPENSSL_SHA,   $(OPENSSL_DIR))
+ $(call GetVersion, vendor,   VENDOR_SHA,    $(VENDOR_TOPDIR))
+ 
diff --git a/pkgs/by-name/op/openj9/patches/21/read-truststore-from-env-jdk10.patch b/pkgs/by-name/op/openj9/patches/21/read-truststore-from-env-jdk10.patch
new file mode 100644
index 000000000000..6203064f5c06
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/read-truststore-from-env-jdk10.patch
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
diff --git a/pkgs/by-name/op/openj9/patches/21/reproducible-nls.diff b/pkgs/by-name/op/openj9/patches/21/reproducible-nls.diff
new file mode 100644
index 000000000000..4770f8b027c3
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/reproducible-nls.diff
@@ -0,0 +1,11 @@
+--- a/openj9/runtime/CMakeLists.txt
++++ b/openj9/runtime/CMakeLists.txt
+@@ -146,7 +146,7 @@ file(GLOB_RECURSE nls_files "${CMAKE_CURRENT_SOURCE_DIR}/nls/*.nls")
+ add_custom_command(
+ 	OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/nls.stamp"
+ 	DEPENDS j9nls ${nls_files}
+-	COMMAND "${Java_JAVA_EXECUTABLE}" -cp "$<TARGET_PROPERTY:j9nls,JAR_FILE>" com.ibm.oti.NLSTool.J9NLS -source "${CMAKE_CURRENT_SOURCE_DIR}"
++	COMMAND "${Java_JAVA_EXECUTABLE}" -Djava.properties.date=reproducibility -cp "$<TARGET_PROPERTY:j9nls,JAR_FILE>" com.ibm.oti.NLSTool.J9NLS -source "${CMAKE_CURRENT_SOURCE_DIR}"
+ 	COMMAND "${CMAKE_COMMAND}" -E touch "${CMAKE_CURRENT_BINARY_DIR}/nls.stamp"
+ 	COMMENT "Generating NLS files"
+ 	VERBATIM
diff --git a/pkgs/by-name/op/openj9/patches/21/reproducible-version.patch b/pkgs/by-name/op/openj9/patches/21/reproducible-version.patch
new file mode 100644
index 000000000000..67d8af5780ac
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/reproducible-version.patch
@@ -0,0 +1,11 @@
+--- a/omr/tools/compiler/scripts/generateVersion.pl
++++ b/omr/tools/compiler/scripts/generateVersion.pl
+@@ -39,7 +39,7 @@ if (defined $ENV{"TR_BUILD_NAME"}) {
+     # FIXME: try to include a workspace name too
+     # Optionally, check if the user has defined $USER_TR_VERSION, and incorporate
+     # too.
+-    my $time = POSIX::strftime("%Y%m%d_%H%M", localtime($^T));
++    my $time = POSIX::strftime("%Y%m%d_%H%M", localtime($ENV{SOURCE_DATE_EPOCH} || $^T));
+     $snapshot_name = $rel . "_" . $time . "_" . $ENV{LOGNAME};
+ }
+ 
diff --git a/pkgs/by-name/op/openj9/patches/21/swing-use-gtk-jdk13.patch b/pkgs/by-name/op/openj9/patches/21/swing-use-gtk-jdk13.patch
new file mode 100644
index 000000000000..8a1b9b6149bb
--- /dev/null
+++ b/pkgs/by-name/op/openj9/patches/21/swing-use-gtk-jdk13.patch
@@ -0,0 +1,22 @@
+--- a/src/java.desktop/share/classes/javax/swing/UIManager.java	2019-08-08 01:05:04.000000000 -0400
++++ b/src/java.desktop/share/classes/javax/swing/UIManager.java	2019-10-09 08:20:31.791606748 -0400
+@@ -660,9 +660,8 @@
+             Toolkit toolkit = Toolkit.getDefaultToolkit();
+             if (toolkit instanceof SunToolkit) {
+                 SunToolkit suntk = (SunToolkit)toolkit;
+-                String desktop = suntk.getDesktop();
+                 boolean gtkAvailable = suntk.isNativeGTKAvailable();
+-                if ("gnome".equals(desktop) && gtkAvailable) {
++                if (gtkAvailable) {
+                     return "com.sun.java.swing.plaf.gtk.GTKLookAndFeel";
+                 }
+             }
+@@ -1397,7 +1396,7 @@
+             lafName = lafData.remove("defaultlaf");
+         }
+         if (lafName == null) {
+-            lafName = getCrossPlatformLookAndFeelClassName();
++            lafName = getSystemLookAndFeelClassName();
+         }
+         lafName = swingProps.getProperty(defaultLAFKey, lafName);
+ 
diff --git a/pkgs/by-name/op/openj9/patches/25/openj9-version.diff b/pkgs/by-name/op/openj9/patches/25/openj9-version.diff
deleted file mode 100644
index 96c11ae14625..000000000000
--- a/pkgs/by-name/op/openj9/patches/25/openj9-version.diff
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/closed/OpenJ9.gmk b/closed/OpenJ9.gmk
-index cf7492a33..6c3087942 100644
---- a/closed/OpenJ9.gmk
-+++ b/closed/OpenJ9.gmk
-@@ -61,9 +61,9 @@ define ShowVersions
- 	@$(PRINTF) "    %-$(VersionLabelWidth)s - %s\n" $(VersionPairs)
- endef # ShowVersions
- 
--$(call GetVersion, openjdk,  OPENJDK_SHA,   $(TOPDIR),           required)
--$(call GetVersion, openj9,   OPENJ9_SHA,    $(OPENJ9_TOPDIR),    required)
--$(call GetVersion, omr,      OPENJ9OMR_SHA, $(OPENJ9OMR_TOPDIR), required)
-+$(call GetVersion, openjdk,  OPENJDK_SHA,   $(TOPDIR))
-+$(call GetVersion, openj9,   OPENJ9_SHA,    $(OPENJ9_TOPDIR))
-+$(call GetVersion, omr,      OPENJ9OMR_SHA, $(OPENJ9OMR_TOPDIR))
- $(call GetVersion, openssl,  OPENSSL_SHA,   $(OPENSSL_DIR))
- $(call GetVersion, vendor,   VENDOR_SHA,    $(VENDOR_TOPDIR))
- 
diff --git a/pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff b/pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff
deleted file mode 100644
index 4770f8b027c3..000000000000
--- a/pkgs/by-name/op/openj9/patches/25/reproducible-nls.diff
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/openj9/runtime/CMakeLists.txt
-+++ b/openj9/runtime/CMakeLists.txt
-@@ -146,7 +146,7 @@ file(GLOB_RECURSE nls_files "${CMAKE_CURRENT_SOURCE_DIR}/nls/*.nls")
- add_custom_command(
- 	OUTPUT "${CMAKE_CURRENT_BINARY_DIR}/nls.stamp"
- 	DEPENDS j9nls ${nls_files}
--	COMMAND "${Java_JAVA_EXECUTABLE}" -cp "$<TARGET_PROPERTY:j9nls,JAR_FILE>" com.ibm.oti.NLSTool.J9NLS -source "${CMAKE_CURRENT_SOURCE_DIR}"
-+	COMMAND "${Java_JAVA_EXECUTABLE}" -Djava.properties.date=reproducibility -cp "$<TARGET_PROPERTY:j9nls,JAR_FILE>" com.ibm.oti.NLSTool.J9NLS -source "${CMAKE_CURRENT_SOURCE_DIR}"
- 	COMMAND "${CMAKE_COMMAND}" -E touch "${CMAKE_CURRENT_BINARY_DIR}/nls.stamp"
- 	COMMENT "Generating NLS files"
- 	VERBATIM
diff --git a/pkgs/by-name/op/openj9/patches/25/reproducible-version.patch b/pkgs/by-name/op/openj9/patches/25/reproducible-version.patch
deleted file mode 100644
index 67d8af5780ac..000000000000
--- a/pkgs/by-name/op/openj9/patches/25/reproducible-version.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/omr/tools/compiler/scripts/generateVersion.pl
-+++ b/omr/tools/compiler/scripts/generateVersion.pl
-@@ -39,7 +39,7 @@ if (defined $ENV{"TR_BUILD_NAME"}) {
-     # FIXME: try to include a workspace name too
-     # Optionally, check if the user has defined $USER_TR_VERSION, and incorporate
-     # too.
--    my $time = POSIX::strftime("%Y%m%d_%H%M", localtime($^T));
-+    my $time = POSIX::strftime("%Y%m%d_%H%M", localtime($ENV{SOURCE_DATE_EPOCH} || $^T));
-     $snapshot_name = $rel . "_" . $time . "_" . $ENV{LOGNAME};
- }
- 
diff --git a/pkgs/by-name/op/openj9/sources/21.json b/pkgs/by-name/op/openj9/sources/21.json
new file mode 100644
index 000000000000..4fbe299b9756
--- /dev/null
+++ b/pkgs/by-name/op/openj9/sources/21.json
@@ -0,0 +1,21 @@
+{
+  "version": "0.53.0",
+  "openjdk": {
+    "owner": "ibmruntimes",
+    "repo": "openj9-openjdk-jdk21",
+    "tag": "openj9-0.53.0",
+    "hash": "sha256-ggR/WlcviW9blFTYyxzkBJTMpU4n+IIsGUKhdcij0BE="
+  },
+  "openj9": {
+    "owner": "eclipse-openj9",
+    "repo": "openj9",
+    "tag": "openj9-0.53.0",
+    "hash": "sha256-mLja7cm6auR8KlLQlEpA0yfQ00iJZtEnVsD3GAx3z2o="
+  },
+  "omr": {
+    "owner": "eclipse-openj9",
+    "repo": "openj9-omr",
+    "tag": "openj9-0.53.0",
+    "hash": "sha256-hFwgX3XyFnkI/F7dZi9B8FDC/ZpTqlZYgqW6llEqKzM="
+  }
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80664d02217f..554b400d32eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5169,6 +5169,9 @@ with pkgs;
   openj9_25 = openj9;
   openj9_25_headless = openj9_headless;
 
+  openj9_21 = openj9.override { majorVersion = 21; };
+  openj9_21_headless = openj9_21.override { headless = true; };
+
   openshot-qt = libsForQt5.callPackage ../applications/video/openshot-qt { };
 
   inherit (callPackage ../development/compilers/julia { })
