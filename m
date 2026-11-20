From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ns-usbloader: 7.2 -> 7.4
Date: Fri, 20 Nov 2026 19:35:24 +0000
Message-ID: <590977.patch.714593a7ce74@nixpkgs.nixlore.dev>
In-Reply-To: <590977@nixpkgs.nixlore.dev>
References: <590977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590977/commits/714593a7ce745eb518a1a88049e05fcc3a8a26e8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../ns/ns-usbloader/make-deterministic.patch  | 129 ++++--------------
 .../by-name/ns/ns-usbloader/no-launch4j.patch | 118 ++++++++--------
 pkgs/by-name/ns/ns-usbloader/package.nix      |  43 +++---
 3 files changed, 99 insertions(+), 191 deletions(-)

diff --git a/pkgs/by-name/ns/ns-usbloader/make-deterministic.patch b/pkgs/by-name/ns/ns-usbloader/make-deterministic.patch
index 531f640b0891..c40c05e429d3 100644
--- a/pkgs/by-name/ns/ns-usbloader/make-deterministic.patch
+++ b/pkgs/by-name/ns/ns-usbloader/make-deterministic.patch
@@ -3,128 +3,49 @@ From: Sofi <sofi+git@mailbox.org>
 Date: Sat, 29 Jul 2023 11:16:38 +0200
 Subject: [PATCH] make deterministic
 
+Rebased onto ns-usbloader 7.4 (profile-based pom.xml).
 ---
- pom.xml | 63 +++++++++++++++++++++++++++++++++++++++++++++++++++------
- 1 file changed, 57 insertions(+), 6 deletions(-)
-
 diff --git a/pom.xml b/pom.xml
-index 320d4f3..5a594e6 100644
 --- a/pom.xml
 +++ b/pom.xml
-@@ -51,6 +51,7 @@
-         <maven.build.timestamp.format>yyyyMMdd.HHmmss</maven.build.timestamp.format>
-         <javafx.version>19.0.2.1</javafx.version>
-         <maven.compiler.release>11</maven.compiler.release>
+@@ -56,6 +56,7 @@
+         <javafx.linux.classifier>linux</javafx.linux.classifier>
+         <javafx.mac.classifier>mac</javafx.mac.classifier>
+         <finalNameSuffix></finalNameSuffix>
 +        <project.build.outputTimestamp>2023-01-01T00:00:00Z</project.build.outputTimestamp>
      </properties>
  
      <issueManagement>
-@@ -166,7 +167,7 @@
-         </dependency>
-     </dependencies>
-     <build>
--        <finalName>${project.artifactId}-${project.version}-${maven.build.timestamp}</finalName>
-+        <finalName>${project.artifactId}-${project.version}</finalName>
-         <resources>
-             <resource>
-                 <directory>src/main/resources</directory>
-@@ -193,26 +194,51 @@
-             <plugin>
-                 <groupId>org.apache.maven.plugins</groupId>
-                 <artifactId>maven-surefire-plugin</artifactId>
--                <version>2.22.2</version>
-+                <version>3.1.2</version>
-             </plugin>
-             <plugin>
-                 <groupId>org.apache.maven.plugins</groupId>
-                 <artifactId>maven-failsafe-plugin</artifactId>
--                <version>2.22.2</version>
-+                <version>3.1.2</version>
-             </plugin>
-             <plugin>
-                 <groupId>org.apache.maven.plugins</groupId>
-                 <artifactId>maven-compiler-plugin</artifactId>
--                <version>3.10.1</version>
-+                <version>3.11.0</version>
-                 <configuration>
-                     <release>11</release>
-                 </configuration>
-             </plugin>
-+            <plugin>
-+              <groupId>org.apache.maven.plugins</groupId>
-+              <artifactId>maven-enforcer-plugin</artifactId>
-+              <version>3.3.0</version>
-+              <executions>
-+                <execution>
-+                  <id>enforce-versions</id>
-+                  <phase>validate</phase>
-+                  <goals>
-+                    <goal>enforce</goal>
-+                  </goals>
-+                  <configuration>
-+                    <rules>
-+                      <requireMavenVersion>
-+                        <version>[3.2.5,)</version>
-+                      </requireMavenVersion>
-+                      <requireJavaVersion>
-+                        <version>[1.8,)</version>
-+                      </requireJavaVersion>
-+                      <requirePluginVersions />
-+                    </rules>
-+                  </configuration>
-+                </execution>
-+              </executions>
-+            </plugin>
-             <!-- Don't generate default JAR without dependencies -->
-             <plugin>
-                 <groupId>org.apache.maven.plugins</groupId>
-                 <artifactId>maven-jar-plugin</artifactId>
--                <version>3.1.2</version>
-+                <version>3.3.0</version>
-                 <!--
-                 <configuration>
-                     <manifestEntries>
-@@ -231,7 +257,7 @@
-             <plugin>
-                 <groupId>org.apache.maven.plugins</groupId>
-                 <artifactId>maven-assembly-plugin</artifactId>
--                <version>3.1.0</version>
-+                <version>3.6.0</version>
-                 <configuration>
-                     <archive>
-                         <manifest>
-@@ -253,6 +279,31 @@
+@@ -214,7 +215,32 @@
+                         </goals>
                      </execution>
                  </executions>
