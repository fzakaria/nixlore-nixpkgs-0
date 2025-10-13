From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ftl-profile-editor: init at 2020-07-10
Date: Mon, 13 Oct 2025 14:18:07 +0000
Message-ID: <451682.patch.92c255b1201b@nixpkgs.nixlore.dev>
In-Reply-To: <451682@nixpkgs.nixlore.dev>
References: <451682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451682/commits/92c255b1201bd674b775bbec416256fc59a77aed
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ft/ftl-profile-editor/java-bump.patch     | 39 ++++++++++++++++++
 .../by-name/ft/ftl-profile-editor/package.nix | 40 +++++++++++++++++++
 2 files changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ft/ftl-profile-editor/java-bump.patch
 create mode 100644 pkgs/by-name/ft/ftl-profile-editor/package.nix

diff --git a/pkgs/by-name/ft/ftl-profile-editor/java-bump.patch b/pkgs/by-name/ft/ftl-profile-editor/java-bump.patch
new file mode 100644
index 000000000000..dff5c9c2d3ad
--- /dev/null
+++ b/pkgs/by-name/ft/ftl-profile-editor/java-bump.patch
@@ -0,0 +1,39 @@
+diff --git a/pom.xml b/pom.xml
+index ad3d57d..5264869 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -6,9 +6,9 @@
+ 	<name>FTL Profile Editor</name>
+ 
+ 	<properties>
+-		<jdk.version>1.6</jdk.version>
+-		<maven.compiler.source>1.6</maven.compiler.source>
+-		<maven.compiler.target>1.6</maven.compiler.target>
++    <jdk.version>1.8</jdk.version>
++    <maven.compiler.source>1.8</maven.compiler.source>
++    <maven.compiler.target>1.8</maven.compiler.target>
+ 		<project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
+ 	</properties>
+ 
+@@ -63,7 +63,19 @@
+ 		<dependency>
+ 			<groupId>com.beust</groupId>
+ 			<artifactId>jcommander</artifactId>
+-			<version>1.48</version>  <!-- Since 1.55, requires Java 7. Since 1.58, Java 8. -->
++      <version>1.48</version> <!-- Since 1.55, requires Java 7. Since 1.58, Java 8. -->
++    </dependency>
++    <dependency>
++      <groupId>jakarta.xml.bind</groupId>
++      <artifactId>jakarta.xml.bind-api</artifactId>
++      <version>2.3.2</version>
++    </dependency>
++
++    <!-- Runtime, com.sun.xml.bind module -->
++    <dependency>
++      <groupId>org.glassfish.jaxb</groupId>
++      <artifactId>jaxb-runtime</artifactId>
++      <version>2.3.2</version>
+ 		</dependency>
+ 	</dependencies>
+   
+
diff --git a/pkgs/by-name/ft/ftl-profile-editor/package.nix b/pkgs/by-name/ft/ftl-profile-editor/package.nix
new file mode 100644
index 000000000000..81e04e485212
--- /dev/null
+++ b/pkgs/by-name/ft/ftl-profile-editor/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jre,
+  makeWrapper,
+}:
+maven.buildMavenPackage {
+  pname = "ftl-profile-editor";
+  version = "2020-07-10";
+
+  src = fetchFromGitHub {
+    owner = "Vhati";
+    repo = "ftl-profile-editor";
+    rev = "781da4701ad3c91ae48b4f1ae0decf35f8856b98";
+    hash = "sha256-xbq7EfOBtDJUNngV5GRWqOlyvA+pMSTRulyiukQN+aI=";
+  };
+
+  patches = [ ./java-bump.patch ];
+
+  mvnHash = "sha256-A4PTeytmlt7DTusPihWhuaR3zUopDm6uOnGlXoMx+20=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share/FTLProfileEditor
+    install -Dm644 target/FTLProfileEditor.jar $out/share/FTLProfileEditor
+
+    makeWrapper ${lib.getExe' jre "java"} $out/bin/FTLProfileEditor \
+      --add-flags "-jar $out/share/FTLProfileEditor/FTLProfileEditor.jar"
+  '';
+
+  meta = {
+    description = "A 3rd party tool to edit user files for FTL.";
+    homepage = "https://github.com/Vhati/ftl-profile-editor";
+    license = with lib.licenses; gpl2;
+    maintainers = with lib.maintainers; [ mib ];
+    mainProgram = "FTLProfileEditor";
+  };
+}
