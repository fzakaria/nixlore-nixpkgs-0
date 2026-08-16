From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkstyle: drop `nexus-codehaus-snapshot` plugin repository
Date: Sun, 16 Aug 2026 17:35:06 +0000
Message-ID: <553387.patch.f6bc687b51d2@nixpkgs.nixlore.dev>
In-Reply-To: <553387@nixpkgs.nixlore.dev>
References: <553387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553387/commits/f6bc687b51d263faa61d0f0cc155d5f487a18c4c
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...-codehaus-snapshot-plugin-repository.patch | 30 +++++++++++++++++++
 pkgs/by-name/ch/checkstyle/package.nix        |  5 ++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ch/checkstyle/drop-nexus-codehaus-snapshot-plugin-repository.patch

diff --git a/pkgs/by-name/ch/checkstyle/drop-nexus-codehaus-snapshot-plugin-repository.patch b/pkgs/by-name/ch/checkstyle/drop-nexus-codehaus-snapshot-plugin-repository.patch
new file mode 100644
index 000000000000..30bb74107887
--- /dev/null
+++ b/pkgs/by-name/ch/checkstyle/drop-nexus-codehaus-snapshot-plugin-repository.patch
@@ -0,0 +1,30 @@
+From aada568827c9f619dabfab8bbc6522acc8f234f3 Mon Sep 17 00:00:00 2001
+From: Petr Portnov <mrjarviscraft@gmail.com>
+Date: Sun, 16 Aug 2026 17:19:49 +0300
+Subject: [PATCH] Issue #21241: Drop `nexus-codehaus-snapshot` plugin
+ repository
+
+---
+ pom.xml | 9 ---------
+ 1 file changed, 9 deletions(-)
+
+diff --git a/pom.xml b/pom.xml
+index f78f97d802398a882ee99e2f3bf88e200c2094bd..3bc4fcf62de207acce7b5a4bdbe47f4c30bccb6e 100644
+--- a/pom.xml
++++ b/pom.xml
+@@ -529,15 +529,6 @@
+     </dependency>
+   </dependencies>
+ 
+-  <!-- that repositories are required for testing plugin's snapshot version -->
+-  <pluginRepositories>
+-    <pluginRepository>
+-      <id>nexus-codehaus-snapshot</id>
+-      <name>Codehaus Snapshots</name>
+-      <url>https://oss.sonatype.org/content/repositories/codehaus-snapshots/</url>
+-    </pluginRepository>
+-  </pluginRepositories>
+-
+   <build>
+     <pluginManagement>
+       <plugins>
diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
index 149f768dd576..3290878f2fbd 100644
--- a/pkgs/by-name/ch/checkstyle/package.nix
+++ b/pkgs/by-name/ch/checkstyle/package.nix
@@ -18,6 +18,11 @@ maven.buildMavenPackage (finalAttrs: {
     hash = "sha256-RJ0ALYE+X2wUdFB4WpGIKYYeRau7AHr5m2Qk3amiXX4=";
   };
 
+  patches = [
+    # PR: https://github.com/checkstyle/checkstyle/pull/21242
+    ./drop-nexus-codehaus-snapshot-plugin-repository.patch
+  ];
+
   mvnHash = "sha256-NWTabR7E3aXkLaERZmolOoWPzERnOT/1q7+DW815p9U=";
 
   nativeBuildInputs = [
