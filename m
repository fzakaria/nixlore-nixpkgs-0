From: "Andre (Kay)" <kaayzouee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: make reproducible
Date: Thu, 29 Oct 2026 09:04:25 +0000
Message-ID: <580430.patch.35e623d4db62@nixpkgs.nixlore.dev>
In-Reply-To: <580430@nixpkgs.nixlore.dev>
References: <580430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580430/commits/35e623d4db62d3084d7db26072d714654eea5e4c
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...0005-Reproducible-archive-timestamps.patch |  10 ++
 .../0006-Reproducible-PyGhidra-sdist.patch    |  53 ++++++++
 pkgs/by-name/gh/ghidra/antlr-reproducible.nix | 120 ++++++++++++++++++
 pkgs/by-name/gh/ghidra/deps.json              |   4 -
 pkgs/by-name/gh/ghidra/package.nix            |  22 +++-
 5 files changed, 202 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/gh/ghidra/0005-Reproducible-archive-timestamps.patch
 create mode 100644 pkgs/by-name/gh/ghidra/0006-Reproducible-PyGhidra-sdist.patch
 create mode 100644 pkgs/by-name/gh/ghidra/antlr-reproducible.nix

diff --git a/pkgs/by-name/gh/ghidra/0005-Reproducible-archive-timestamps.patch b/pkgs/by-name/gh/ghidra/0005-Reproducible-archive-timestamps.patch
new file mode 100644
index 000000000000..abb5e44c683b
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra/0005-Reproducible-archive-timestamps.patch
@@ -0,0 +1,10 @@
+diff --git a/build.gradle b/build.gradle
+--- a/build.gradle
++++ b/build.gradle
+@@ -80,5 +80,5 @@ allprojects {
+ allprojects {
+ 	tasks.withType(AbstractArchiveTask).configureEach {
+-		preserveFileTimestamps = true
++		preserveFileTimestamps = false
+ 	}
+ }
diff --git a/pkgs/by-name/gh/ghidra/0006-Reproducible-PyGhidra-sdist.patch b/pkgs/by-name/gh/ghidra/0006-Reproducible-PyGhidra-sdist.patch
new file mode 100644
index 000000000000..abbbd43eec0f
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra/0006-Reproducible-PyGhidra-sdist.patch
@@ -0,0 +1,53 @@
+diff --git a/gradle/hasPythonPackage.gradle b/gradle/hasPythonPackage.gradle
+--- a/gradle/hasPythonPackage.gradle
++++ b/gradle/hasPythonPackage.gradle
+@@ -71,2 +71,49 @@ task buildPyPackage {
+ 	}
++	doLast {
++		def epoch = System.getenv("SOURCE_DATE_EPOCH")
++		if (!epoch) throw new GradleException("SOURCE_DATE_EPOCH is not set")
++
++		def runTar = { args ->
++			def output = providers.exec {
++				commandLine(["tar"] + args)
++				ignoreExitValue = true
++			}
++			if (output.result.get().exitValue != 0) {
++				throw new GradleException("tar failed: " + output.standardError.asText.get().strip())
++			}
++		}
++
++		fileTree("build/pypkg/dist").matching {
++			include "*.tar.gz"
++		}.files.each { archive ->
++			def workDir = file("$buildDir/pypkg/reproducible-${archive.name}")
++			delete(workDir)
++			mkdir(workDir)
++			runTar(["-xzf", archive.absolutePath, "-C", workDir.absolutePath])
++
++			def entries = workDir.listFiles()
++			if (entries.size() != 1 || !entries[0].isDirectory()) {
++				throw new GradleException("Expected one top-level directory in ${archive.name}")
++			}
++
++			def normalized = file("$buildDir/pypkg/${archive.name}.normalized")
++			runTar([
++				"-I", "gzip -n", "-cf", normalized.absolutePath,
++				"--sort=name",
++				"--mtime=@${epoch}",
++				"--owner=0",
++				"--group=0",
++				"--numeric-owner",
++				"-C", workDir.absolutePath,
++				entries[0].name
++			])
++
++			java.nio.file.Files.move(
++				normalized.toPath(),
++				archive.toPath(),
++				java.nio.file.StandardCopyOption.REPLACE_EXISTING
++			)
++			delete(workDir)
++		}
++	}
+ }
diff --git a/pkgs/by-name/gh/ghidra/antlr-reproducible.nix b/pkgs/by-name/gh/ghidra/antlr-reproducible.nix
new file mode 100644
index 000000000000..d2ffd5f7b36c
--- /dev/null
+++ b/pkgs/by-name/gh/ghidra/antlr-reproducible.nix
@@ -0,0 +1,120 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  openjdk,
+}:
+
+let
+  antlrJar = fetchurl {
+    url = "https://repo1.maven.org/maven2/org/antlr/antlr/3.5.2/antlr-3.5.2.jar";
+    hash = "sha256-WsNsKs+woPPTfa/iC1tXDyZD4tAAxkjURQPCc4vmQ98=";
+  };
+
+  antlrSources = fetchurl {
+    url = "https://repo1.maven.org/maven2/org/antlr/antlr/3.5.2/antlr-3.5.2-sources.jar";
+    hash = "sha256-4o3u9At0BAH31wdd4k/5VFG916m6zj6YoTib/YoVTTQ=";
+  };
+
+  antlrRuntime = fetchurl {
+    url = "https://repo1.maven.org/maven2/org/antlr/antlr-runtime/3.5.2/antlr-runtime-3.5.2.jar";
+    hash = "sha256-zj/I7LEPOemjzdy7LONQ0nLZzT0LHhjm/nPDuTichzQ=";
+  };
+
+  st4 = fetchurl {
+    url = "https://repo1.maven.org/maven2/org/antlr/ST4/4.0.8/ST4-4.0.8.jar";
+    hash = "sha256-WMqrxAyfdLC1mT/YaOD2SlDAdZCU5qJRqq+tmO38ejs=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "antlr-3.5.2-reproducible";
+  version = "3.5.2";
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    openjdk
+  ];
+
+  # ANTLR 3.5.2 embeds timestamps and iterates unordered sets in code generation.
+  # Patch only the three affected classes; keep the rest of the JAR upstream.
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p source classes
+
+    (
+      cd source
+      ${openjdk}/bin/jar xf ${antlrSources}
+    )
+
+    substituteInPlace source/org/antlr/Tool.java \
+      --replace-fail \
+      '        return new StringBuffer().append(sy).append("-").append(sm).append("-").append(sd).append(" ").append(sh).append(":").append(smin).append(":").append(ssec).toString();' \
+      '        return "1980-01-01 00:00:00";'
+
+    substituteInPlace source/org/antlr/tool/CompositeGrammar.java \
+      --replace-fail \
+      'Set<Rule> rules = new HashSet<Rule>();' \
+      'Set<Rule> rules = new java.util.LinkedHashSet<Rule>();'
+
+    substituteInPlace source/org/antlr/grammar/v3/DefineGrammarItemsWalker.java \
+      --replace-fail \
+      'currentRewriteRule.rewriteRefsDeep = new HashSet<GrammarAST>();' \
+      'currentRewriteRule.rewriteRefsDeep = new java.util.LinkedHashSet<GrammarAST>();' \
+      --replace-fail \
+      'currentRewriteBlock.rewriteRefsShallow = new HashSet<GrammarAST>();' \
+      'currentRewriteBlock.rewriteRefsShallow = new java.util.LinkedHashSet<GrammarAST>();' \
+      --replace-fail \
+      'currentRewriteBlock.rewriteRefsDeep = new HashSet<GrammarAST>();' \
+      'currentRewriteBlock.rewriteRefsDeep = new java.util.LinkedHashSet<GrammarAST>();'
+
+    ${openjdk}/bin/javac \
+      --release 8 \
+      -cp "${antlrJar}:${antlrRuntime}:${st4}" \
+      -d classes \
+      source/org/antlr/Tool.java \
+      source/org/antlr/tool/CompositeGrammar.java \
+      source/org/antlr/grammar/v3/DefineGrammarItemsWalker.java
+
+    install -m 0644 ${antlrJar} antlr-3.5.2.jar
+
+    for cls in \
+      org/antlr/Tool.class \
+      org/antlr/tool/CompositeGrammar.class \
+      org/antlr/grammar/v3/DefineGrammarItemsWalker.class; do
+      ${openjdk}/bin/jar \
+        --update \
+        --file antlr-3.5.2.jar \
+        --date 1980-01-01T00:00:02Z \
+        -C classes "$cls"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 antlr-3.5.2.jar "$out/share/java/antlr-3.5.2.jar"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    mkdir check
+    (
+      cd check
+      printf '%s\n' 'grammar T;' "r : 'a' ;" > T.g
+      ${openjdk}/bin/java \
+        -cp "$out/share/java/antlr-3.5.2.jar:${antlrRuntime}:${st4}" \
+        org.antlr.Tool T.g
+      grep -q '1980-01-01 00:00:00' TParser.java
+    )
+
+    runHook postInstallCheck
+  '';
+}
diff --git a/pkgs/by-name/gh/ghidra/deps.json b/pkgs/by-name/gh/ghidra/deps.json
index b42b94b6e67c..37fcdb3ee527 100644
--- a/pkgs/by-name/gh/ghidra/deps.json
+++ b/pkgs/by-name/gh/ghidra/deps.json
@@ -541,10 +541,6 @@
    "jar": "sha256-zj/I7LEPOemjzdy7LONQ0nLZzT0LHhjm/nPDuTichzQ=",
    "pom": "sha256-RqnCIAu4sSvXEkqnpQl/9JCZkIMpyFGgTLIFFCCqfyU="
   },