-             </plugin>
-+            <plugin>
-+              <groupId>org.apache.maven.plugins</groupId>
-+              <artifactId>maven-deploy-plugin</artifactId>
-+              <version>3.1.1</version>
 +            </plugin>
 +            <plugin>
-+              <groupId>org.apache.maven.plugins</groupId>
-+              <artifactId>maven-resources-plugin</artifactId>
-+              <version>3.3.1</version>
++                <groupId>org.apache.maven.plugins</groupId>
++                <artifactId>maven-clean-plugin</artifactId>
++                <version>3.3.1</version>
 +            </plugin>
 +            <plugin>
-+              <groupId>org.apache.maven.plugins</groupId>
-+              <artifactId>maven-site-plugin</artifactId>
-+              <version>4.0.0-M9</version>
++                <groupId>org.apache.maven.plugins</groupId>
++                <artifactId>maven-deploy-plugin</artifactId>
++                <version>3.1.1</version>
 +            </plugin>
 +            <plugin>
-+              <groupId>org.apache.maven.plugins</groupId>
-+              <artifactId>maven-install-plugin</artifactId>
-+              <version>3.1.1</version>
++                <groupId>org.apache.maven.plugins</groupId>
++                <artifactId>maven-install-plugin</artifactId>
++                <version>3.1.1</version>
+             </plugin>
++            <plugin>
++                <groupId>org.apache.maven.plugins</groupId>
++                <artifactId>maven-resources-plugin</artifactId>
++                <version>3.3.1</version>
 +            </plugin>
 +            <plugin>
-+              <groupId>org.apache.maven.plugins</groupId>
-+              <artifactId>maven-clean-plugin</artifactId>
-+              <version>3.3.1</version>
++                <groupId>org.apache.maven.plugins</groupId>
++                <artifactId>maven-site-plugin</artifactId>
++                <version>4.0.0-M9</version>
 +            </plugin>
          </plugins>
      </build>
- </project>
--- 
-2.41.0
-
+ 
diff --git a/pkgs/by-name/ns/ns-usbloader/no-launch4j.patch b/pkgs/by-name/ns/ns-usbloader/no-launch4j.patch
index 4342b47e7fbe..44542769ac3f 100644
--- a/pkgs/by-name/ns/ns-usbloader/no-launch4j.patch
+++ b/pkgs/by-name/ns/ns-usbloader/no-launch4j.patch
@@ -3,68 +3,64 @@ From: Sofi <sofi+git@mailbox.org>
 Date: Thu, 27 Jul 2023 17:23:31 +0200
 Subject: [PATCH] No launch4j
 
+Rebased onto ns-usbloader 7.4 (profile-based pom.xml).
 ---
- pom.xml | 47 +----------------------------------------------
- 1 file changed, 1 insertion(+), 46 deletions(-)
-
 diff --git a/pom.xml b/pom.xml
-index 21352e0..320d4f3 100644
 --- a/pom.xml
 +++ b/pom.xml
