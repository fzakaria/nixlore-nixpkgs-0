From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fop: add patch to "fix" maven versions
Date: Fri, 22 May 2026 05:08:34 +0000
Message-ID: <522916.patch.d26b184247e6@nixpkgs.nixlore.dev>
In-Reply-To: <522916@nixpkgs.nixlore.dev>
References: <522916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522916/commits/d26b184247e61fa9d37d7fd8d5ab0925621c2b65
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, the fop build will fail whenever we update the
`maven` Nixpkgs package (and require an updated `mvnHash` setting.

This patch explicitly specifies the versions of all Maven plugins,
so they can be captured in a fixed-output-derivation.
---
 .../fo/fop/fix-maven-plugin-versions.patch    | 72 +++++++++++++++++++
 pkgs/by-name/fo/fop/package.nix               |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/fo/fop/fix-maven-plugin-versions.patch

diff --git a/pkgs/by-name/fo/fop/fix-maven-plugin-versions.patch b/pkgs/by-name/fo/fop/fix-maven-plugin-versions.patch
new file mode 100644
index 000000000000..18429cc71edc
--- /dev/null
+++ b/pkgs/by-name/fo/fop/fix-maven-plugin-versions.patch
@@ -0,0 +1,72 @@
+diff --git a/pom.xml b/pom.xml
+index 8f135d34c..f4e972e2d 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -92,6 +92,41 @@
+           <artifactId>maven-jar-plugin</artifactId>
+           <version>${jar.plugin.version}</version>
+         </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-site-plugin</artifactId>
++          <version>3.20.0</version>
++        </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-clean-plugin</artifactId>
++          <version>3.2.0</version>
++        </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-install-plugin</artifactId>
++          <version>3.1.3</version>
++        </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-deploy-plugin</artifactId>
++          <version>3.1.2</version>
++        </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-resources-plugin</artifactId>
++          <version>3.3.1</version>
++        </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-dependency-plugin</artifactId>
++          <version>3.7.0</version>
++        </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-assembly-plugin</artifactId>
++          <version>3.7.1</version>
++        </plugin>
+         <plugin>
+           <groupId>org.apache.maven.plugins</groupId>
+           <artifactId>maven-project-info-reports-plugin</artifactId>
+@@ -107,6 +142,25 @@
+           <artifactId>spotbugs-maven-plugin</artifactId>
+           <version>${findbugs.plugin.version}</version>
+         </plugin>        
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-enforcer-plugin</artifactId>
++          <version>3.5.0</version>
++          <configuration>
++            <rules>
++              <requirePluginVersions />
++            </rules>
++          </configuration>
++          <executions>
++            <execution>
++              <id>require-all-plugin-versions-to-be-set</id>
++              <phase>validate</phase>
++              <goals>
++                <goal>enforce</goal>
++              </goals>
++            </execution>
++          </executions>
++        </plugin>
+       </plugins>
+     </pluginManagement>
+   </build>
diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
index e2f1e0ff3319..3b0aced900e1 100644
--- a/pkgs/by-name/fo/fop/package.nix
+++ b/pkgs/by-name/fo/fop/package.nix
@@ -16,6 +16,8 @@ maven.buildMavenPackage rec {
     hash = "sha256-uY6cUjmyuenfK3jAWvugsYa5qg8rbnvRZZ6qA/g2fZM=";
   };
 
+  patches = [ ./fix-maven-plugin-versions.patch ];
+
   mvnHash = "sha256-EaOIAy0+YPrF+yGsFKKqcA4bt90bq1Z86V57P9rMatE=";
 
   buildOffline = true;
