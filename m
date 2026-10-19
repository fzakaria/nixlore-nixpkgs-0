From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/84] tika: fix build for maven 3.10.0
Date: Mon, 19 Oct 2026 11:49:30 +0000
Message-ID: <575970.patch.9e740ecc6d6a@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/9e740ecc6d6a05bfd2b4a276c924e1f1f7d0ac5c
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patch to remove duplicate zookeeper dependency which used to
work on older maven version but fails on 3.10.0.

Assisted-by: OpenCode (GLM-5.3-Flash)
---
 pkgs/by-name/ti/tika/package.nix              |  3 +++
 ...emove-duplicate-zookeeper-dependency.patch | 23 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch

diff --git a/pkgs/by-name/ti/tika/package.nix b/pkgs/by-name/ti/tika/package.nix
index 4ad36a1c560f..0f440244ca74 100644
--- a/pkgs/by-name/ti/tika/package.nix
+++ b/pkgs/by-name/ti/tika/package.nix
@@ -55,6 +55,9 @@ maven.buildMavenPackage rec {
       url = "https://github.com/apache/tika/commit/bfee6d5569fe9197c4ea947a96e212825184ca33.patch";
       hash = "sha256-LHM2SafZ85f53mWWSbA4ZQ/QSiDeiwNnzAbLGqGQqPM=";
     })
+    # maven >= 3.10 rejects the duplicate org.apache.zookeeper:zookeeper
+    # dependencyManagement entry in tika-parent as a model validation error
+    ./remove-duplicate-zookeeper-dependency.patch
   ];
 
   buildOffline = true;
diff --git a/pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch b/pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch
new file mode 100644
index 000000000000..2c5273a5267e
--- /dev/null
+++ b/pkgs/by-name/ti/tika/remove-duplicate-zookeeper-dependency.patch
@@ -0,0 +1,23 @@
+Remove the first of two identical zookeeper dependencyManagement entries.
+
+The tika-parent pom declares org.apache.zookeeper:zookeeper twice in
+dependencyManagement (once in the general section, once for the Solr 8
+emitter), both resolving to ${zookeeper.version}. Maven >= 3.10 rejects
+duplicate dependencies as a model validation error. Removing the first
+declaration keeps the commented one and does not change resolution, as
+both pick the same version.
+---
+--- a/tika-parent/pom.xml
++++ b/tika-parent/pom.xml
+@@ -496,11 +496,6 @@
+         <version>6.4.1</version>
+       </dependency>
+       <dependency>
+-        <groupId>org.apache.zookeeper</groupId>
+-        <artifactId>zookeeper</artifactId>
+-        <version>${zookeeper.version}</version>
+-      </dependency>
+-      <dependency>
+         <groupId>com.amazonaws</groupId>
+         <artifactId>aws-java-sdk-s3</artifactId>
+         <version>${aws.version}</version>
