From: "Evan Goode" <mail@evangoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] processing: Use jogl from nixpkgs
Date: Sat, 21 Mar 2026 19:43:29 +0000
Message-ID: <502018.patch.ab2b06e48ea1@nixpkgs.nixlore.dev>
In-Reply-To: <502018@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018/commits/ab2b06e48ea10edb95fd68349bfa7b1e1a6b75ec
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves https://github.com/NixOS/nixpkgs/issues/501949.

Following https://github.com/NixOS/nixpkgs/pull/466611, JOGL from Maven
was being used instead of JOGL in nixpkgs. The nixpkgs JOGL contains a
patch to nixify a reference to /bin/true.

Assisted-by: GLM-5
---
 pkgs/by-name/pr/processing/package.nix            | 12 ++++++++----
 pkgs/by-name/pr/processing/use-nixpkgs-jogl.patch | 14 ++++++++++++++
 2 files changed, 22 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/pr/processing/use-nixpkgs-jogl.patch

diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
index 8c46e511ba13..0d0b774afaec 100644
--- a/pkgs/by-name/pr/processing/package.nix
+++ b/pkgs/by-name/pr/processing/package.nix
@@ -72,6 +72,9 @@ stdenv.mkDerivation rec {
 
     # dirPermissions: Without this, some gradle tasks (e.g. includeJdk) fail to copy contents of read-only subfolders within the nix store
     ./fix-permissions.patch
+
+    # Use jogl from nixpkgs instead of downloading from maven
+    ./use-nixpkgs-jogl.patch
   ];
 
   nativeBuildInputs = [
@@ -104,8 +107,7 @@ stdenv.mkDerivation rec {
     runHook preBuild
     runHook preGradleUpdate
 
-    mkdir -p app/lib core/library
-    ln -s ${jogl}/share/java/* core/library/
+    mkdir -p app/lib
     ln -s ${vaqua} app/lib/VAqua9.jar
     ln -s ${flatlaf} app/lib/flatlaf.jar
     ln -s ${lsp4j} java/mode/org.eclipse.lsp4j.jar
@@ -129,13 +131,15 @@ stdenv.mkDerivation rec {
     substituteInPlace app/build.gradle.kts \
       --replace-fail "https://github.com/processing/processing-examples/archive/refs/heads/main.zip" "https://github.com/processing/processing-examples/archive/b10c9e9a05a0d6c20d233ca7f30d315b5047720e.zip" \
       --replace-fail "https://github.com/processing/processing-website/archive/refs/heads/main.zip" "https://github.com/processing/processing-website/archive/f11676d1b7464291a23ae834f2ef6ab00baaed8e.zip"
+
+    substituteInPlace core/build.gradle.kts \
+      --replace-fail "@@joglPath@@" "${jogl}"
   '';
 
   buildPhase = ''
     runHook preBuild
 
-    mkdir -p app/lib core/library
-    ln -s ${jogl}/share/java/* core/library/
+    mkdir -p app/lib
     ln -s ${vaqua} app/lib/VAqua9.jar
     ln -s ${flatlaf} app/lib/flatlaf.jar
     ln -s ${lsp4j} java/mode/org.eclipse.lsp4j.jar
diff --git a/pkgs/by-name/pr/processing/use-nixpkgs-jogl.patch b/pkgs/by-name/pr/processing/use-nixpkgs-jogl.patch
new file mode 100644
index 000000000000..edb5b0bf86e9
--- /dev/null
+++ b/pkgs/by-name/pr/processing/use-nixpkgs-jogl.patch
@@ -0,0 +1,14 @@
+diff --git a/core/build.gradle.kts b/core/build.gradle.kts
+index 8f7211b13..82c229f76 100644
+--- a/core/build.gradle.kts
++++ b/core/build.gradle.kts
+@@ -29,8 +29,7 @@ sourceSets{
+ }
+ 
+ dependencies {
+-    implementation(libs.jogl)
+-    implementation(libs.gluegen)
++    implementation(fileTree("@@joglPath@@/share/java") { include("*.jar") })
+
+     testImplementation(libs.junit)
+ }
