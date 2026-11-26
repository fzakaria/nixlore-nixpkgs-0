From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ant: add regression test for JDK detection
Date: Thu, 26 Nov 2026 09:01:05 +0000
Message-ID: <593503.patch.68560a55a4cf@nixpkgs.nixlore.dev>
In-Reply-To: <593503@nixpkgs.nixlore.dev>
References: <593503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593503/commits/68560a55a4cfccf5b70629b0914f716ee538c5dc
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ant/package.nix               | 26 +++++++++++++++++++
 .../an/ant/tests/javac-jdk8/Hello.java        |  5 ++++
 .../by-name/an/ant/tests/javac-jdk8/build.xml |  7 +++++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/an/ant/tests/javac-jdk8/Hello.java
 create mode 100644 pkgs/by-name/an/ant/tests/javac-jdk8/build.xml

diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index 701ade5477f3..9292b832f85d 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -7,6 +7,9 @@
   coreutils,
   gitUpdater,
   versionCheckHook,
+  runCommand,
+  testers,
+  writeText,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -102,6 +105,29 @@ stdenv.mkDerivation (finalAttrs: {
       rev-prefix = "rel/";
       url = "https://gitbox.apache.org/repos/asf/ant";
     };
+    tests.javac-jdk8 =
+      # Regression test for the ant launcher: it must run the JVM from
+      # $JAVA_HOME/bin.  Upstream's bin/ant prefers $JAVA_HOME/jre/bin/java
+      # when it exists, which is the case for all openjdk < 11 in nixpkgs
+      # (their jre output is linked into the JDK).  Running that JVM makes
+      # java.home resolve into the JRE, where the launcher cannot find
+      # tools.jar, so <javac> fails with "Unable to find a javac compiler".
+      testers.testEqualContents {
+        assertion = "can compile and run a Java file with the JDK given via JAVA_HOME";
+        expected = writeText "expected" "Hello from ant!\n";
+        actual =
+          runCommand "actual"
+            {
+              nativeBuildInputs = [ finalAttrs.finalPackage ];
+              src = ./tests/javac-jdk8;
+              env.JAVA_HOME = jdk8.home;
+            }
+            ''
+              cp -a $src/* .
+              ant
+              ${jdk8.jre}/bin/java -cp build Hello > $out
+            '';
+      };
   };
 
   meta = {
diff --git a/pkgs/by-name/an/ant/tests/javac-jdk8/Hello.java b/pkgs/by-name/an/ant/tests/javac-jdk8/Hello.java
new file mode 100644
index 000000000000..b5806413a8a8
--- /dev/null
+++ b/pkgs/by-name/an/ant/tests/javac-jdk8/Hello.java
@@ -0,0 +1,5 @@
+public class Hello {
+    public static void main(String[] args) {
+        System.out.println("Hello from ant!");
+    }
+}
diff --git a/pkgs/by-name/an/ant/tests/javac-jdk8/build.xml b/pkgs/by-name/an/ant/tests/javac-jdk8/build.xml
new file mode 100644
index 000000000000..542193dcb9bc
--- /dev/null
+++ b/pkgs/by-name/an/ant/tests/javac-jdk8/build.xml
@@ -0,0 +1,7 @@
+<?xml version="1.0"?>
+<project name="ant-javac-test" default="compile">
+  <target name="compile">
+    <mkdir dir="build"/>
+    <javac srcdir="." destdir="build"/>
+  </target>
+</project>