-  "org/antlr#antlr/3.5.2": {
-   "jar": "sha256-WsNsKs+woPPTfa/iC1tXDyZD4tAAxkjURQPCc4vmQ98=",
-   "pom": "sha256-Bl5egGYv64WHldPAH3cUJHvdMZRZcF7hOxpLGWj6IuQ="
-  },
   "org/apache#apache/13": {
    "pom": "sha256-/1E9sDYf1BI3vvR4SWi8FarkeNTsCpSW+BEHLMrzhB0="
   },
diff --git a/pkgs/by-name/gh/ghidra/package.nix b/pkgs/by-name/gh/ghidra/package.nix
index 0b3842acff1a..fba28d1608ff 100644
--- a/pkgs/by-name/gh/ghidra/package.nix
+++ b/pkgs/by-name/gh/ghidra/package.nix
@@ -22,6 +22,7 @@
 let
   gradle = gradle_9;
   openjdk = openjdk25;
+  antlrReproducible = callPackage ./antlr-reproducible.nix { inherit openjdk; };
   pkg_path = "$out/lib/ghidra";
   pname = "ghidra";
   version = "12.2";
@@ -33,17 +34,19 @@ let
     owner = "NationalSecurityAgency";
     repo = "Ghidra";
     rev = "Ghidra_${version}_build";
