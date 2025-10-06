From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gradle: check GRADLE_OPTS in tests
Date: Mon, 06 Oct 2025 06:30:23 +0000
Message-ID: <449037.patch.dd421437cea9@nixpkgs.nixlore.dev>
In-Reply-To: <449037@nixpkgs.nixlore.dev>
References: <449037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449037/commits/dd421437cea9b2e5b83e87d73618a3a43d36b407
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can replace the org.gradle.native.dir environment variable with
GRADLE_OPTS and -D which seems like the "nice" way to do the same thing
now.
---
 .../tools/build-managers/gradle/default.nix          | 12 ++++++++----
 .../gradle/tests/java-application/build.gradle       | 10 +++++++++-
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index d673c0b9f533..efb0253e4c65 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -68,8 +68,8 @@ let
               ''
                 cp -a $src/* .
                 substituteInPlace ./build.gradle --replace-fail '@JAVA_VERSION@' '${javaMajorVersion}'
-                env GRADLE_USER_HOME=$TMPDIR/gradle org.gradle.native.dir=$TMPDIR/native \
-                gradle run --no-daemon --quiet --console plain > $out
+                env GRADLE_USER_HOME=$TMPDIR/gradle GRADLE_OPTS=-Dorg.gradle.native.dir=$TMPDIR/native \
+                  gradle run --no-daemon --quiet --console plain > $out
                 actual="$(<$out)"
                 if [[ "${javaVersion}" != "$actual"* ]]; then
                   echo "Error: Expected '${javaVersion}', to start with '$actual'" >&2
@@ -275,7 +275,7 @@ let
         version = testers.testVersion {
           package = finalAttrs.finalPackage;
           command = ''
-            env GRADLE_USER_HOME=$TMPDIR/gradle org.gradle.native.dir=$TMPDIR/native \
+            env GRADLE_USER_HOME=$TMPDIR/gradle GRADLE_OPTS=-Dorg.gradle.native.dir=$TMPDIR/native \
               gradle --version
           '';
         };
@@ -291,7 +291,11 @@ let
               }
               ''
                 cp -a $src/* .
-                env GRADLE_USER_HOME=$TMPDIR/gradle org.gradle.native.dir=$TMPDIR/native \
+
+                # Make sure GRADLE_OPTS works.
+                env \
+                  GRADLE_USER_HOME=$TMPDIR/gradle \
+                  GRADLE_OPTS="-Dorg.gradle.native.dir=$TMPDIR/native -Dnix.test.mainClass=Main" \
                   gradle run --no-daemon --quiet --console plain > $out
               '';
         };
diff --git a/pkgs/development/tools/build-managers/gradle/tests/java-application/build.gradle b/pkgs/development/tools/build-managers/gradle/tests/java-application/build.gradle
index adfea7d6a2d2..555f587596ad 100644
--- a/pkgs/development/tools/build-managers/gradle/tests/java-application/build.gradle
+++ b/pkgs/development/tools/build-managers/gradle/tests/java-application/build.gradle
@@ -2,6 +2,14 @@ plugins {
     id('application')
 }
 
+String getPropOrDie(String prop, String message) {
+    def ret = System.getProperty(prop)
+    if (!ret) {
+        throw new RuntimeException(message)
+    }
+    return ret
+}
+
 application {
-    mainClass = 'Main'
+    mainClass = getPropOrDie('nix.test.mainClass', 'No main class defined, perhaps GRADLE_OPTS broke?')
 }
