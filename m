From: "Rasheeq Azad" <rasheeqhere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] java-language-server: avoid using jlink
Date: Sat, 20 Dec 2025 01:35:03 +0000
Message-ID: <472570.patch.530bd349d653@nixpkgs.nixlore.dev>
In-Reply-To: <472570@nixpkgs.nixlore.dev>
References: <472570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472570/commits/530bd349d6531437b6dc9900375734b2ce5c355b
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcode the path to the JDK's java executable in the launch scripts.
Have the build scripts entirely skip using jlink.

This package uses jlink to bundle a Java runtime with its installed
files. This runtime is not complete, and it can't compile user programs
that try to use pieces of the JDK that aren't included (see e.g.
georgewfraser/java-language-server#124).

Upstream, attempts have been made to use the user's JDK instead of the
bundled one to avoid this problem (e.g.
georgewfraser/java-language-server#129). These have been reverted since
this package mucks around with the compiler's internals and thus can
crash in the face of version mismatches.

Nixpkgs has a better option: we can "statically link" this package
against the full JDK used to build it. This allows user code to access a
full JDK while also ensuring that this package can always find its JDK.
---
 .../ja/java-language-server/package.nix       | 52 +++++++------------
 .../java-language-server/use-full-jdk.patch   | 30 +++++++++++
 2 files changed, 49 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/ja/java-language-server/use-full-jdk.patch

diff --git a/pkgs/by-name/ja/java-language-server/package.nix b/pkgs/by-name/ja/java-language-server/package.nix
index afcf58970e4e..9dab733b5def 100644
--- a/pkgs/by-name/ja/java-language-server/package.nix
+++ b/pkgs/by-name/ja/java-language-server/package.nix
@@ -6,18 +6,6 @@
   maven,
   makeWrapper,
 }:
-
-let
-  platform =
-    if stdenv.hostPlatform.isLinux then
-      "linux"
-    else if stdenv.hostPlatform.isDarwin then
-      "mac"
-    else if stdenv.hostPlatform.isWindows then
-      "windows"
-    else
-      throw "unsupported platform";
-in
 maven.buildMavenPackage {
   pname = "java-language-server";
   version = "0.2.46";
@@ -34,34 +22,32 @@ maven.buildMavenPackage {
   mvnJdk = jdk_headless;
   mvnHash = "sha256-2uthmSjFQ43N5lgV11DsxuGce+ZptZsmRLTgjDo0M2w=";
 
-  nativeBuildInputs = [
-    jdk_headless
-    makeWrapper
-  ];
+  nativeBuildInputs = [ makeWrapper ];
 
   dontConfigure = true;
-  preBuild = ''
-    jlink \
-      ${
-        lib.optionalString (!stdenv.hostPlatform.isDarwin) "--module-path './jdks/${platform}/jdk-13/jmods'"
-      } \
-      --add-modules java.base,java.compiler,java.logging,java.sql,java.xml,jdk.compiler,jdk.jdi,jdk.unsupported,jdk.zipfs \
-      --output dist/${platform} \
-      --no-header-files \
-      --no-man-pages \
-      --compress 2
-  '';
-
   doCheck = false;
-
+  platform =
+    if stdenv.hostPlatform.isLinux then
+      "linux"
+    else if stdenv.hostPlatform.isDarwin then
+      "mac"
+    else if stdenv.hostPlatform.isWindows then
+      "windows"
+    else
+      throw "unsupported platform";
+  patches = [ ./use-full-jdk.patch ];
+  postBuild = ''
+    java=${lib.escapeShellArg (lib.getExe jdk_headless)}
+    substituteInPlace dist/launch_*.sh --subst-var-by java "''${java@Q}"
+  '';
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/share/java/java-language-server
-    cp -r dist/classpath dist/*${platform}* $out/share/java/java-language-server
+    mkdir -p "$out/libexec/java-language-server"
+    cp -r dist/classpath dist/*"$platform"* "$out/libexec/java-language-server"
 
-    # a link is not used as lang_server_${platform}.sh makes use of "dirname $0" to access other files
-    makeWrapper $out/share/java/java-language-server/lang_server_${platform}.sh $out/bin/java-language-server
+    # a link is not used as lang_server_$platform.sh makes use of "dirname $0" to access other files
+    makeWrapper "$out/libexec/java-language-server/lang_server_$platform.sh" "$out/bin/java-language-server"
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/ja/java-language-server/use-full-jdk.patch b/pkgs/by-name/ja/java-language-server/use-full-jdk.patch
new file mode 100644
index 000000000000..9a4bcd348718
--- /dev/null
+++ b/pkgs/by-name/ja/java-language-server/use-full-jdk.patch
@@ -0,0 +1,30 @@
+diff --git a/dist/launch_linux.sh b/dist/launch_linux.sh
+index 460fe5d..d38b4f7 100755
+--- a/dist/launch_linux.sh
++++ b/dist/launch_linux.sh
+@@ -10,4 +10,4 @@ JLINK_VM_OPTIONS="\
+ --add-opens jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED"
+ DIR=`dirname $0`
+ CLASSPATH_OPTIONS="-classpath $DIR/classpath/gson-2.8.9.jar:$DIR/classpath/protobuf-java-3.19.6.jar:$DIR/classpath/java-language-server.jar"
+-$DIR/linux/bin/java $JLINK_VM_OPTIONS $CLASSPATH_OPTIONS $@
++@java@ $JLINK_VM_OPTIONS $CLASSPATH_OPTIONS $@
+diff --git a/dist/launch_mac.sh b/dist/launch_mac.sh
+index d507fd2..d38b4f7 100755
+--- a/dist/launch_mac.sh
++++ b/dist/launch_mac.sh
+@@ -10,4 +10,4 @@ JLINK_VM_OPTIONS="\
+ --add-opens jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED"
+ DIR=`dirname $0`
+ CLASSPATH_OPTIONS="-classpath $DIR/classpath/gson-2.8.9.jar:$DIR/classpath/protobuf-java-3.19.6.jar:$DIR/classpath/java-language-server.jar"
+-$DIR/mac/bin/java $JLINK_VM_OPTIONS $CLASSPATH_OPTIONS $@
++@java@ $JLINK_VM_OPTIONS $CLASSPATH_OPTIONS $@
+diff --git a/dist/launch_windows.sh b/dist/launch_windows.sh
+index 612731c..070803d 100644
+--- a/dist/launch_windows.sh
++++ b/dist/launch_windows.sh
+@@ -10,4 +10,4 @@ JLINK_VM_OPTIONS="\
+ --add-opens jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED"
+ DIR=`dirname $0`
+ CLASSPATH_OPTIONS="-classpath $DIR/classpath/gson-2.8.9.jar;$DIR/classpath/protobuf-java-3.19.6.jar;$DIR/classpath/java-language-server.jar"
+-$DIR/windows/bin/java $JLINK_VM_OPTIONS $CLASSPATH_OPTIONS $@
++@java@ $JLINK_VM_OPTIONS $CLASSPATH_OPTIONS $@
