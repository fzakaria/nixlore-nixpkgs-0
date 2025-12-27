From: "Oxy8" <34687508+Oxy8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protege-distribution: 5.6.3 -> 5.6.8
Date: Sat, 27 Dec 2025 04:58:33 +0000
Message-ID: <474502.patch.4cba3728a413@nixpkgs.nixlore.dev>
In-Reply-To: <474502@nixpkgs.nixlore.dev>
References: <474502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474502/commits/4cba3728a413c2e5bc55aa37cba098828aef5705
X-GitHub-Login: Oxy8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-console-log.patch                 |  28 ---
 .../enforce-plugin-versions.patch             |  41 ++++
 .../pr/protege-distribution/package.nix       | 179 +++++++++++++-----
 .../platform-independent-only.patch           |  24 +++
 .../pr/protege-distribution/static-path.patch |  16 --
 5 files changed, 199 insertions(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/pr/protege-distribution/disable-console-log.patch
 create mode 100644 pkgs/by-name/pr/protege-distribution/enforce-plugin-versions.patch
 create mode 100644 pkgs/by-name/pr/protege-distribution/platform-independent-only.patch
 delete mode 100644 pkgs/by-name/pr/protege-distribution/static-path.patch

diff --git a/pkgs/by-name/pr/protege-distribution/disable-console-log.patch b/pkgs/by-name/pr/protege-distribution/disable-console-log.patch
deleted file mode 100644
index edd6277ffa3a..000000000000
--- a/pkgs/by-name/pr/protege-distribution/disable-console-log.patch
+++ /dev/null
@@ -1,28 +0,0 @@
---- a/conf/logback.xml	2021-06-25 00:49:10.446416341 +0900
-+++ b/conf/logback.xml	2021-06-25 00:50:32.889120465 +0900
-@@ -1,13 +1,6 @@
- <?xml version="1.0" encoding="UTF-8"?>
- <configuration scan="true" scanPeriod="10 seconds">
- 
--    <appender name="stdout" class="ch.qos.logback.core.ConsoleAppender">
--        <encoder class="ch.qos.logback.classic.encoder.PatternLayoutEncoder">
--            <Pattern>%highlight(%msg) %n</Pattern>
--        </encoder>
--    </appender>
--
--
-     <appender name="files" class="ch.qos.logback.core.FileAppender">
-         <file>${user.home}/.Protege/logs/protege.log</file>
-         <append>true</append>
-@@ -18,9 +11,8 @@
- 
- 
-     <root level="info">
--        <appender-ref ref="stdout" />
-         <appender-ref ref="files"/>
-     </root>
- 
- 
--</configuration>
-\ No newline at end of file
-+</configuration>
diff --git a/pkgs/by-name/pr/protege-distribution/enforce-plugin-versions.patch b/pkgs/by-name/pr/protege-distribution/enforce-plugin-versions.patch
new file mode 100644
index 000000000000..e778fb1010aa
--- /dev/null
+++ b/pkgs/by-name/pr/protege-distribution/enforce-plugin-versions.patch
@@ -0,0 +1,41 @@
+--- a/pom.xml
++++ b/pom.xml
+@@ -347,6 +347,30 @@
+ 						<release>11</release>
+ 					</configuration>
+ 				</plugin>
++				
++				<plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-install-plugin</artifactId>
++          <version>3.1.1</version>
++        </plugin>
++
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-site-plugin</artifactId>
++          <version>3.12.1</version>
++        </plugin>
++
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-deploy-plugin</artifactId>
++          <version>3.1.1</version>
++        </plugin>
++
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-jar-plugin</artifactId>
++          <version>3.3.0</version>
++        </plugin>
+ 
+ 				<plugin>
+ 					<groupId>org.apache.maven.plugins</groupId>
+@@ -465,6 +489,7 @@
+ 								<requireMavenVersion>
+ 									<version>3.6.3</version>
+ 								</requireMavenVersion>
++								<requirePluginVersions/>
+ 							</rules>
+ 						</configuration>
+ 					</execution>
diff --git a/pkgs/by-name/pr/protege-distribution/package.nix b/pkgs/by-name/pr/protege-distribution/package.nix
index 1b2c2fc5d7ed..635df231685e 100644
--- a/pkgs/by-name/pr/protege-distribution/package.nix
+++ b/pkgs/by-name/pr/protege-distribution/package.nix
@@ -1,89 +1,178 @@
 {
   lib,
-  stdenv,
+  fetchFromGitHub,
   fetchurl,
-  unzip,
-  jdk11,
   copyDesktopItems,
   iconConvTools,
   makeDesktopItem,
   makeWrapper,
+  jdk11,
+  maven,
 }:
 
-stdenv.mkDerivation rec {
+let
+
+  hermitPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/net/sourceforge/owlapi/org.semanticweb.hermit/1.4.3.456/org.semanticweb.hermit-1.4.3.456.jar";
+    hash = "sha256-SkAqPW81xXstxnIo2z23d1uwJ7RQKby67DLmyQfjpAk=";
+  };
+
+  dlQueryPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/org.coode.dlquery/4.0.1/org.coode.dlquery-4.0.1.jar";
+    hash = "sha256-BaY0ZYuDm+c+RO193Iy8rhcZXDBBwFqbe8NaKn1KonE=";
+  };
+
+  owlVizPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/owlviz/5.0.3/owlviz-5.0.3.jar";
+    hash = "sha256-xdC0dOh+iujno+jotJ6zUtJyvWAD+5jfeB0AZCdOyZ0=";
+  };
+
+  rdfLibraryPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/rdf-library/3.0.0/rdf-library-3.0.0.jar";
+    hash = "sha256-PXTiADvDRt4ZPiu9kPi4Zl5fc+guHvyNDnnlFRGMgoQ=";
+  };
+
+  sparqlPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/sparql-query-plugin/3.0.0/sparql-query-plugin-3.0.0.jar";
+    hash = "sha256-McDZAOjkXVxNvt5tAzwhhoFJFliTzsge4/jCXE+Sp00=";
+  };
+
+  codeGenPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/code-generation/2.0.0/code-generation-2.0.0.jar";
+    hash = "sha256-FlMEKeRc+4w0MaCsJD+wMeF/TN61UaL9TyAsqp47H8s=";
+  };
+
+  explanationPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/explanation-workbench/3.0.1/explanation-workbench-3.0.1.jar";
+    hash = "sha256-PAwDuggy122hT00jWbN+0u+BQ1JTXlplI3xIqR9r+aw=";
+  };
+
+  ontografPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/ontograf/2.0.3/ontograf-2.0.3.jar";
+    hash = "sha256-XRJMlKNT3Ei7aNGRr1qTjXiBAxZzZOPm+0+R/FEpCiE=";
+  };
+
+  existentialPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/existentialquery/2.0.0/existentialquery-2.0.0.jar";
+    hash = "sha256-hxgv5Ub8zHbhXgmQD2zHENeTpkPZ27rZU3lHcK7YgCw=";
+  };
+
+  owlDocPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/owldoc/3.0.3/owldoc-3.0.3.jar";
+    hash = "sha256-pgz9fOUSdVaumMnQ31CJ+rIffqLYuxi4xSRHg3q39Jo=";
+  };
+
+  cellfiePlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/protege/cellfie/2.1.0/cellfie-2.1.0.jar";
+    hash = "sha256-kVlGd7jP7BPHgnt3o7Md/uDzvIm2NtDq9/qIbBs77zk=";
+  };
+
+  swrlTabPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/edu/stanford/swrl/swrltab-plugin/2.0.10/swrltab-plugin-2.0.10.jar";
+    hash = "sha256-zhTTYMxQw/pG/uv+zxxS17QT8gPQj0pWURBBxz0zioU=";
+  };
+
+  elkPlugin = fetchurl {
+    url = "https://repo1.maven.org/maven2/io/github/liveontologies/elk-protege/0.6.0/elk-protege-0.6.0.jar";
+    hash = "sha256-aP37eXF+Q11u83g3fnY4Qtt52K8g4kY20QPOJt9kP0w=";
+  };
+in
+maven.buildMavenPackage rec {
   pname = "protege-distribution";
-  version = "5.6.3";
+  version = "5.6.8";
 
-  src = fetchurl {
-    url = "https://github.com/protegeproject/protege-distribution/releases/download/protege-${version}/Protege-${version}-platform-independent.zip";
-    sha256 = "08pr0rn76wcc9bczdf93nlshxbid4z4nyvmaz198hhlq96aqpc3i";
+  src = fetchFromGitHub {
+    owner = "protegeproject";
+    repo = "protege";
+    rev = version;
+    hash = "sha256-GplMEVEBYSTTzrGzbHlbQTXqJYka6r0QfBZFVCS7wCs=";
   };
 
+  mvnJdk = jdk11;
+  mvnHash = "sha256-xC/zLPPLbQ8tZIkCZHOfY6FEaWXFF5ZC1LX4ovaSSqg=";
+
+  patches = [
+    ./enforce-plugin-versions.patch
+    ./platform-independent-only.patch
+  ];
+
   nativeBuildInputs = [
     copyDesktopItems
     iconConvTools
     jdk11
     makeWrapper
-    unzip
   ];
 
-  patches = [
-    # Replace logic for searching the install directory with a static cd into $out
-    ./static-path.patch
-    # Disable console logging, maintaining only file-based logging
-    ./disable-console-log.patch
-  ];
+  installPhase = ''
+    runHook preInstall
 
-  postPatch = ''
-    # Resolve @out@ (introduced by "static-path.patch") to $out
-    substituteInPlace run.sh --subst-var-by out $out
-  '';
+    mkdir -p $out/bin $out/share/protege
 
-  dontConfigure = true;
-  dontBuild = true;
+    # Move the built application to the output directory
+    mv protege-desktop/target/protege-${version}-platform-independent/Protege-${version} $out/Protege
 
-  installPhase = ''
-    runHook preInstall
 
-    mkdir -p $out/bin
+    mkdir -p $out/Protege/plugins
+
+    cp ${hermitPlugin} $out/Protege/plugins/org.semanticweb.hermit.jar
+    cp ${dlQueryPlugin} $out/Protege/plugins/org.coode.dlquery.jar
+    cp ${owlVizPlugin} $out/Protege/plugins/owlviz.jar
+    cp ${rdfLibraryPlugin} $out/Protege/plugins/rdf-library.jar
+    cp ${sparqlPlugin} $out/Protege/plugins/sparql-query-plugin.jar
+    cp ${codeGenPlugin} $out/Protege/plugins/code-generation.jar
+    cp ${explanationPlugin} $out/Protege/plugins/explanation-workbench.jar
+    cp ${ontografPlugin} $out/Protege/plugins/ontograf.jar
+    cp ${existentialPlugin} $out/Protege/plugins/existentialquery.jar
+    cp ${owlDocPlugin} $out/Protege/plugins/owldoc.jar
+    cp ${cellfiePlugin} $out/Protege/plugins/cellfie.jar
+    cp ${swrlTabPlugin} $out/Protege/plugins/swrltab-plugin.jar
+    cp ${elkPlugin} $out/Protege/plugins/elk-protege.jar
 
-    # Wrap launch script to set $JAVA_HOME correctly
-    mv run.sh $out/bin/run-protege
-    wrapProgram  $out/bin/run-protege --set JAVA_HOME ${jdk11.home}
 
-    # Generate and copy icons to where they can be found
-    icoFileToHiColorTheme app/Protege.ico protege $out
+    # Place a wrapper for the launcher script
+    makeWrapper $out/Protege/run.sh $out/bin/protege \
+      --set JAVA_HOME ${jdk11.home}
 
-    # Move everything else under protege/
-    mkdir $out/protege
-    mv {bundles,conf,plugins} $out/protege
+    # Link all jars from within the standard /share/protege directory
+    ln -s -t $out/share/protege $out/Protege/bundles/*
+
+    # Generate icons
+    icoFileToHiColorTheme $out/Protege/app/Protege.ico protege $out
 
     runHook postInstall
   '';
 
   desktopItems = [
     (makeDesktopItem {
-      name = "Protege";
+      name = pname;
       desktopName = "Protege Desktop";
+      genericName = "Ontology Editor";
       icon = "protege";
-      comment = "OWL2 ontology editor";
+      comment = meta.description;
       categories = [ "Development" ];
-      exec = "run-protege";
+      exec = "protege";
     })
   ];
 
   meta = {
-    description = "OWL2 ontology editor from Stanford, with third-party plugins included";
     homepage = "https://protege.stanford.edu/";
-    downloadPage = "https://protege.stanford.edu/products.php#desktop-protege";
-    maintainers = with lib.maintainers; [ nessdoor ];
-    license = with lib.licenses; [
-      asl20
-      bsd2
-      epl10
-      lgpl3
+    downloadPage = "https://protege.stanford.edu/software.php#desktop-protege";
+    description = "Free and open-source OWL 2 ontology editor";
+    longDescription = ''
+      Protégé Desktop is a feature rich ontology editing environment with full
+      support for the OWL 2 Web Ontology Language, and direct in-memory
+      connections to description logic reasoners.
+    '';
+    maintainers = with lib.maintainers; [
+      nessdoor
+      Oxy8
+    ];
+    license = with lib.licenses; [ bsd2 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "protege";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
     ];
-    platforms = lib.platforms.linux;
-    mainProgram = "run-protege";
   };
 }
diff --git a/pkgs/by-name/pr/protege-distribution/platform-independent-only.patch b/pkgs/by-name/pr/protege-distribution/platform-independent-only.patch
new file mode 100644
index 000000000000..d0f489372f2e
--- /dev/null
+++ b/pkgs/by-name/pr/protege-distribution/platform-independent-only.patch
@@ -0,0 +1,24 @@
+diff --git a/protege-desktop/pom.xml b/protege-desktop/pom.xml
+index 2f599708..60059308 100644
+--- a/protege-desktop/pom.xml
++++ b/protege-desktop/pom.xml
+@@ -110,9 +110,6 @@
+ 							</archiverConfig>
+ 							<descriptors>
+ 								<descriptor>src/main/assembly/protege-platform-independent.xml</descriptor>
+-								<descriptor>src/main/assembly/protege-os-x.xml</descriptor>
+-								<descriptor>src/main/assembly/protege-win.xml</descriptor>
+-								<descriptor>src/main/assembly/protege-linux.xml</descriptor>
+ 							</descriptors>
+ 						</configuration>
+ 					</execution>
+@@ -165,9 +162,6 @@
+ 									</archiverConfig>
+ 									<descriptors>
+ 										<descriptor>src/main/assembly/protege-platform-independent.xml</descriptor>
+-										<descriptor>src/main/assembly/protege-os-x.xml</descriptor>
+-										<descriptor>src/main/assembly/protege-win.xml</descriptor>
+-										<descriptor>src/main/assembly/protege-linux.xml</descriptor>
+ 									</descriptors>
+ 								</configuration>
+ 							</execution>
diff --git a/pkgs/by-name/pr/protege-distribution/static-path.patch b/pkgs/by-name/pr/protege-distribution/static-path.patch
deleted file mode 100644
index 66762f70ca9f..000000000000
--- a/pkgs/by-name/pr/protege-distribution/static-path.patch
+++ /dev/null
@@ -1,16 +0,0 @@
---- a/run.sh	2021-06-24 22:30:20.764897745 +0900
-+++ b/run.sh	2021-06-24 22:29:47.211210142 +0900
-@@ -1,12 +1,6 @@
- #!/usr/bin/env bash
- 
--SOURCE="${BASH_SOURCE[0]}"
--while [ -h "$SOURCE" ]; do # resolve $SOURCE until the file is no longer a symlink
--  DIR="$( cd -P "$( dirname "$SOURCE" )" && pwd )"
--  SOURCE="$(readlink "$SOURCE")"
--  [[ $SOURCE != /* ]] && SOURCE="$DIR/$SOURCE" # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
--done
--cd "$( cd -P "$( dirname "$SOURCE" )" && pwd )"
-+cd @out@/protege
- 
- java -Xmx500M -Xms200M \
-      -Xss16M \
