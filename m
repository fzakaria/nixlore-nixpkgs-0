From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mkgmap, mkgmap-splitter: regenerate patches
Date: Sat, 31 Jan 2026 19:39:43 +0000
Message-ID: <485710.patch.5473a77a9db1@nixpkgs.nixlore.dev>
In-Reply-To: <485710@nixpkgs.nixlore.dev>
References: <485710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485710/commits/5473a77a9db16c8e6cb823a2a4372c117ab6a2db
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mk/mkgmap-splitter/build.xml.patch        | 10 ++++----
 pkgs/by-name/mk/mkgmap/build.xml.patch        | 24 +++++++++----------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/mk/mkgmap-splitter/build.xml.patch b/pkgs/by-name/mk/mkgmap-splitter/build.xml.patch
index 1fb0a14ef4c3..9b0db9c58a94 100644
--- a/pkgs/by-name/mk/mkgmap-splitter/build.xml.patch
+++ b/pkgs/by-name/mk/mkgmap-splitter/build.xml.patch
@@ -1,5 +1,5 @@
---- a/build.xml	(revision 597)
-+++ a/build.xml	(working copy)
+--- a/build.xml	2026-02-10 03:53:33.129313250 +0200
++++ b/build.xml	2026-02-10 03:53:36.908100965 +0200
 @@ -212,7 +212,7 @@
  		</propertyfile>
  	</target>
@@ -9,7 +9,7 @@
      <javac srcdir="${src}" destdir="${build.classes}" debug="yes" includeantruntime="false">
        <include name="**/*.java"/>
        <classpath refid="classpath"/>
-@@ -219,7 +219,7 @@
+@@ -222,7 +222,7 @@
      </javac>
    </target>
  
@@ -18,7 +18,7 @@
      <javac srcdir="${test}" destdir="${build.test-classes}" debug="yes" includeantruntime="false">
        <include name="**/*.java"/>
        <classpath refid="test.classpath"/>
-@@ -324,7 +324,7 @@
+@@ -330,7 +330,7 @@
  	</target>
  
  	<!-- Main -->
@@ -27,7 +27,7 @@
      <copy todir="${build.classes}">
        <fileset dir="${resources}">
          <include name="*.properties"/>
-@@ -349,7 +349,7 @@
+@@ -355,7 +355,7 @@
  			ignoreerrors="true"/>
  	</target>
   
diff --git a/pkgs/by-name/mk/mkgmap/build.xml.patch b/pkgs/by-name/mk/mkgmap/build.xml.patch
index 567c0d5586f8..bd1d9ab19c0e 100644
--- a/pkgs/by-name/mk/mkgmap/build.xml.patch
+++ b/pkgs/by-name/mk/mkgmap/build.xml.patch
@@ -1,29 +1,29 @@
---- a/build.xml	(revision 4555)
-+++ a/build.xml	(working copy)
-@@ -228,7 +228,7 @@
+--- a/build.xml
++++ b/build.xml
+@@ -228,8 +228,7 @@
  	</target>
- 
+
  	<!-- Compile the product itself (no tests). -->
 -	<target name="compile" depends="prepare, resolve-compile"
-+	<target name="compile" depends="prepare"
- 					description="main compilation">
- 
+-					description="main compilation">
++	<target name="compile" depends="prepare" description="main compilation">
+
  		<javac srcdir="${src}" destdir="${build.classes}" encoding="utf-8" debug="true" includeantruntime="false">
-@@ -263,7 +263,7 @@
+ 			<include name="**/*.java" />
+@@ -264,7 +263,7 @@
  	</target>
- 
+
  	<!-- Compile the test classes -->
 -	<target name="build-test" depends="build, resolve-test">
 +	<target name="build-test" depends="build">
  		<mkdir dir="${build.test}" />
  		<javac srcdir="${test}" destdir="${build.test}" encoding="utf-8" debug="true" includeantruntime="false">
  			<include name="**/*.java" />
-@@ -271,7 +271,7 @@
+@@ -275,7 +274,7 @@
  		</javac>
  	</target>
- 
+
 -	<target name="test" depends="build-test, obtain-test-input-files" description="Run the junit tests">
 +	<target name="test" depends="build-test" description="Run the junit tests">
  		<mkdir dir="tmp/report"/>
  		<junit printsummary="yes" failureproperty="junit.failure" forkmode="once">
- 
