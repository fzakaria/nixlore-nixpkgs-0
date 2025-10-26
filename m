From: "Chris Hodapp" <chris@hodapp.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libbluray: 1.3.4 -> 1.4.0
Date: Sun, 26 Oct 2025 03:39:22 +0000
Message-ID: <455710.patch.5425b309461e@nixpkgs.nixlore.dev>
In-Reply-To: <455710@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710/commits/5425b309461e1d7b72252fd48b50a01f8f04da37
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates libbluray from version 1.3.4 to the latest v1.4.0. This
change is a bit more consequential than a typical version bump because
the underlying project switched from building with autotools to building
with meson in this release. Also, the underlying project is now
compatible with JDK 21, so the JDK version has been bumped.
Unfortunately, stable libbluray is not yet compatible with JDK 25
(changes that should hopefully make this work have been merged to their
mainline branch, but as of yet, no release has been made).

This change also introduces a new alternate version of libbluray into
nixpkgs, `libbluray-full`, which adds in all of the optional
dependencies, such as Java and libaacs. Nearly ten years ago, these
dependencies were removed from the default version of the package
because eelco didn't appreciate that a JDK was being installed on his
system, thus inflating the his closure. Although it is outside the scope
of this change, adding a "full" version of libbluray to nixpkgs should
allow downstream packages to consume it in the future and provide users
with full blu-ray support without having to build many of their packages
from scratch.
---
 pkgs/by-name/li/libbluray-full/package.nix |  8 +++++
 pkgs/by-name/li/libbluray/package.nix      | 34 ++++++++++++++--------
 2 files changed, 30 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/li/libbluray-full/package.nix

diff --git a/pkgs/by-name/li/libbluray-full/package.nix b/pkgs/by-name/li/libbluray-full/package.nix
new file mode 100644
index 000000000000..ee6459ee568b
--- /dev/null
+++ b/pkgs/by-name/li/libbluray-full/package.nix
@@ -0,0 +1,8 @@
+{
+  callPackage,
+}:
+callPackage ../libbluray/package.nix {
+  withAACS = true;
+  withBDplus = true;
+  withJava = true;
+}
diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index b65ebdf349e3..34e40ef20c62 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -1,12 +1,14 @@
 {
   lib,
+  callPackage,
   stdenv,
   fetchurl,
   pkg-config,
   fontconfig,
-  autoreconfHook,
+  meson,
+  ninja,
   withJava ? false,
-  jdk17,
+  jdk21_headless, # Newer JDK's depend on a release with a fix for https://code.videolan.org/videolan/libbluray/-/issues/46
   ant,
   stripJavaArchivesHook,
   withAACS ? false,
@@ -24,19 +26,20 @@
 
 stdenv.mkDerivation rec {
   pname = "libbluray";
-  version = "1.3.4";
+  version = "1.4.0";
 
   src = fetchurl {
-    url = "https://get.videolan.org/libbluray/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-R4/9aKD13ejvbKmJt/A1taCiLFmRQuXNP/ewO76+Xys=";
+    url = "https://get.videolan.org/libbluray/${version}/${pname}-${version}.tar.xz";
+    hash = "sha256-d5N7rwfq3aSysxHPOvTFAmnS6jFlBB9YQ9lkdsTJJ3c=";
   };
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
-    autoreconfHook
   ]
   ++ lib.optionals withJava [
-    jdk17
+    jdk21_headless
     ant
     stripJavaArchivesHook
   ];
@@ -49,15 +52,15 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = lib.optional withAACS libaacs;
 
-  env.JAVA_HOME = lib.optionalString withJava jdk17.home; # Fails at runtime without this
+  env.JAVA_HOME = lib.optionalString withJava jdk21_headless.home; # Fails at runtime without this
   env.NIX_LDFLAGS =
     lib.optionalString withAACS "-L${libaacs}/lib -laacs"
     + lib.optionalString withBDplus " -L${libbdplus}/lib -lbdplus";
 
-  configureFlags =
-    lib.optional (!withJava) "--disable-bdjava-jar"
-    ++ lib.optional (!withMetadata) "--without-libxml2"
-    ++ lib.optional (!withFonts) "--without-freetype";
+  mesonFlags =
+    lib.optional (!withJava) "-Dbdj_jar=disabled"
+    ++ lib.optional (!withMetadata) "-dlibxml2=disabled"
+    ++ lib.optional (!withFonts) "-Dfreetype=disabled";
 
   meta = with lib; {
     homepage = "http://www.videolan.org/developers/libbluray.html";
@@ -66,4 +69,11 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = platforms.unix;
   };
+
+  passthru = {
+    tests = {
+      # Verify the "full" package when verifying changes to this package
+      full = callPackage ../libbluray-full/package.nix { };
+    };
+  };
 }
