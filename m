From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/84] keycloak-config-cli: fix build for maven 3.10.0
Date: Mon, 19 Oct 2026 11:49:31 +0000
Message-ID: <575970.patch.8cbb114125b1@nixpkgs.nixlore.dev>
In-Reply-To: <575970@nixpkgs.nixlore.dev>
References: <575970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575970/commits/8cbb114125b1b00eb615f325ede057e6ef4e9744
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add patch to remove duplicate snakeyaml dependency which used
to work on older maven version but fails on 3.10.0.

Assisted-by: OpenCode (GLM-5.3-Flash)
---
 .../by-name/ke/keycloak-config-cli/package.nix |  5 +++++
 ...remove-duplicate-snakeyaml-dependency.patch | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ke/keycloak-config-cli/remove-duplicate-snakeyaml-dependency.patch

diff --git a/pkgs/by-name/ke/keycloak-config-cli/package.nix b/pkgs/by-name/ke/keycloak-config-cli/package.nix
index f599bfab35b2..0b9dd01d2955 100644
--- a/pkgs/by-name/ke/keycloak-config-cli/package.nix
+++ b/pkgs/by-name/ke/keycloak-config-cli/package.nix
@@ -20,6 +20,11 @@ maven.buildMavenPackage (finalAttrs: {
 
   mvnHash = "sha256-Ff9ra9ruPJ8PA0bmC8uU8PiNqjtJoR4U04veZAqZ3sM=";
 
+  # The pom.xml declares org.yaml:snakeyaml twice: once with a version and
+  # once without. Maven >= 3.10 rejects duplicate dependencies as a model
+  # validation error, so remove the version-less duplicate.
+  patches = [ ./remove-duplicate-snakeyaml-dependency.patch ];
+
   # JavaScriptEvaluatorTest needs GraalVM's Truffle engine, which fails to
   # initialize on the sandbox JDK (org.graalvm.polyglot.Engine$ImplHolder).
   doCheck = false;
diff --git a/pkgs/by-name/ke/keycloak-config-cli/remove-duplicate-snakeyaml-dependency.patch b/pkgs/by-name/ke/keycloak-config-cli/remove-duplicate-snakeyaml-dependency.patch
new file mode 100644
index 000000000000..cba1586447b1
--- /dev/null
+++ b/pkgs/by-name/ke/keycloak-config-cli/remove-duplicate-snakeyaml-dependency.patch
@@ -0,0 +1,18 @@
+Remove the version-less duplicate declaration of org.yaml:snakeyaml.
+
+Maven >= 3.10 rejects duplicate dependencies in a POM as a model
+validation error. The versioned declaration earlier in the file is kept
+so the version still comes from the snakeyaml.version property.
+--- a/pom.xml
++++ b/pom.xml
+@@ -332,10 +332,6 @@
+             <artifactId>javers-core</artifactId>
+         </dependency>
+ 
+-        <dependency>
+-            <groupId>org.yaml</groupId>
+-            <artifactId>snakeyaml</artifactId>
+-        </dependency>
+ 
+         <dependency>
+             <groupId>org.graalvm.polyglot</groupId>
