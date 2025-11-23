From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] processing: 4.4.6 -> 4.4.10
Date: Sun, 23 Nov 2025 11:22:00 +0000
Message-ID: <464235.patch.c57e3b5b3f05@nixpkgs.nixlore.dev>
In-Reply-To: <464235@nixpkgs.nixlore.dev>
References: <464235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464235/commits/c57e3b5b3f05585343085d2ec91bbf3f257b1ca5
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pr/processing/fix-ant-build.patch | 80 +++++++++++++++++++
 pkgs/by-name/pr/processing/package.nix        | 11 ++-
 2 files changed, 87 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pr/processing/fix-ant-build.patch

diff --git a/pkgs/by-name/pr/processing/fix-ant-build.patch b/pkgs/by-name/pr/processing/fix-ant-build.patch
new file mode 100644
index 000000000000..3c471262873a
--- /dev/null
+++ b/pkgs/by-name/pr/processing/fix-ant-build.patch
@@ -0,0 +1,80 @@
+diff --git a/app/build.xml b/app/build.xml
+index 37aa13d03..a495b4f7e 100644
+--- a/app/build.xml
++++ b/app/build.xml
+@@ -162,6 +162,7 @@
+            encoding="UTF-8"
+            includeAntRuntime="false"
+            classpath="../core/library/core.jar;
++                      utils/library/utils.jar;
+                       lib/ant.jar;
+                       lib/ant-launcher.jar;
+                       lib/flatlaf.jar;
+diff --git a/app/utils/build.xml b/app/utils/build.xml
+new file mode 100644
+index 000000000..5a4b72e32
+--- /dev/null
++++ b/app/utils/build.xml
+@@ -0,0 +1,22 @@
++<?xml version="1.0"?>
++<project name="Processing Utils Library" default="build">
++  <target name="compile" description="Compile sources">
++    <mkdir dir="bin" />
++    <javac source="17"
++           target="17"
++           srcdir="src" destdir="bin"
++           encoding="UTF-8"
++           includeAntRuntime="false"
++           nowarn="true">
++    </javac>
++  </target>
++
++  <target name="build" depends="compile" description="Build utils library">
++    <jar basedir="bin" destfile="library/utils.jar" />
++  </target>
++
++  <target name="clean" description="Clean the build directories">
++    <delete dir="bin" />
++    <delete file="library/utils.jar" />
++  </target>
++</project>
+diff --git a/build/build.xml b/build/build.xml
+index f1247b511..2f1f22128 100644
+--- a/build/build.xml
++++ b/build/build.xml
+@@ -191,6 +191,7 @@
+   <!-- also need to copy these to the bundleapp task for macos -->
+   <fileset dir=".." id="runtime.jars">
+     <include name="app/pde.jar" />
++    <include name="app/utils/library/utils.jar" />
+     <include name="app/lib/jna.jar" />
+     <include name="app/lib/jna-platform.jar" />
+     <include name="app/lib/ant.jar" />
+@@ -294,6 +295,7 @@
+ 
+   <target name="subprojects-clean">
+     <subant buildpath="../core" target="clean"/>
++    <subant buildpath="../app/utils" target="clean"/>
+     <subant buildpath="../app" target="clean"/>
+     <subant buildpath="../java/libraries/dxf" target="clean"/>
+     <subant buildpath="../java/libraries/io" target="clean"/>
+@@ -315,6 +317,7 @@
+ 
+   <target name="subprojects-build">
+     <subant buildpath="../core" target="build"/>
++    <subant buildpath="../app/utils" target="build"/>
+     <subant buildpath="../app" target="build"/>
+     <subant buildpath="../java/libraries/dxf" target="build"/>
+     <subant buildpath="../java/libraries/net" target="build"/>
+diff --git a/java/build.xml b/java/build.xml
+index ca2e32f4f..5aeae7ac8 100644
+--- a/java/build.xml
++++ b/java/build.xml
+@@ -97,6 +97,7 @@
+     <pathelement location="../app/lib/apple.jar" />
+     <pathelement location="../app/lib/jna.jar" />
+     <pathelement location="../app/lib/jna-platform.jar" />
++    <pathelement location="../app/utils/library/utils.jar" />
+ 
+     <pathelement location="mode/antlr-4.7.2-complete.jar" />
+     <pathelement location="mode/classpath-explorer-1.0.jar" />
diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index 8e54914698e4..01573a7ab31a 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -17,7 +17,7 @@
 }:
 let
   jdk = jdk17;
-  buildNumber = "1306";
+  buildNumber = "1310";
   vaqua = fetchurl {
     name = "VAqua9.jar";
     url = "https://violetlib.org/release/vaqua/9/VAqua9.jar";
@@ -62,18 +62,21 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "processing";
-  version = "4.4.6";
+  version = "4.4.10";
 
   src = fetchFromGitHub {
     owner = "processing";
     repo = "processing4";
     rev = "processing-${buildNumber}-${version}";
-    sha256 = "sha256-dqBJeDnQEDDJ1TAZqwbPU8Arsecf9iv1T311bFIBO4w=";
+    sha256 = "sha256-u2wQl/VGCNJPd+k3DX2eW7gkA/RARMTSNGcoQuS/Oh8=";
   };
 
   # Processing did not update the todo.txt file before tagging this release, so
   # the "revision-check" Ant target fails.
-  patches = [ ./disable-revision-check.patch ];
+  patches = [
+    ./disable-revision-check.patch
+    ./fix-ant-build.patch
+  ];
 
   nativeBuildInputs = [
     ant
