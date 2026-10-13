From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jogl: 2.4.0 -> 2.6.0
Date: Tue, 13 Oct 2026 02:11:00 +0000
Message-ID: <573448.patch.32812e2be91d@nixpkgs.nixlore.dev>
In-Reply-To: <573448@nixpkgs.nixlore.dev>
References: <573448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573448/commits/32812e2be91d71418b8ac35998133b0ba5488e8d
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jogl/package.nix              | 58 ++++++++++---------
 .../jo/jogl/zero-width-space-fix.patch        | 22 +++++++
 2 files changed, 54 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/jo/jogl/zero-width-space-fix.patch

diff --git a/pkgs/by-name/jo/jogl/package.nix b/pkgs/by-name/jo/jogl/package.nix
index d947085c0203..c3cd5adcfa69 100644
--- a/pkgs/by-name/jo/jogl/package.nix
+++ b/pkgs/by-name/jo/jogl/package.nix
@@ -2,9 +2,9 @@
   lib,
   stdenv,
   fetchgit,
+  fetchpatch2,
   ant,
-  jdk11,
-  git,
+  jdk17,
   xmlstarlet,
   stripJavaArchivesHook,
   udev,
@@ -19,37 +19,42 @@
   coreutils,
 }:
 
-let
-  version = "2.4.0";
-
-  gluegen-src = fetchgit {
-    url = "git://jogamp.org/srv/scm/gluegen.git";
-    rev = "v${version}";
-    hash = "sha256-qQzq7v2vMFeia6gXaNHS3AbOp9HhDRgISp7P++CKErA=";
-    fetchSubmodules = true;
-  };
-  jogl-src = fetchgit {
-    url = "git://jogamp.org/srv/scm/jogl.git";
-    rev = "v${version}";
-    hash = "sha256-PHDq7uFEQfJ2P0eXPUi0DGFR1ob/n5a68otgzpFnfzQ=";
-    fetchSubmodules = true;
-  };
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "jogl";
-  inherit version;
+  version = "2.6.0";
 
   srcs = [
-    gluegen-src
-    jogl-src
+    (fetchgit {
+      url = "git://jogamp.org/srv/scm/gluegen.git";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-Bvl2vZ8EjnGdG0ZVbI1YB0nfhT8ZedhRDdrjRFVMm34=";
+      fetchSubmodules = true;
+    })
+    (fetchgit {
+      url = "git://jogamp.org/srv/scm/jogl.git";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-0g8rvDLJkVIEJ7Oc4F7Aot+t3/dIme6RGEamdte8qt8=";
+      fetchSubmodules = true;
+    })
   ];
   sourceRoot = ".";
 
   unpackCmd = "cp -r $curSrc \${curSrc##*-}";
 
+  patches = [
+    (fetchpatch2 {
+      name = "fix-gcc-issue.patch";
+      url = "https://jogamp.org/cgit/jogl.git/patch/?id=d901bd308cc82e189344200cee28a79a808683c9";
+      hash = "sha256-pVvCY1AA75zXQ2/xxp3jyRTAbvnppV6MsJVmdZbLNJE=";
+      stripLen = 1;
+      extraPrefix = "jogl/";
+    })
+    ./zero-width-space-fix.patch
+  ];
+
   postPatch = ''
     substituteInPlace gluegen/src/java/com/jogamp/common/util/IOUtil.java \
-      --replace-fail '#!/bin/true' '#!${coreutils}/bin/true'
+      --replace-fail 'getExeTestShellCodeUnix("/usr/bin/true")' 'getExeTestShellCodeUnix("${coreutils}/bin/true")'
   ''
   # prevent looking for native libraries in /usr/lib
   + ''
@@ -71,8 +76,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     ant
-    jdk11
-    git
+    jdk17
     xmlstarlet
     stripJavaArchivesHook
   ];
@@ -89,6 +93,8 @@ stdenv.mkDerivation {
     libgbm
   ];
 
+  strictDeps = true;
+
   env = {
     SOURCE_LEVEL = "1.8";
     TARGET_LEVEL = "1.8";
@@ -127,4 +133,4 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
   };
-}
+})
diff --git a/pkgs/by-name/jo/jogl/zero-width-space-fix.patch b/pkgs/by-name/jo/jogl/zero-width-space-fix.patch
new file mode 100644
index 000000000000..16ff5613e213
--- /dev/null
+++ b/pkgs/by-name/jo/jogl/zero-width-space-fix.patch
@@ -0,0 +1,22 @@
+diff --git a/src/jogl/classes/com/jogamp/opengl/GLBase.java b/src/jogl/classes/com/jogamp/opengl/GLBase.java
+index a2f22a4d4..eaed5d812 100644
+--- a/jogl/src/jogl/classes/com/jogamp/opengl/GLBase.java
++++ b/jogl/src/jogl/classes/com/jogamp/opengl/GLBase.java
+@@ -650,7 +650,7 @@ public interface GLBase {
+ 
+   /**
+    * Returns the default color buffer within the current bound
+-   * {@link #getDefaultReadFramebuffer()}, i.e. GL_READ_FRAMEBUFFER​,
++   * {@link #getDefaultReadFramebuffer()}, i.e. GL_READ_FRAMEBUFFER,
+    * which will be used as the target (output) for (fragment shader) draw commands,
+    * settable via {@link GL2ES2#glDrawBuffers(int, int[], int)} or {@link GL2#glDrawBuffer(int)}.
+    * <p>
+@@ -674,7 +674,7 @@ public interface GLBase {
+ 
+   /**
+    * Returns the default color buffer within the current bound
+-   * {@link #getDefaultReadFramebuffer()}, i.e. GL_READ_FRAMEBUFFER​,
++   * {@link #getDefaultReadFramebuffer()}, i.e. GL_READ_FRAMEBUFFER,
+    * which will be used as the source for pixel reading commands,
+    * like {@link GL#glReadPixels(int, int, int, int, int, int, java.nio.Buffer) glReadPixels} etc.
+    * <p>
