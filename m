From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: 2.0.05 -> 2.0.06
Date: Sun, 28 Sep 2025 01:42:58 +0000
Message-ID: <446810.patch.9d458193845e@nixpkgs.nixlore.dev>
In-Reply-To: <446810@nixpkgs.nixlore.dev>
References: <446810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446810/commits/9d458193845e253e7c728699642cea251b313f4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forge-mtg/no-launch4j.patch | 74 ++++++++++-----------
 pkgs/by-name/fo/forge-mtg/package.nix       |  6 +-
 2 files changed, 40 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/fo/forge-mtg/no-launch4j.patch b/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
index a1bec7e67c7c..e65ca38eab6d 100644
--- a/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
+++ b/pkgs/by-name/fo/forge-mtg/no-launch4j.patch
@@ -1,8 +1,8 @@
-diff --git a/forge-gui-desktop/pom.xml b/forge-gui-desktop/pom.xml
---- a/forge-gui-desktop/pom.xml
-+++ b/forge-gui-desktop/pom.xml
-@@ -71,62 +71,6 @@
-                 </executions>
+diff --git a/forge-gui-mobile-dev/pom.xml b/forge-gui-mobile-dev/pom.xml
+--- a/forge-gui-mobile-dev/pom.xml
++++ b/forge-gui-mobile-dev/pom.xml
+@@ -61,57 +61,6 @@
+                 </configuration>
              </plugin>
              <plugin>
 -                <groupId>com.akathist.maven.plugins.launch4j</groupId>
@@ -10,65 +10,60 @@ diff --git a/forge-gui-desktop/pom.xml b/forge-gui-desktop/pom.xml
 -                <version>2.5.1</version>
 -                <executions>
 -                    <execution>
--                        <id>l4j-gui</id>
+-                        <id>l4j-adv</id>
 -                        <phase>package</phase>
 -                        <goals>
 -                            <goal>launch4j</goal>
 -                        </goals>
 -                        <configuration>
 -                            <headerType>gui</headerType>
--                            <outfile>${project.build.directory}/forge.exe</outfile>
+-                            <outfile>${project.build.directory}/forge-adventure.exe</outfile>
 -                            <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
 -                            <dontWrapJar>true</dontWrapJar>
 -                            <errTitle>forge</errTitle>
 -                            <downloadUrl>https://bell-sw.com/pages/downloads/#jdk-17-lts</downloadUrl>
--                            <icon>src/main/config/forge.ico</icon>
--                            <classPath>
--                                <mainClass>forge.view.Main</mainClass>
--                                <addDependencies>false</addDependencies>
--                                <preCp>anything</preCp>
--                            </classPath>
+-                            <icon>src/main/config/forge-adventure.ico</icon>
 -                            <jre>
 -                                <minVersion>17</minVersion>
 -                                <requiresJdk>true</requiresJdk>
 -                                <maxHeapSize>4096</maxHeapSize>
 -                                <opts>
 -                                    <opt>${mandatory.java.args}</opt>
--                                    <opt>${addopen.java.args}</opt>
 -                                </opts>
 -                            </jre>
 -                            <versionInfo>
 -                                <fileVersion>
--                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
+-                                    1.0.0.0
 -                                </fileVersion>
 -                                <txtFileVersion>
--                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
+-                                    1.0.0.0
 -                                </txtFileVersion>
 -                                <fileDescription>Forge</fileDescription>
 -                                <copyright>Forge</copyright>
 -                                <productVersion>
--                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
+-                                    1.0.0.0
 -                                </productVersion>
 -                                <txtProductVersion>
--                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
+-                                    1.0.0.0
 -                                </txtProductVersion>
--                                <productName>Forge</productName>
--                                <internalName>forge</internalName>
--                                <originalFilename>forge.exe</originalFilename>
+-                                <productName>forge-adventure</productName>
+-                                <internalName>forge-adventure</internalName>
+-                                <originalFilename>forge-adventure.exe</originalFilename>
 -                            </versionInfo>
 -                        </configuration>
 -                    </execution>
+-                    <!--extra-->
 -                </executions>
 -            </plugin>
 -            <plugin>
                  <groupId>com.google.code.maven-replacer-plugin</groupId>
                  <artifactId>replacer</artifactId>
                  <version>1.5.3</version>
