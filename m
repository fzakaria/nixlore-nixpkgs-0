From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libbluray: use minimal jdk
Date: Thu, 29 Jan 2026 00:24:03 +0000
Message-ID: <484913.patch.4526bfe5f768@nixpkgs.nixlore.dev>
In-Reply-To: <484913@nixpkgs.nixlore.dev>
References: <484913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484913/commits/4526bfe5f7687b07e868dcb03187a32eca822bac
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray/package.nix | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 5e6fc44f0581..ec990c182410 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -7,7 +7,8 @@
   meson,
   ninja,
   withJava ? false,
-  jdk21, # Newer JDK's depend on a release with a fix for https://code.videolan.org/videolan/libbluray/-/issues/46
+  jdk21_headless,
+  jre21_minimal, # Newer JDK's depend on a release with a fix for https://code.videolan.org/videolan/libbluray/-/issues/46
   ant,
   stripJavaArchivesHook,
   withAACS ? false,
@@ -24,6 +25,18 @@
 # Info on how to use:
 # https://wiki.archlinux.org/index.php/BluRay
 
+let
+  jre = jre21_minimal.override {
+    modules = [
+      "java.base"
+      "java.datatransfer"
+      "java.desktop"
+      "java.rmi"
+      "java.xml"
+    ];
+    jdk = jdk21_headless;
+  };
+in
 stdenv.mkDerivation rec {
   pname = "libbluray";
   version = "1.4.0";
@@ -47,7 +60,7 @@ stdenv.mkDerivation rec {
     pkg-config
   ]
   ++ lib.optionals withJava [
-    jdk21
+    jdk21_headless
     ant
     stripJavaArchivesHook
   ];
@@ -66,7 +79,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags =
     lib.optional (!withJava) "-Dbdj_jar=disabled"
-    ++ lib.optional withJava "-Djdk_home=${jdk21.home}"
+    ++ lib.optional withJava "-Djdk_home=${jre.home}"
     ++ lib.optional (!withMetadata) "-dlibxml2=disabled"
     ++ lib.optional (!withFonts) "-Dfreetype=disabled";
 
