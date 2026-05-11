From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] openjdk8{,_headless}: 8u472-b08 -> 8u502-b01
Date: Mon, 11 May 2026 23:26:24 +0000
Message-ID: <519192.patch.5870c95dfa8e@nixpkgs.nixlore.dev>
In-Reply-To: <519192@nixpkgs.nixlore.dev>
References: <519192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519192/commits/5870c95dfa8e1bf6a838631b7ab18266143895fd
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../8/patches/fix-library-path-jdk8.patch     | 26 +++++++++++-------
 .../compilers/openjdk/8/source.json           |  4 +--
 .../development/compilers/openjdk/generic.nix | 27 +++----------------
 3 files changed, 23 insertions(+), 34 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch b/pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch
index 3780e95ea5b6..e4223717caeb 100644
--- a/pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch
+++ b/pkgs/development/compilers/openjdk/8/patches/fix-library-path-jdk8.patch
@@ -1,16 +1,24 @@
 diff --git a/hotspot/src/os/linux/vm/os_linux.cpp b/hotspot/src/os/linux/vm/os_linux.cpp
-index c477851c1b..ff5e28d95b 100644
+index 4cd90ba9..6d659c5d 100644
 --- a/hotspot/src/os/linux/vm/os_linux.cpp
 +++ b/hotspot/src/os/linux/vm/os_linux.cpp
-@@ -368,13 +368,13 @@ void os::init_system_properties_values() {
- //        ...
- //        7: The default directories, normally /lib and /usr/lib.
+@@ -364,20 +364,20 @@ void os::init_system_properties_values() {
+   //        ...
+   //        7: The default directories, normally /lib and /usr/lib.
  #if defined(AMD64) || defined(_LP64) && (defined(SPARC) || defined(PPC) || defined(S390))
--#define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
-+#define DEFAULT_LIBPATH ""
+-  #define DEFAULT_LIBPATH "/usr/lib64:/lib64:/lib:/usr/lib"
++  #define DEFAULT_LIBPATH ""
  #else
--#define DEFAULT_LIBPATH "/lib:/usr/lib"
-+#define DEFAULT_LIBPATH ""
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
  #endif
  
  // Base path of extensions installed on the system.
@@ -19,7 +27,7 @@ index c477851c1b..ff5e28d95b 100644
  #define EXTENSIONS_DIR  "/lib/ext"
  #define ENDORSED_DIR    "/lib/endorsed"
  
-@@ -437,13 +437,13 @@ void os::init_system_properties_values() {
+@@ -440,13 +440,13 @@ void os::init_system_properties_values() {
                                                       strlen(v) + 1 +
                                                       sizeof(SYS_EXT_DIR) + sizeof("/lib/") + strlen(cpu_arch) + sizeof(DEFAULT_LIBPATH) + 1,
                                                       mtInternal);
diff --git a/pkgs/development/compilers/openjdk/8/source.json b/pkgs/development/compilers/openjdk/8/source.json
index d6ef95341b3c..fc8351b58c97 100644
--- a/pkgs/development/compilers/openjdk/8/source.json
+++ b/pkgs/development/compilers/openjdk/8/source.json
@@ -1,6 +1,6 @@
 {
-  "hash": "sha256-2TN7JG42h9tYJNUzL2OLsbCWdKjWcvRf/4L9jfVfRSQ=",
+  "hash": "sha256-c86eD79qxAHswjSi+GTPPkyRAz8PRA2w+eBLRMazUik=",
   "owner": "openjdk",
   "repo": "jdk8u",
-  "rev": "refs/tags/jdk8u472-b08"
+  "rev": "refs/tags/jdk8u502-b01"
 }
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index a193c6360f58..65bed061789e 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -353,17 +353,10 @@ stdenv.mkDerivation (finalAttrs: {
         "--with-milestone=fcs"
       ]
   )
-  ++ lib.optionals (!atLeast21) (
-    if atLeast11 then
-      [
-        "--with-freetype=system"
-        "--with-harfbuzz=system"
-      ]
-    else
-      [
-        "--disable-freetype-bundling"
-      ]
-  )
+  ++ lib.optionals (!atLeast21 && atLeast11) [
+    "--with-freetype=system"
+    "--with-harfbuzz=system"
+  ]
   ++ lib.optionals atLeast11 [
     "--with-libjpeg=system"
     "--with-libpng=system"
@@ -481,18 +474,6 @@ stdenv.mkDerivation (finalAttrs: {
   + lib.optionalString atLeast25 ''
     chmod +x make/scripts/*.{template,sh,pl}
     patchShebangs --build make/scripts
-  ''
-  + lib.optionalString (!atLeast11) ''
-    # Fix build w/ glibc-2.42. Oldest backport target of this fix was
-    # JDK 11.
-    # See https://bugs.openjdk.org/browse/JDK-8354941
-    substituteInPlace \
-      hotspot/src/cpu/aarch64/vm/stubGenerator_aarch64.cpp \
-      hotspot/src/cpu/aarch64/vm/assembler_aarch64.hpp \
-      hotspot/src/cpu/aarch64/vm/assembler_aarch64.cpp \
-      hotspot/src/share/vm/opto/mulnode.cpp \
-      hotspot/src/share/vm/utilities/globalDefinitions.hpp \
-      --replace-fail "uabs" "g_uabs"
   '';
 
   installPhase = ''