-diff --git a/forge-gui-mobile-dev/pom.xml b/forge-gui-mobile-dev/pom.xml
---- a/forge-gui-mobile-dev/pom.xml
-+++ b/forge-gui-mobile-dev/pom.xml
-@@ -61,57 +61,6 @@
-                 </configuration>
+diff --git a/forge-gui-desktop/pom.xml b/forge-gui-desktop/pom.xml
+--- a/forge-gui-desktop/pom.xml
++++ b/forge-gui-desktop/pom.xml
+@@ -69,62 +69,6 @@
+                 </executions>
              </plugin>
              <plugin>
 -                <groupId>com.akathist.maven.plugins.launch4j</groupId>
@@ -76,49 +71,54 @@ diff --git a/forge-gui-mobile-dev/pom.xml b/forge-gui-mobile-dev/pom.xml
 -                <version>2.5.1</version>
 -                <executions>
 -                    <execution>
--                        <id>l4j-adv</id>
+-                        <id>l4j-gui</id>
 -                        <phase>package</phase>
 -                        <goals>
 -                            <goal>launch4j</goal>
 -                        </goals>
 -                        <configuration>
 -                            <headerType>gui</headerType>
--                            <outfile>${project.build.directory}/forge-adventure.exe</outfile>
+-                            <outfile>${project.build.directory}/forge.exe</outfile>
 -                            <jar>${project.build.finalName}-jar-with-dependencies.jar</jar>
 -                            <dontWrapJar>true</dontWrapJar>
 -                            <errTitle>forge</errTitle>
 -                            <downloadUrl>https://bell-sw.com/pages/downloads/#jdk-17-lts</downloadUrl>
--                            <icon>src/main/config/forge-adventure.ico</icon>
+-                            <icon>src/main/config/forge.ico</icon>
+-                            <classPath>
+-                                <mainClass>forge.view.Main</mainClass>
+-                                <addDependencies>false</addDependencies>
+-                                <preCp>anything</preCp>
+-                            </classPath>
 -                            <jre>
 -                                <minVersion>17</minVersion>
 -                                <requiresJdk>true</requiresJdk>
 -                                <maxHeapSize>4096</maxHeapSize>
 -                                <opts>
 -                                    <opt>${mandatory.java.args}</opt>
+-                                    <opt>${addopen.java.args}</opt>
 -                                </opts>
 -                            </jre>
 -                            <versionInfo>
 -                                <fileVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </fileVersion>
 -                                <txtFileVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </txtFileVersion>
 -                                <fileDescription>Forge</fileDescription>
 -                                <copyright>Forge</copyright>
 -                                <productVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </productVersion>
 -                                <txtProductVersion>
--                                    1.0.0.0
+-                                    ${parsedVersion.majorVersion}.${parsedVersion.minorVersion}.${parsedVersion.incrementalVersion}.0
 -                                </txtProductVersion>
--                                <productName>forge-adventure</productName>
--                                <internalName>forge-adventure</internalName>
--                                <originalFilename>forge-adventure.exe</originalFilename>
+-                                <productName>Forge</productName>
+-                                <internalName>forge</internalName>
+-                                <originalFilename>forge.exe</originalFilename>
 -                            </versionInfo>
 -                        </configuration>
 -                    </execution>
--                    <!--extra-->
 -                </executions>
 -            </plugin>
 -            <plugin>
diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 30d32b82b259..d0dd5177210d 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -14,13 +14,13 @@
 }:
 
 let
-  version = "2.0.05";
+  version = "2.0.06";
 
   src = fetchFromGitHub {
     owner = "Card-Forge";
     repo = "forge";
     rev = "forge-${version}";
-    hash = "sha256-71CZBI4FvN5X7peDjhv+0cdTYv8hWwzM8ePdvQSb6QI=";
+    hash = "sha256-/V8Ce1r68Svf4TQ/zgIqSWjqIFr1uJOmv+aRNLm1qE4=";
   };
 
   # launch4j downloads and runs a native binary during the package phase.
@@ -31,7 +31,7 @@ maven.buildMavenPackage {
   pname = "forge-mtg";
   inherit version src patches;
 
-  mvnHash = "sha256-krPOUaJTo5i3imkDvEkBJH3W01y1KypdvitqmZ5JMMA=";
+  mvnHash = "sha256-DeYmCmsDdNOVMlD+SwvSB2VdqvCDwKghXlyaDuamHiY=";
 
   doCheck = false; # Needs a running Xorg
 
