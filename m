From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/84] pdfsam-basic: fix build for maven 3.10.0
Date: Mon, 19 Oct 2026 11:49:32 +0000
Message-ID: <575970.patch.096522b7a16f@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/096522b7a16f78f451257a998756bb290b3a8b48
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patch to remove duplicate exec-maven-plugin declaration
in mac profile. Previous versions of maven accepted duplicate
plugin declarations, but on maven 3.10.0 this is an error.
It's safe to drop the mac profile since the package only supports
system x86_64-linux.

Assisted-by: OpenCode (GLM-5.3-Flash)
---
 pkgs/by-name/pd/pdfsam-basic/package.nix      |  5 ++
 .../remove-duplicate-exec-maven-plugin.patch  | 53 +++++++++++++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdfsam-basic/remove-duplicate-exec-maven-plugin.patch

diff --git a/pkgs/by-name/pd/pdfsam-basic/package.nix b/pkgs/by-name/pd/pdfsam-basic/package.nix
index 32a9571fdd71..8b6dbeab2cab 100644
--- a/pkgs/by-name/pd/pdfsam-basic/package.nix
+++ b/pkgs/by-name/pd/pdfsam-basic/package.nix
@@ -124,6 +124,11 @@ maven.buildMavenPackage rec {
   mvnParameters = "-Drelease -Dmaven.test.skip";
   mvnHash = "sha256-l8ns++RTK69AV2dq8EFPOzhfzhcgYQlF/OUZ0IZ7QII=";
 
+  # The mac profile declares exec-maven-plugin twice (jpackage and
+  # notarize-dmg executions). Maven >= 3.10 rejects duplicate plugins as a
+  # model validation error, even for inactive profiles.
+  patches = [ ./remove-duplicate-exec-maven-plugin.patch ];
+
   # fix for:
   #
   #   date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z
diff --git a/pkgs/by-name/pd/pdfsam-basic/remove-duplicate-exec-maven-plugin.patch b/pkgs/by-name/pd/pdfsam-basic/remove-duplicate-exec-maven-plugin.patch
new file mode 100644
index 000000000000..fafbfa434ff6
--- /dev/null
+++ b/pkgs/by-name/pd/pdfsam-basic/remove-duplicate-exec-maven-plugin.patch
@@ -0,0 +1,53 @@
+Merge the notarize-dmg execution into the mac profile's first exec-maven-plugin.
+
+The mac profile declared org.codehaus.mojo:exec-maven-plugin twice (for the
+jpackage and notarize-dmg executions). Maven >= 3.10 rejects duplicate
+plugins in a POM as a model validation error, even for inactive profiles.
+Merging the executions keeps the build behaviour identical.
+---
+--- a/pdfsam-basic/pom.xml
++++ b/pdfsam-basic/pom.xml
+@@ -610,6 +610,18 @@
+                                     </arguments>
+                                 </configuration>
+                             </execution>
++                            <execution>
++                                <id>notarize-dmg</id>
++                                <phase>integration-test</phase>
++                                <goals>
++                                    <goal>exec</goal>
++                                </goals>
++                                <configuration>
++                                    <executable>
++                                        ${project.build.directory}/dmg/notarize_dmg.sh
++                                    </executable>
++                                </configuration>
++                            </execution>
+                         </executions>
+                     </plugin>
+                     <plugin>
+@@ -630,24 +642,6 @@
+                             </execution>
+                         </executions>
+                     </plugin>
+-                    <plugin>
+-                        <groupId>org.codehaus.mojo</groupId>
+-                        <artifactId>exec-maven-plugin</artifactId>
+-                        <executions>
+-                            <execution>
+-                                <id>notarize-dmg</id>
+-                                <phase>integration-test</phase>
+-                                <goals>
+-                                    <goal>exec</goal>
+-                                </goals>
+-                                <configuration>
+-                                    <executable>
+-                                        ${project.build.directory}/dmg/notarize_dmg.sh
+-                                    </executable>
+-                                </configuration>
+-                            </execution>
+-                        </executions>
+-                    </plugin>
+                     <plugin>
+                         <!-- this is needed to create a detached signature of the artifact -->
+                         <groupId>org.codehaus.mojo</groupId>
