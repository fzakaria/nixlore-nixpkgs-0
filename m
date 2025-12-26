From: "Oxy8" <34687508+Oxy8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protege: 5.6.4 -> 5.6.8
Date: Fri, 26 Dec 2025 19:04:53 +0000
Message-ID: <474406.patch.f36b66a3c6f1@nixpkgs.nixlore.dev>
In-Reply-To: <474406@nixpkgs.nixlore.dev>
References: <474406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474406/commits/f36b66a3c6f160e81bd40169ba0eb63f08093bc2
X-GitHub-Login: Oxy8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/protege/enforce-plugin-versions.patch  | 52 +++++++++----------
 pkgs/by-name/pr/protege/package.nix           |  6 +--
 2 files changed, 28 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/pr/protege/enforce-plugin-versions.patch b/pkgs/by-name/pr/protege/enforce-plugin-versions.patch
index 1df4594f2c99..e778fb1010aa 100644
--- a/pkgs/by-name/pr/protege/enforce-plugin-versions.patch
+++ b/pkgs/by-name/pr/protege/enforce-plugin-versions.patch
@@ -1,43 +1,41 @@
-diff --git a/pom.xml b/pom.xml
-index 839bed04..4cb5f392 100644
 --- a/pom.xml
 +++ b/pom.xml
-@@ -358,6 +358,30 @@
+@@ -347,6 +347,30 @@
  						<release>11</release>
  					</configuration>
  				</plugin>
++				
++				<plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-install-plugin</artifactId>
++          <version>3.1.1</version>
++        </plugin>
 +
-+                                <plugin>
-+					<groupId>org.apache.maven.plugins</groupId>
-+					<artifactId>maven-install-plugin</artifactId>
-+					<version>3.1.1</version>
-+                                </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-site-plugin</artifactId>
++          <version>3.12.1</version>
++        </plugin>
 +
-+                                <plugin>
-+					<groupId>org.apache.maven.plugins</groupId>
-+					<artifactId>maven-site-plugin</artifactId>
-+					<version>3.12.1</version>
-+                                </plugin>
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-deploy-plugin</artifactId>
++          <version>3.1.1</version>
++        </plugin>
 +
-+                                <plugin>
-+					<groupId>org.apache.maven.plugins</groupId>
-+					<artifactId>maven-deploy-plugin</artifactId>
-+					<version>3.1.1</version>
-+                                </plugin>
-+
-+                                <plugin>
-+					<groupId>org.apache.maven.plugins</groupId>
-+					<artifactId>maven-jar-plugin</artifactId>
-+					<version>3.3.0</version>
-+                                </plugin>
- 							
++        <plugin>
++          <groupId>org.apache.maven.plugins</groupId>
++          <artifactId>maven-jar-plugin</artifactId>
++          <version>3.3.0</version>
++        </plugin>
+ 
  				<plugin>
  					<groupId>org.apache.maven.plugins</groupId>
-@@ -476,6 +494,7 @@
+@@ -465,6 +489,7 @@
  								<requireMavenVersion>
  									<version>3.6.3</version>
  								</requireMavenVersion>
-+                                                                <requirePluginVersions/>
++								<requirePluginVersions/>
  							</rules>
  						</configuration>
  					</execution>
diff --git a/pkgs/by-name/pr/protege/package.nix b/pkgs/by-name/pr/protege/package.nix
index 45bd7081b6e9..b126923e85d7 100644
--- a/pkgs/by-name/pr/protege/package.nix
+++ b/pkgs/by-name/pr/protege/package.nix
@@ -11,17 +11,17 @@
 
 maven.buildMavenPackage rec {
   pname = "protege";
-  version = "5.6.4";
+  version = "5.6.8";
 
   src = fetchFromGitHub {
     owner = "protegeproject";
     repo = "protege";
     rev = version;
-    hash = "sha256-Q3MHa7nCeF31n7JPltcemFBc/sJwGA9Ev0ymjQhY/U0=";
+    hash = "sha256-GplMEVEBYSTTzrGzbHlbQTXqJYka6r0QfBZFVCS7wCs=";
   };
 
   mvnJdk = jdk11;
-  mvnHash = "sha256-kemP2gDv1CYuaoK0fwzBxdLTusarPasf2jCDQj/HPYE=";
+  mvnHash = "sha256-xC/zLPPLbQ8tZIkCZHOfY6FEaWXFF5ZC1LX4ovaSSqg=";
 
   patches = [
     # Pin built-in Maven plugins to avoid checksum variations on Maven updates
