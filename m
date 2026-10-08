From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/languages-frameworks/java: document buildJavaPackage
Date: Thu, 08 Oct 2026 15:06:28 +0000
Message-ID: <571763.patch.59a82b3fc551@nixpkgs.nixlore.dev>
In-Reply-To: <571763@nixpkgs.nixlore.dev>
References: <571763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571763/commits/59a82b3fc551359556c69975fe54e93085c68f58
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.8 Flash (high)
---
 doc/languages-frameworks/java.section.md | 53 ++++++++++++++++++++++++
 doc/redirects.json                       |  6 +++
 2 files changed, 59 insertions(+)

diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index a69f7a16f268..35fbc19ab0d8 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -133,3 +133,56 @@ OpenJDK. For instance, to use the GNU Java Compiler:
 
 Here, Ant will automatically use `gij` (the GNU Java Runtime) instead of
 the OpenJRE.
+
+## Package Java libraries with `buildJavaPackage` {#sec-java-buildJavaPackage}
+
+Package Java software that does not require Maven, Gradle, or Ant:
+
+```nix
+{
+  lib,
+  buildJavaPackage,
+  fetchFromGitHub,
+  jspecify,
+}:
+
+buildJavaPackage (finalAttrs: {
+  pname = "jsoup";
+  version = "1.17.2";
+
+  src = fetchFromGitHub {
+    owner = "jhy";
+    repo = "jsoup";
+    rev = "jsoup-${finalAttrs.version}";
+    hash = "sha256-Zkq2W9p8AAgeuWxze1QJfmmzwLPz4iNm6UggW5sZmJ0=";
+  };
+
+  classpath = [ jspecify ];
+
+  meta = {
+    homepage = "https://jsoup.org/";
+    description = "Java HTML parser";
+    license = lib.licenses.mit;
+  };
+})
+```
+
+`buildJavaPackage` compiles `.java` source files with `javac`.
+It bundles compiled classes and resources into a JAR archive with `jar`.
+The builder installs `${jarName}-${version}.jar` and a `${jarName}.jar` symlink into `$out/share/java/`.
+
+### Attribute reference {#sec-java-buildJavaPackage-attributes}
+
+`buildJavaPackage` accepts `stdenvNoCC.mkDerivation` attributes, and:
+
+* `jdk` (optional, default `buildPackages.jdk`): Compiler package for `nativeBuildInputs`.
+* `javaRelease` (optional): Target Java release version passed to `javac --release`. Omit or set to `null` to omit `--release` and pass custom `-source` and `-target` flags in `javacFlags`, or don't and let `javac` decide.
+* `encoding` (optional, default `"UTF-8"`): Source file encoding passed to `javac -encoding`.
+* `javaSourceDir` (optional, default `"src/main/java"`): Source directory relative to the repository root.
+* `resourcesDir` (optional, default `"src/main/resources"`): Resource directory to include in the JAR.
+* `excludeSourcePatterns` (optional, default `[ ]`): File patterns to exclude when compiling.
+* `jarName` (optional, default `finalAttrs.pname`): Output JAR file name without the `.jar` extension.
+* `javacFlags` (optional, default `[ ]`): Extra flags passed to `javac`.
+* `classpath` (optional, default `[ ]`): Java packages whose JAR files are added to `buildInputs` and the compilation classpath.
+* `propagatedClasspath` (optional, default `[ ]`): Java dependencies added to `propagatedBuildInputs` for downstream packages.
+* `extraClasspath` (optional, default `""`): String appended to the `-classpath` compiler argument.
diff --git a/doc/redirects.json b/doc/redirects.json
index f4f514e35de3..c876159b0f3a 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -464,6 +464,12 @@
   "sec-inkscape": [
     "index.html#sec-inkscape"
   ],
+  "sec-java-buildJavaPackage": [
+    "index.html#sec-java-buildJavaPackage"
+  ],
+  "sec-java-buildJavaPackage-attributes": [
+    "index.html#sec-java-buildJavaPackage-attributes"
+  ],
   "sec-language-cosmic": [
     "index.html#sec-language-cosmic"
   ],