-@@ -253,51 +253,6 @@
-                     </execution>
-                 </executions>
-             </plugin>
--            <plugin>
--                <groupId>com.akathist.maven.plugins.launch4j</groupId>
--                <version>2.2.0</version>
--                <artifactId>launch4j-maven-plugin</artifactId>
--                <executions>
--                    <execution>
--                        <id>l4j-ns-usbloader</id>
--                        <phase>package</phase>
--                        <goals>
--                            <goal>launch4j</goal>
--                        </goals>
--                        <configuration>
--                            <headerType>gui</headerType>
--                            <icon>appicon.ico</icon>
--                            <outfile>target/${project.name}.exe</outfile>
--                            <jar>target/${project.artifactId}-${project.version}-${maven.build.timestamp}.jar</jar>
--                            <!-- <downloadUrl>https://download.oracle.com/java/17/archive/jdk-17.0.1_windows-x64_bin.msi</downloadUrl> -->
--                            <errTitle>Launching error</errTitle>
--                            <!-- <dontWrapJar>true</dontWrapJar> -->
--                            <jre>
--                                <path>%PWD%/jdk</path>
--                                <minVersion>11.0.0</minVersion>
--                            </jre>
--                            <versionInfo>
--                                <fileVersion>${project.version}.0.0</fileVersion>
--                                <txtFileVersion>${project.version}</txtFileVersion>
--                                <fileDescription>NS multi-tool</fileDescription>
--                                <copyright>GNU General Public License v3, ${project.inceptionYear} ${project.organization.name}, Russia.</copyright>
--                                <productVersion>${project.version}.0.0</productVersion>
--                                <txtProductVersion>${project.version}</txtProductVersion>
--                                <companyName>${project.organization.name}</companyName>
--                                <productName>${project.name}</productName>
--                                <internalName>${project.name}</internalName>
--                                <originalFilename>${project.name}.exe</originalFilename>
--                            </versionInfo>
--                            <messages>
--                                <startupErr>Startup error</startupErr>
--                                <jreNotFoundErr>JDK not found</jreNotFoundErr>
--                                <jreVersionErr>JDK Version mismatch</jreVersionErr>
--                                <launcherErr>Launcher Error</launcherErr>
--                            </messages>
--                        </configuration>
--                    </execution>
--                </executions>
--            </plugin>
-         </plugins>
-     </build>
--</project>
-\ No newline at end of file
-+</project>
--- 
-2.41.0
-
+@@ -307,55 +307,6 @@
+                     <scope>compile</scope>
+                 </dependency>
+             </dependencies>
+-            <build>
+-                <plugins>
+-                    <!-- Windows .exe launcher -->
+-                    <plugin>
+-                        <groupId>com.akathist.maven.plugins.launch4j</groupId>
+-                        <version>2.7.0</version>
+-                        <artifactId>launch4j-maven-plugin</artifactId>
+-                        <executions>
+-                            <execution>
+-                                <id>l4j-ns-usbloader</id>
+-                                <phase>package</phase>
+-                                <goals>
+-                                    <goal>launch4j</goal>
+-                                </goals>
+-                                <configuration>
+-                                    <headerType>gui</headerType>
+-                                    <icon>appicon.ico</icon>
+-                                    <outfile>target/${project.name}.exe</outfile>
+-                                    <jar>target/${project.artifactId}-${project.version}${finalNameSuffix}.jar</jar>
+-
+-                                    <errTitle>Launching error</errTitle>
+-                                    <jre>
+-                                        <path>%PWD%/jdk</path>
+-                                        <minVersion>23.0.0</minVersion>
+-                                    </jre>
+-                                    <versionInfo>
+-                                        <fileVersion>${project.version}.0.0</fileVersion>
+-                                        <txtFileVersion>${project.version}</txtFileVersion>
+-                                        <fileDescription>NS multi-tool</fileDescription>
+-                                        <copyright>GNU General Public License v3, ${project.inceptionYear} ${project.organization.name}, Russia.</copyright>
+-                                        <productVersion>${project.version}.0.0</productVersion>
+-                                        <txtProductVersion>${project.version}</txtProductVersion>
+-                                        <companyName>${project.organization.name}</companyName>
+-                                        <productName>${project.name}</productName>
+-                                        <internalName>${project.name}</internalName>
+-                                        <originalFilename>${project.name}.exe</originalFilename>
+-                                    </versionInfo>
+-                                    <messages>
+-                                        <startupErr>Startup error</startupErr>
+-                                        <jreNotFoundErr>JDK not found</jreNotFoundErr>
+-                                        <jreVersionErr>JDK Version mismatch</jreVersionErr>
+-                                        <launcherErr>Launcher Error</launcherErr>
+-                                    </messages>
+-                                </configuration>
+-                            </execution>
+-                        </executions>
+-                    </plugin>
+-                </plugins>
+-            </build>
+         </profile>
+ 
+         <!-- Legacy build: usb4java 1.2.0 with its bundled libusb4java 1.2.0 (no exclusion),
diff --git a/pkgs/by-name/ns/ns-usbloader/package.nix b/pkgs/by-name/ns/ns-usbloader/package.nix
index 0390802bb7c7..f837968f824b 100644
--- a/pkgs/by-name/ns/ns-usbloader/package.nix
+++ b/pkgs/by-name/ns/ns-usbloader/package.nix
@@ -8,12 +8,10 @@
   wrapGAppsHook3,
   gvfs,
   maven,
-  jre,
+  zulu25,
   udevCheckHook,
   desktopToDarwinBundle,
-  darwin,
   imagemagick,
-  libusb1,
   librsvg,
 }:
 let
@@ -23,17 +21,19 @@ let
     attrs:
     attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
