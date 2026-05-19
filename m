From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] junit_4: init at 4.13.2
Date: Tue, 19 May 2026 14:55:57 +0000
Message-ID: <521970.patch.d085d3d29186@nixpkgs.nixlore.dev>
In-Reply-To: <521970@nixpkgs.nixlore.dev>
References: <521970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521970/commits/d085d3d291869eec778690dd1ae2a453fbd2e6a2
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...Item-return-type-cast-for-hamcrest-2.patch | 10 +++
 ...02-remove-hamcrest-factory-decorators.diff | 72 ++++++++++++++++
 pkgs/by-name/ju/junit_4/package.nix           | 84 +++++++++++++++++++
 3 files changed, 166 insertions(+)
 create mode 100644 pkgs/by-name/ju/junit_4/0001-fix-everyItem-return-type-cast-for-hamcrest-2.patch
 create mode 100644 pkgs/by-name/ju/junit_4/0002-remove-hamcrest-factory-decorators.diff
 create mode 100644 pkgs/by-name/ju/junit_4/package.nix

diff --git a/pkgs/by-name/ju/junit_4/0001-fix-everyItem-return-type-cast-for-hamcrest-2.patch b/pkgs/by-name/ju/junit_4/0001-fix-everyItem-return-type-cast-for-hamcrest-2.patch
new file mode 100644
index 000000000000..b97857bac31f
--- /dev/null
+++ b/pkgs/by-name/ju/junit_4/0001-fix-everyItem-return-type-cast-for-hamcrest-2.patch
@@ -0,0 +1,10 @@
+--- a/src/main/java/org/junit/matchers/JUnitMatchers.java
++++ b/src/main/java/org/junit/matchers/JUnitMatchers.java
+@@ -59,6 +59,7 @@ public class JUnitMatchers {
+      */
+     @Deprecated
++    @SuppressWarnings("unchecked")
+     public static <T> Matcher<Iterable<T>> everyItem(final Matcher<T> elementMatcher) {
+-        return CoreMatchers.everyItem(elementMatcher);
++        return (Matcher<Iterable<T>>) (Object) CoreMatchers.everyItem(elementMatcher);
+     }
diff --git a/pkgs/by-name/ju/junit_4/0002-remove-hamcrest-factory-decorators.diff b/pkgs/by-name/ju/junit_4/0002-remove-hamcrest-factory-decorators.diff
new file mode 100644
index 000000000000..c1c2d9d0d7da
--- /dev/null
+++ b/pkgs/by-name/ju/junit_4/0002-remove-hamcrest-factory-decorators.diff
@@ -0,0 +1,72 @@
+diff --git a/src/main/java/org/junit/internal/matchers/StacktracePrintingMatcher.java b/src/main/java/org/junit/internal/matchers/StacktracePrintingMatcher.java
+index 93a6827..3ea4a81 100644
+--- a/src/main/java/org/junit/internal/matchers/StacktracePrintingMatcher.java
++++ b/src/main/java/org/junit/internal/matchers/StacktracePrintingMatcher.java
+@@ -1,7 +1,6 @@
+ package org.junit.internal.matchers;
+ 
+ import org.hamcrest.Description;
+-import org.hamcrest.Factory;
+ import org.hamcrest.Matcher;
+ 
+ import org.junit.internal.Throwables;
+@@ -39,13 +38,11 @@ public class StacktracePrintingMatcher<T extends Throwable> extends
+         return Throwables.getStacktrace(throwable);
+     }
+ 
+-    @Factory
+     public static <T extends Throwable> Matcher<T> isThrowable(
+             Matcher<T> throwableMatcher) {
+         return new StacktracePrintingMatcher<T>(throwableMatcher);
+     }
+ 
+-    @Factory
+     public static <T extends Exception> Matcher<T> isException(
+             Matcher<T> exceptionMatcher) {
+         return new StacktracePrintingMatcher<T>(exceptionMatcher);
+diff --git a/src/main/java/org/junit/internal/matchers/ThrowableCauseMatcher.java b/src/main/java/org/junit/internal/matchers/ThrowableCauseMatcher.java
+index 6e2ff5e..932ebdd 100644
+--- a/src/main/java/org/junit/internal/matchers/ThrowableCauseMatcher.java
++++ b/src/main/java/org/junit/internal/matchers/ThrowableCauseMatcher.java
+@@ -1,7 +1,6 @@
+ package org.junit.internal.matchers;
+ 
+ import org.hamcrest.Description;
+-import org.hamcrest.Factory;
+ import org.hamcrest.Matcher;
+ import org.hamcrest.TypeSafeMatcher;
+ 
+@@ -43,8 +42,7 @@ public class ThrowableCauseMatcher<T extends Throwable> extends
+      * @param matcher to apply to the cause of the outer exception
+      * @param <T> type of the outer exception
+      */
+-    @Factory
+     public static <T extends Throwable> Matcher<T> hasCause(final Matcher<?> matcher) {
+         return new ThrowableCauseMatcher<T>(matcher);
+     }
+-}
+\ No newline at end of file
++}
+diff --git a/src/main/java/org/junit/internal/matchers/ThrowableMessageMatcher.java b/src/main/java/org/junit/internal/matchers/ThrowableMessageMatcher.java
+index 74386a8..b48e672 100644
+--- a/src/main/java/org/junit/internal/matchers/ThrowableMessageMatcher.java
++++ b/src/main/java/org/junit/internal/matchers/ThrowableMessageMatcher.java
+@@ -1,7 +1,6 @@
+ package org.junit.internal.matchers;
+ 
+ import org.hamcrest.Description;
+-import org.hamcrest.Factory;
+ import org.hamcrest.Matcher;
+ import org.hamcrest.TypeSafeMatcher;
+ 
+@@ -30,8 +29,7 @@ public class ThrowableMessageMatcher<T extends Throwable> extends
+         matcher.describeMismatch(item.getMessage(), description);
+     }
+ 
+-    @Factory
+     public static <T extends Throwable> Matcher<T> hasMessage(final Matcher<String> matcher) {
+         return new ThrowableMessageMatcher<T>(matcher);
+     }
+-}
+\ No newline at end of file
++}
diff --git a/pkgs/by-name/ju/junit_4/package.nix b/pkgs/by-name/ju/junit_4/package.nix
new file mode 100644
index 000000000000..eebc597b2d11
--- /dev/null
+++ b/pkgs/by-name/ju/junit_4/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  jdk,
+  java-hamcrest,
+  stripJavaArchivesHook,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "junit";
+  version = "4.13.2";
+
+  src = fetchFromGitHub {
+    owner = "junit-team";
+    repo = "junit4";
+    tag = "r${finalAttrs.version}";
+    hash = "sha256-A6ZbmsECwP/hYqmIoU3rDvEX3V9Dx3FtCgAxpv8n8+Q=";
+  };
+
+  nativeBuildInputs = [
+    jdk
+    stripJavaArchivesHook
+  ];
+
+  propagatedBuildInputs = [ java-hamcrest ];
+
+  patches = [
+    # hamcrest 2.0+ changed everyItem return type from Matcher<Iterable<T>> to
+    # Matcher<Iterable<? extends T>>; cast through Object to satisfy old signature
+    ./0001-fix-everyItem-return-type-cast-for-hamcrest-2.patch
+    # @Factory was removed from hamcrest 2.0+; it was a no-op marker annotation
+    ./0002-remove-hamcrest-factory-decorators.diff
+  ];
+
+  postPatch = ''
+    # Generate Version.java from the template (Maven normally does this)
+    # The committed Version.java has a stale "4.13.2-SNAPSHOT" string
+    mv src/main/java/junit/runner/Version.java.template \
+       src/main/java/junit/runner/Version.java
+    substituteInPlace src/main/java/junit/runner/Version.java \
+      --replace-fail '@version@' '${finalAttrs.version}'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p build/classes
+
+    find src/main/java -name "*.java" > sources.txt
+
+    javac \
+      --release 8 \
+      -classpath "$(find ${java-hamcrest}/share/java -name '*.jar' | tr '\n' ':')" \
+      -encoding ISO-8859-1 \
+      -d build/classes \
+      @sources.txt
+
+    cp -r src/main/resources/. build/classes/ 2>/dev/null || true
+
+    jar cf junit-${finalAttrs.version}.jar -C build/classes .
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 junit-${finalAttrs.version}.jar $out/share/java/junit-${finalAttrs.version}.jar
+
+    runHook postInstall
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  meta = {
+    description = "JUnit 4 testing framework for Java";
+    homepage = "https://junit.org/junit4/";
+    license = lib.licenses.epl10;
+    maintainers = with lib.maintainers; [ airone01 ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