-    hash = "sha256-cShsTAyn96ChXr776ViQ8ij7ddx53F/YXuu4XVdbHW4=";
+    hash = "sha256-MDoae4arsR6CxE8h1k5tEFiSmQo8D/nOU80X/HxKGtw=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
+      commitDate=$(git log -1 --pretty=%ct)
       git rev-parse HEAD > $out/COMMIT
+      printf '%s\n' "$commitDate" > $out/SOURCE_DATE_EPOCH
       # Git commit date, e.g. 2026-Sep-11
-      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y-%b-%d" > $out/COMMIT_DATE
+      date -u -d "@$commitDate" "+%Y-%b-%d" > $out/COMMIT_DATE
       # Git commit date, e.g. 20260911
-      date -u -d "@$(git log -1 --pretty=%ct)" "+%Y%m%d" > $out/COMMIT_DATE_SHORT
+      date -u -d "@$commitDate" "+%Y%m%d" > $out/COMMIT_DATE_SHORT
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
@@ -60,6 +63,12 @@ let
 
     # Remove timestamps from generated JavaHelp files
     ./0004-Remove-help-timestamps.patch
+
+    # Normalize archive timestamps
+    ./0005-Reproducible-archive-timestamps.patch
+
+    # Normalize PyGhidra source archives
+    ./0006-Reproducible-PyGhidra-sdist.patch
   ];
 
   postPatch = ''
@@ -79,6 +88,12 @@ let
       }
     }
     HERE
+
+    # Use the reproducible ANTLR tool JAR.
+    substituteInPlace Ghidra/Framework/SoftwareModeling/build.gradle \
+      --replace-fail \
+      'antlr "org.antlr:antlr:3.5.2"' \
+      "antlr files('${antlrReproducible}/share/java/antlr-3.5.2.jar')"
   '';
 
 in
@@ -158,6 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preBuild = ''
+    export SOURCE_DATE_EPOCH="$(cat SOURCE_DATE_EPOCH)"
     export LANG=C.UTF-8
     export LC_ALL=C.UTF-8
     export JAVA_TOOL_OPTIONS="-Duser.home=$NIX_BUILD_TOP/home"