-  jreWithJavaFX = jre.override { enableJavaFX = true; };
+  # 7.4 targets Java 23 and JavaFX 25; zulu ships JavaFX prebuilt
+  jdk = zulu25.override { enableJavaFX = true; };
+
 in
 maven.buildMavenPackage rec {
   pname = "ns-usbloader";
-  version = "7.2";
+  version = "7.4";
 
   src = fetchFromGitHub {
     owner = "developersu";
     repo = "ns-usbloader";
     rev = "v${version}";
-    sha256 = "sha256-nZfAZ+IjoYXEWwH9oOhOQ5TOYUNiAGAqhHRhskyx/Vo=";
+    sha256 = "sha256-5ZsJHDKtoRhXBmvjH2jwJaHtR1FuVA4A3YOWUEBC3P4=";
   };
 
   patches = [
@@ -41,12 +41,17 @@ maven.buildMavenPackage rec {
     ./make-deterministic.patch
   ];
 
+  mvnJdk = jdk;
+
+  # Upstream's aarch64 profile picks the aarch64 JavaFX and libusb4java builds
+  mvnParameters = lib.optionalString stdenv.hostPlatform.isAarch64 "-Paarch64";
+
   # JavaFX pulls in architecture dependent jar dependencies. :(
   # May be possible to unify these, but could lead to huge closure sizes.
   mvnHash = selectSystem {
-    x86_64-linux = "sha256-vXZAlZOh9pXNF1RL78oQRal5pkXFRKDz/7SP9LibgiA=";
-    aarch64-linux = "sha256-xC+feb41EPi30gBrVR8usanVULI2Pt0knztzNagPQiw=";
-    aarch64-darwin = "sha256-gIbbKhSH+4dG8EK86uCWOQxGgw2Q3qTDb3/I+6/Lra8=";
+    x86_64-linux = "sha256-W6VIvpb1rkiIru24D2CqBdydlxl6bur+ZjkazATlUQ4=";
+    aarch64-linux = "sha256-US8a9IPRg16zGPPgU9Xy21I/fTsmX+jYCXbL12hwOMw=";
+    aarch64-darwin = "sha256-QtHDI2cnYzbCdjURu+/MX/k5YAMZ9WanqdL/wdbCDEE=";
   };
 
   nativeBuildInputs = [
@@ -60,7 +65,6 @@ maven.buildMavenPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     desktopToDarwinBundle
-    darwin.sigtool
     imagemagick
     librsvg
   ];
@@ -76,18 +80,9 @@ maven.buildMavenPackage rec {
   # * Set us to only use software rendering with `-Dprism.order=sw`, had a hard time
   #   getting `prism_es2` happy with NixOS's GL/GLES.
   # * Currently, there's also a lot of `Failed to build parent project for org.openjfx:javafx-*`
-  #   at build, but jar runs fine when using `jreWithJavaFX`.
+  #   at build, but jar runs fine when using a JDK with JavaFX.
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # The vendored usb4java native library for Apple Silicon links against
-    # libusb from a hardcoded Homebrew prefix.
-    dylib=src/main/resources/org/usb4java/darwin-aarch64/libusb4java.dylib
-    install_name_tool -change \
-      /opt/homebrew/opt/libusb/lib/libusb-1.0.0.dylib \
-      ${lib.getLib libusb1}/lib/libusb-1.0.0.dylib \
-      $dylib
-    codesign -f -s - $dylib
-
     # Upstream's icon is full-bleed with square corners on one side. Fit it to
     # Apple's icon grid (an 824px rounded square with 185px corners on a 1024px
     # canvas) so it looks like other apps. JavaFX sets the Dock icon from the
@@ -106,17 +101,13 @@ maven.buildMavenPackage rec {
     runHook preInstall
 
     mkdir -p $out/share/java
-    install -Dm644 target/ns-usbloader-${version}.jar $out/share/java/ns-usbloader.jar
+    install -Dm644 target/ns-usbloader-${version}${lib.optionalString stdenv.hostPlatform.isAarch64 "-mac+linux-aarch64"}.jar $out/share/java/ns-usbloader.jar
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/lib/udev/rules.d
     install -Dm644 ${./99-ns-usbloader.rules} $out/lib/udev/rules.d/99-ns-usbloader.rules
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Keep libusb alive; its path is hidden inside the compressed jar.
-    mkdir -p $out/nix-support
-    echo ${lib.getLib libusb1} > $out/nix-support/depends
-
     # Every size desktopToDarwinBundle puts in the app bundle's .icns.
     for size in 16 32 128 256 512; do
       install -d $out/share/icons/hicolor/''${size}x''${size}/apps $out/share/icons/hicolor/''${size}x''${size}@2/apps
@@ -137,7 +128,7 @@ maven.buildMavenPackage rec {
 
   preFixup = ''
     mkdir -p $out/bin
-    makeWrapper ${jreWithJavaFX}/bin/java $out/bin/ns-usbloader \
+    makeWrapper ${jdk}/bin/java $out/bin/ns-usbloader \
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     --add-flags "-Xdock:name=NS-USBLoader" \
