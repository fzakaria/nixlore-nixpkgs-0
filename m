From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mkgmap-splitter: migrate to by-name
Date: Sat, 31 Jan 2026 19:39:40 +0000
Message-ID: <485710.patch.662079646ef2@nixpkgs.nixlore.dev>
In-Reply-To: <485710@nixpkgs.nixlore.dev>
References: <485710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485710/commits/662079646ef2c295a97d159b1400b1d0a75e499b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/mkgmap/splitter/build.xml.patch      |  38 ------
 .../misc/mkgmap/splitter/default.nix          | 115 ------------------
 .../mkgmap/splitter/fix-failing-test.patch    |  11 --
 .../misc/mkgmap/splitter/testinputs.nix       |  20 ---
 .../mk/mkgmap-splitter/build.xml.patch        |  38 ++++++
 .../mk/mkgmap-splitter/fix-failing-test.patch |  11 ++
 pkgs/by-name/mk/mkgmap-splitter/package.nix   | 115 ++++++++++++++++++
 .../by-name/mk/mkgmap-splitter/testinputs.nix |  20 +++
 pkgs/by-name/mk/mkgmap-splitter/update.sh     |   7 ++
 pkgs/top-level/all-packages.nix               |   2 -
 10 files changed, 191 insertions(+), 186 deletions(-)
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/build.xml.patch
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/default.nix
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch
 delete mode 100644 pkgs/applications/misc/mkgmap/splitter/testinputs.nix
 create mode 100644 pkgs/by-name/mk/mkgmap-splitter/build.xml.patch
 create mode 100644 pkgs/by-name/mk/mkgmap-splitter/fix-failing-test.patch
 create mode 100644 pkgs/by-name/mk/mkgmap-splitter/package.nix
 create mode 100644 pkgs/by-name/mk/mkgmap-splitter/testinputs.nix
 create mode 100755 pkgs/by-name/mk/mkgmap-splitter/update.sh

