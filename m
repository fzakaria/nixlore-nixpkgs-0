From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] java-cup: rename from javaCup
Date: Sun, 08 Feb 2026 11:58:43 +0000
Message-ID: <488292.patch.2862a4d013f9@nixpkgs.nixlore.dev>
In-Reply-To: <488292@nixpkgs.nixlore.dev>
References: <488292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488292/commits/2862a4d013f91090f99df8de6f5e4c4ff2b5514d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream package is called java-cup: http://www2.cs.tum.edu/projects/cup/releases/
---
 ...cup-0.11b_beta20160615-build-xml-git.patch | 38 ++++++++++++
 pkgs/by-name/ja/java-cup/package.nix          | 59 +++++++++++++++++++
 ...cup-0.11b_beta20160615-build-xml-git.patch | 38 ------------
 pkgs/by-name/ja/javaCup/package.nix           | 59 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 98 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/ja/java-cup/javacup-0.11b_beta20160615-build-xml-git.patch
 create mode 100644 pkgs/by-name/ja/java-cup/package.nix
 delete mode 100644 pkgs/by-name/ja/javaCup/javacup-0.11b_beta20160615-build-xml-git.patch
 delete mode 100644 pkgs/by-name/ja/javaCup/package.nix

diff --git a/pkgs/by-name/ja/java-cup/javacup-0.11b_beta20160615-build-xml-git.patch b/pkgs/by-name/ja/java-cup/javacup-0.11b_beta20160615-build-xml-git.patch
new file mode 100644
index 000000000000..f2054ee9d4d3
--- /dev/null
+++ b/pkgs/by-name/ja/java-cup/javacup-0.11b_beta20160615-build-xml-git.patch
@@ -0,0 +1,38 @@
+--- javacup/build.xml.orig	2016-06-15 07:10:15.000000000 -0300
++++ javacup/build.xml	2016-07-17 08:46:46.632722844 -0300
+@@ -21,26 +21,6 @@
+     <mkdir dir="${dist}" />
+     <loadfile property="cupversion" srcFile="version.txt" failonerror="false" />
+     <property name="cupversion" value="custombuild" unless:set="cupversion"/>
+-    <exec executable="git" outputproperty="gitversion">
+-      <arg value="log"/>
+-      <arg value="-1"/>
+-      <arg value="--format=%h"/>
+-    </exec>
+-    <exec executable="git" outputproperty="changed">
+-      <arg value="status"/>
+-      <arg value="--porcelain"/>
+-      <redirector>
+-	<outputfilterchain>
+-	<linecontainsregexp>
+-	  <regexp pattern='^M.*'/>
+-	</linecontainsregexp>
+-	<tokenfilter>
+-	  <replaceregex pattern=".*" replace="modifications based on "/>
+-	</tokenfilter>
+-	</outputfilterchain>
+-	</redirector>
+-    </exec>
+-    <property name="svnversion">${changed}${gitversion}</property>
+   </target>
+ 
+   <property environment="env" />
+@@ -79,7 +59,7 @@
+     <copy todir="${java}"><fileset dir="${src}"></fileset></copy>
+     <replace file="${java}/java_cup/version.java"
+        token="+ version_str"
+-       value='+ "v0.11b ${cupversion} (GIT ${svnversion})"'>
++       value='+ "v0.11b ${cupversion}"'>
+     </replace>
+     <javac srcdir="${java}" destdir="${classes}" verbose="off" listfiles="off" debug="on" source="1.8" target="1.8">
+       <classpath refid="libraries"/>
diff --git a/pkgs/by-name/ja/java-cup/package.nix b/pkgs/by-name/ja/java-cup/package.nix
new file mode 100644
index 000000000000..c91666c67808
--- /dev/null
+++ b/pkgs/by-name/ja/java-cup/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ant,
+  jdk8,
+  makeWrapper,
+  stripJavaArchivesHook,
+}:
+let
+  jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "java-cup";
+  version = "11b-20160615";
+
+  src = fetchurl {
+    url = "http://www2.cs.tum.edu/projects/cup/releases/java-cup-src-${finalAttrs.version}.tar.gz";
+    hash = "sha256-4OdzYG5FzhqorROD5jk9U+2dzyhh5D76gZT1Z+kdv/o=";
+  };
+
+  sourceRoot = ".";
+
+  patches = [ ./javacup-0.11b_beta20160615-build-xml-git.patch ];
+
+  nativeBuildInputs = [
+    ant
+    jdk
+    makeWrapper
+    stripJavaArchivesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ant
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/java-cup-11b.jar -t $out/share/java-cup
+    install -Dm644 dist/java-cup-11b-runtime.jar -t $out/share/java
+
+    makeWrapper ${jdk.jre}/bin/java $out/bin/javacup \
+        --add-flags "-jar $out/share/java-cup/java-cup-11b.jar"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "LALR parser generator for Java";
+    homepage = "http://www2.cs.tum.edu/projects/cup/";
+    license = lib.licenses.mit;
+    mainProgram = "javacup";
+    maintainers = [ lib.maintainers.romildo ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ja/javaCup/javacup-0.11b_beta20160615-build-xml-git.patch b/pkgs/by-name/ja/javaCup/javacup-0.11b_beta20160615-build-xml-git.patch
deleted file mode 100644
index f2054ee9d4d3..000000000000
--- a/pkgs/by-name/ja/javaCup/javacup-0.11b_beta20160615-build-xml-git.patch
+++ /dev/null
@@ -1,38 +0,0 @@
---- javacup/build.xml.orig	2016-06-15 07:10:15.000000000 -0300
-+++ javacup/build.xml	2016-07-17 08:46:46.632722844 -0300
-@@ -21,26 +21,6 @@
-     <mkdir dir="${dist}" />
-     <loadfile property="cupversion" srcFile="version.txt" failonerror="false" />
-     <property name="cupversion" value="custombuild" unless:set="cupversion"/>
--    <exec executable="git" outputproperty="gitversion">
--      <arg value="log"/>
--      <arg value="-1"/>
--      <arg value="--format=%h"/>
--    </exec>
--    <exec executable="git" outputproperty="changed">
--      <arg value="status"/>
--      <arg value="--porcelain"/>
--      <redirector>
--	<outputfilterchain>
--	<linecontainsregexp>
--	  <regexp pattern='^M.*'/>
--	</linecontainsregexp>
--	<tokenfilter>
--	  <replaceregex pattern=".*" replace="modifications based on "/>
--	</tokenfilter>
--	</outputfilterchain>
--	</redirector>
--    </exec>
--    <property name="svnversion">${changed}${gitversion}</property>
-   </target>
- 
-   <property environment="env" />
-@@ -79,7 +59,7 @@
-     <copy todir="${java}"><fileset dir="${src}"></fileset></copy>
-     <replace file="${java}/java_cup/version.java"
-        token="+ version_str"
--       value='+ "v0.11b ${cupversion} (GIT ${svnversion})"'>
-+       value='+ "v0.11b ${cupversion}"'>
-     </replace>
-     <javac srcdir="${java}" destdir="${classes}" verbose="off" listfiles="off" debug="on" source="1.8" target="1.8">
-       <classpath refid="libraries"/>
diff --git a/pkgs/by-name/ja/javaCup/package.nix b/pkgs/by-name/ja/javaCup/package.nix
deleted file mode 100644
index c91666c67808..000000000000
--- a/pkgs/by-name/ja/javaCup/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  ant,
-  jdk8,
-  makeWrapper,
-  stripJavaArchivesHook,
-}:
-let
-  jdk = jdk8; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "java-cup";
-  version = "11b-20160615";
-
-  src = fetchurl {
-    url = "http://www2.cs.tum.edu/projects/cup/releases/java-cup-src-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4OdzYG5FzhqorROD5jk9U+2dzyhh5D76gZT1Z+kdv/o=";
-  };
-
-  sourceRoot = ".";
-
-  patches = [ ./javacup-0.11b_beta20160615-build-xml-git.patch ];
-
-  nativeBuildInputs = [
-    ant
-    jdk
-    makeWrapper
-    stripJavaArchivesHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-    ant
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 dist/java-cup-11b.jar -t $out/share/java-cup
-    install -Dm644 dist/java-cup-11b-runtime.jar -t $out/share/java
-
-    makeWrapper ${jdk.jre}/bin/java $out/bin/javacup \
-        --add-flags "-jar $out/share/java-cup/java-cup-11b.jar"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "LALR parser generator for Java";
-    homepage = "http://www2.cs.tum.edu/projects/cup/";
-    license = lib.licenses.mit;
-    mainProgram = "javacup";
-    maintainers = [ lib.maintainers.romildo ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..c4de6d096645 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -891,6 +891,7 @@ mapAliases {
   jami-client-qt = throw "'jami-client-qt' has been renamed to/replaced by 'jami-client'"; # Converted to throw 2025-10-27
   jami-daemon = throw "'jami-daemon' has been renamed to/replaced by 'jami.daemon'"; # Converted to throw 2025-10-27
   jarowinkler-cpp = throw "'jarowinkler-cpp' has been removed because it was deprecated and archived upstream. Consider using 'rapidfuzz-cpp' instead"; # Added 2026-01-15
+  javaCup = warnAlias "'javaCup' has been renamed to 'java-cup'" java-cup; # Added 2026-02-08
   jdk23 = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
   jdk23_headless = throw "OpenJDK 23 was removed as it has reached its end of life"; # Added 2025-11-04
   jdk24 = throw "OpenJDK 24 was removed as it has reached its end of life"; # Added 2025-10-04