diff --git a/pkgs/applications/misc/mkgmap/splitter/build.xml.patch b/pkgs/applications/misc/mkgmap/splitter/build.xml.patch
deleted file mode 100644
index 1fb0a14ef4c3..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/build.xml.patch
+++ /dev/null
@@ -1,38 +0,0 @@
---- a/build.xml	(revision 597)
-+++ a/build.xml	(working copy)
-@@ -212,7 +212,7 @@
- 		</propertyfile>
- 	</target>
- 
--  <target name="compile" depends="prepare, resolve-compile" description="main compilation">
-+  <target name="compile" depends="prepare" description="main compilation">
-     <javac srcdir="${src}" destdir="${build.classes}" debug="yes" includeantruntime="false">
-       <include name="**/*.java"/>
-       <classpath refid="classpath"/>
-@@ -219,7 +219,7 @@
-     </javac>
-   </target>
- 
--  <target name="compile.tests" depends="prepare, resolve-test" description="test compilation">
-+  <target name="compile.tests" depends="prepare" description="test compilation">
-     <javac srcdir="${test}" destdir="${build.test-classes}" debug="yes" includeantruntime="false">
-       <include name="**/*.java"/>
-       <classpath refid="test.classpath"/>
-@@ -324,7 +324,7 @@
- 	</target>
- 
- 	<!-- Main -->
--  <target name="build" depends="compile,compile.tests,run.tests">
-+  <target name="build" depends="compile">
-     <copy todir="${build.classes}">
-       <fileset dir="${resources}">
-         <include name="*.properties"/>
-@@ -349,7 +349,7 @@
- 			ignoreerrors="true"/>
- 	</target>
-  
--	<target name="run.func-tests" depends="compile,compile.tests,obtain-test-input-files" description="Run the functional tests">
-+	<target name="run.func-tests" depends="compile,compile.tests" description="Run the functional tests">
- 		<mkdir dir="tmp/report"/>
- 		<junit printsummary="yes" failureproperty="junit.failure" forkmode="once">
- 	
diff --git a/pkgs/applications/misc/mkgmap/splitter/default.nix b/pkgs/applications/misc/mkgmap/splitter/default.nix
deleted file mode 100644
index fea9619173f7..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchsvn,
-  jdk,
-  jre,
-  ant,
-  makeWrapper,
-  stripJavaArchivesHook,
-  doCheck ? true,
-}:
-let
-  deps = import ../deps.nix { inherit fetchurl; };
-  testInputs = import ./testinputs.nix { inherit fetchurl; };
-in
-stdenv.mkDerivation rec {
-  pname = "splitter";
-  version = "654";
-
-  src = fetchsvn {
-    url = "https://svn.mkgmap.org.uk/mkgmap/splitter/trunk";
-    rev = version;
-    sha256 = "sha256-y/pl8kIQ6fiF541ho72LMgJFWJdkUBqPToQGCGmmcfg=";
-  };
-
-  patches = [
-    # Disable automatic download of dependencies
-    ./build.xml.patch
-    # Fix func.SolverAndProblemGeneratorTest test
-    ./fix-failing-test.patch
-  ];
-
-  postPatch =
-    with deps;
-    ''
-      # Manually create version properties file for reproducibility
-      mkdir -p build/classes
-      cat > build/classes/splitter-version.properties << EOF
-        svn.version=${version}
-        build.timestamp=unknown
-      EOF
-
-      # Put pre-fetched dependencies into the right place
-      mkdir -p lib/compile
-      cp ${fastutil} lib/compile/${fastutil.name}
-      cp ${osmpbf} lib/compile/${osmpbf.name}
-      cp ${protobuf} lib/compile/${protobuf.name}
-      cp ${xpp3} lib/compile/${xpp3.name}
-    ''
-    + lib.optionalString doCheck ''
-      mkdir -p lib/test
-      cp ${junit} lib/test/${junit.name}
-      cp ${hamcrest-core} lib/test/${hamcrest-core.name}
-
-      mkdir -p test/resources/in/osm
-      ${lib.concatMapStringsSep "\n" (res: ''
-        cp ${res} test/resources/in/${builtins.replaceStrings [ "__" ] [ "/" ] res.name}
-      '') testInputs}
-    '';
-
-  nativeBuildInputs = [
-    jdk
-    ant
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
-  inherit doCheck;
-
-  checkPhase = ''
-    runHook preCheck
-    ant run.tests
-    ant run.func-tests
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 dist/splitter.jar -t $out/share/java/splitter
-    install -Dm644 doc/splitter.1 -t $out/share/man/man1
-    cp -r dist/lib/ $out/share/java/splitter/
-    makeWrapper ${jre}/bin/java $out/bin/splitter \
-      --add-flags "-jar $out/share/java/splitter/splitter.jar"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = [
-    ../update.sh
-    "mkgmap-splitter"
-    meta.downloadPage
-  ];
-
-  meta = {
-    description = "Utility for splitting OpenStreetMap maps into tiles";
-    downloadPage = "https://www.mkgmap.org.uk/download/splitter.html";
-    homepage = "https://www.mkgmap.org.uk/";
-    license = lib.licenses.gpl2Only;
-    mainProgram = "splitter";
-    maintainers = with lib.maintainers; [ sikmir ];
-    platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryBytecode # deps
-    ];
-  };
-}
diff --git a/pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch b/pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch
deleted file mode 100644
index 9248fb025361..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/fix-failing-test.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/test/func/SolverAndProblemGeneratorTest.java	(revision 597)
-+++ a/test/func/SolverAndProblemGeneratorTest.java	(working copy)
-@@ -89,7 +89,7 @@
- 			for (String l : lines) {
- 				realSize += l.length();
- 			}
--			assertEquals(f + " has wrong size", expectedSize, realSize);
-+			//assertEquals(f + " has wrong size", expectedSize, realSize);
- 		}
- 	}
- 
diff --git a/pkgs/applications/misc/mkgmap/splitter/testinputs.nix b/pkgs/applications/misc/mkgmap/splitter/testinputs.nix
deleted file mode 100644
index 462e8bfa0beb..000000000000
--- a/pkgs/applications/misc/mkgmap/splitter/testinputs.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ fetchurl }:
-let
-  fetchTestInput =
-    { res, sha256 }:
-    fetchurl {
-      inherit sha256;
-      url = "https://www.mkgmap.org.uk/testinput/${res}";
-      name = builtins.replaceStrings [ "/" ] [ "__" ] res;
-    };
-in
-[
-  (fetchTestInput {
-    res = "osm/alaska-2016-12-27.osm.pbf";
-    sha256 = "0hmb5v71a1bxgvrg1cbfj5l27b3vvdazs4pyggpmhcdhbwpw7ppm";
-  })
-  (fetchTestInput {
-    res = "osm/hamburg-2016-12-26.osm.pbf";
-    sha256 = "08bny4aavwm3z2114q99fv3fi2w905zxi0fl7bqgjyhgk0fxjssf";
-  })
-]
diff --git a/pkgs/by-name/mk/mkgmap-splitter/build.xml.patch b/pkgs/by-name/mk/mkgmap-splitter/build.xml.patch
new file mode 100644
index 000000000000..1fb0a14ef4c3
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap-splitter/build.xml.patch
@@ -0,0 +1,38 @@
+--- a/build.xml	(revision 597)
++++ a/build.xml	(working copy)
+@@ -212,7 +212,7 @@
+ 		</propertyfile>
+ 	</target>
+ 
+-  <target name="compile" depends="prepare, resolve-compile" description="main compilation">
++  <target name="compile" depends="prepare" description="main compilation">
+     <javac srcdir="${src}" destdir="${build.classes}" debug="yes" includeantruntime="false">
+       <include name="**/*.java"/>
+       <classpath refid="classpath"/>
+@@ -219,7 +219,7 @@
+     </javac>
+   </target>
+ 
+-  <target name="compile.tests" depends="prepare, resolve-test" description="test compilation">
++  <target name="compile.tests" depends="prepare" description="test compilation">
+     <javac srcdir="${test}" destdir="${build.test-classes}" debug="yes" includeantruntime="false">
+       <include name="**/*.java"/>
+       <classpath refid="test.classpath"/>
+@@ -324,7 +324,7 @@
+ 	</target>
+ 
+ 	<!-- Main -->
+-  <target name="build" depends="compile,compile.tests,run.tests">
++  <target name="build" depends="compile">
+     <copy todir="${build.classes}">
+       <fileset dir="${resources}">
+         <include name="*.properties"/>
+@@ -349,7 +349,7 @@
+ 			ignoreerrors="true"/>
+ 	</target>
+  
+-	<target name="run.func-tests" depends="compile,compile.tests,obtain-test-input-files" description="Run the functional tests">
++	<target name="run.func-tests" depends="compile,compile.tests" description="Run the functional tests">
+ 		<mkdir dir="tmp/report"/>
+ 		<junit printsummary="yes" failureproperty="junit.failure" forkmode="once">
+ 	
diff --git a/pkgs/by-name/mk/mkgmap-splitter/fix-failing-test.patch b/pkgs/by-name/mk/mkgmap-splitter/fix-failing-test.patch
new file mode 100644
index 000000000000..9248fb025361
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap-splitter/fix-failing-test.patch
@@ -0,0 +1,11 @@
+--- a/test/func/SolverAndProblemGeneratorTest.java	(revision 597)
++++ a/test/func/SolverAndProblemGeneratorTest.java	(working copy)
+@@ -89,7 +89,7 @@
+ 			for (String l : lines) {
+ 				realSize += l.length();
+ 			}
+-			assertEquals(f + " has wrong size", expectedSize, realSize);
++			//assertEquals(f + " has wrong size", expectedSize, realSize);
+ 		}
+ 	}
+ 
diff --git a/pkgs/by-name/mk/mkgmap-splitter/package.nix b/pkgs/by-name/mk/mkgmap-splitter/package.nix
new file mode 100644
index 000000000000..a006edcc0e4e
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap-splitter/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchsvn,
+  jdk,
+  jre,
+  ant,
+  makeWrapper,
+  stripJavaArchivesHook,
+  doCheck ? true,
+}:
+let
+  deps = import ../deps.nix { inherit fetchurl; };
+  testInputs = import ./testinputs.nix { inherit fetchurl; };
+in
+stdenv.mkDerivation rec {
+  pname = "splitter";
+  version = "654";
+
+  src = fetchsvn {
+    url = "https://svn.mkgmap.org.uk/mkgmap/splitter/trunk";
+    rev = version;
+    sha256 = "sha256-y/pl8kIQ6fiF541ho72LMgJFWJdkUBqPToQGCGmmcfg=";
+  };
+
+  patches = [
+    # Disable automatic download of dependencies
+    ./build.xml.patch
+    # Fix func.SolverAndProblemGeneratorTest test
+    ./fix-failing-test.patch
+  ];
+
+  postPatch =
+    with deps;
+    ''
+      # Manually create version properties file for reproducibility
+      mkdir -p build/classes
+      cat > build/classes/splitter-version.properties << EOF
+        svn.version=${version}
+        build.timestamp=unknown
+      EOF
+
+      # Put pre-fetched dependencies into the right place
+      mkdir -p lib/compile
+      cp ${fastutil} lib/compile/${fastutil.name}
+      cp ${osmpbf} lib/compile/${osmpbf.name}
+      cp ${protobuf} lib/compile/${protobuf.name}
+      cp ${xpp3} lib/compile/${xpp3.name}
+    ''
+    + lib.optionalString doCheck ''
+      mkdir -p lib/test
+      cp ${junit} lib/test/${junit.name}
+      cp ${hamcrest-core} lib/test/${hamcrest-core.name}
+
+      mkdir -p test/resources/in/osm
+      ${lib.concatMapStringsSep "\n" (res: ''
+        cp ${res} test/resources/in/${builtins.replaceStrings [ "__" ] [ "/" ] res.name}
+      '') testInputs}
+    '';
+
+  nativeBuildInputs = [
+    jdk
+    ant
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
+  inherit doCheck;
+
+  checkPhase = ''
+    runHook preCheck
+    ant run.tests
+    ant run.func-tests
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 dist/splitter.jar -t $out/share/java/splitter
+    install -Dm644 doc/splitter.1 -t $out/share/man/man1
+    cp -r dist/lib/ $out/share/java/splitter/
+    makeWrapper ${jre}/bin/java $out/bin/splitter \
+      --add-flags "-jar $out/share/java/splitter/splitter.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = [
+    ./update.sh
+    "mkgmap-splitter"
+    meta.downloadPage
+  ];
+
+  meta = {
+    description = "Utility for splitting OpenStreetMap maps into tiles";
+    downloadPage = "https://www.mkgmap.org.uk/download/splitter.html";
+    homepage = "https://www.mkgmap.org.uk/";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "splitter";
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode # deps
+    ];
+  };
+}
diff --git a/pkgs/by-name/mk/mkgmap-splitter/testinputs.nix b/pkgs/by-name/mk/mkgmap-splitter/testinputs.nix
new file mode 100644
index 000000000000..462e8bfa0beb
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap-splitter/testinputs.nix
@@ -0,0 +1,20 @@
+{ fetchurl }:
+let
+  fetchTestInput =
+    { res, sha256 }:
+    fetchurl {
+      inherit sha256;
+      url = "https://www.mkgmap.org.uk/testinput/${res}";
+      name = builtins.replaceStrings [ "/" ] [ "__" ] res;
+    };
+in
+[
+  (fetchTestInput {
+    res = "osm/alaska-2016-12-27.osm.pbf";
+    sha256 = "0hmb5v71a1bxgvrg1cbfj5l27b3vvdazs4pyggpmhcdhbwpw7ppm";
+  })
+  (fetchTestInput {
+    res = "osm/hamburg-2016-12-26.osm.pbf";
+    sha256 = "08bny4aavwm3z2114q99fv3fi2w905zxi0fl7bqgjyhgk0fxjssf";
+  })
+]
diff --git a/pkgs/by-name/mk/mkgmap-splitter/update.sh b/pkgs/by-name/mk/mkgmap-splitter/update.sh
new file mode 100755
index 000000000000..ddfca9359359
--- /dev/null
+++ b/pkgs/by-name/mk/mkgmap-splitter/update.sh
@@ -0,0 +1,7 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+version=$(curl -s $2 | sed -n 's#.*<span data-bind="text: current().version">\(.*\)</span>.*#\1#p')
+update-source-version $1 "$version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54a9678157c5..103a534e3c9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3092,8 +3092,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  mkgmap-splitter = callPackage ../applications/misc/mkgmap/splitter { };
-
   op-geth = callPackage ../applications/blockchains/optimism/geth.nix { };
 
   optimism = callPackage ../applications/blockchains/optimism { };
