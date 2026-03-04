From: "Tomer Aberbach" <tomer@stainless.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] palantir-java-format: init at 2.91.0
Date: Wed, 04 Mar 2026 01:29:35 +0000
Message-ID: <496426.patch.b1503d9712fc@nixpkgs.nixlore.dev>
In-Reply-To: <496426@nixpkgs.nixlore.dev>
References: <496426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496426/commits/b1503d9712fc7df7b88bae5f7a22c22e8fd83efe
X-GitHub-Login: TomerAberbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/palantir-java-format/package.nix       | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/pa/palantir-java-format/package.nix

diff --git a/pkgs/by-name/pa/palantir-java-format/package.nix b/pkgs/by-name/pa/palantir-java-format/package.nix
new file mode 100644
index 000000000000..c3367caba8a8
--- /dev/null
+++ b/pkgs/by-name/pa/palantir-java-format/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenvNoCC,
+  jre,
+  coursier,
+  makeWrapper,
+  setJavaClassPath,
+}:
+
+let
+  pname = "palantir-java-format";
+  version = "2.91.0";
+  deps = stdenvNoCC.mkDerivation {
+    name = "${pname}-deps-${version}";
+    buildCommand = ''
+      export COURSIER_CACHE=$(pwd)
+      ${coursier}/bin/cs fetch com.palantir.javaformat:palantir-java-format:${version} > deps
+      mkdir -p $out/share/java
+      cp $(< deps) $out/share/java/
+    '';
+    outputHashMode = "recursive";
+    outputHash = "sha256-qegnfU/Q7MC7EHi3pJ9f+Wse+pps8rRilvtCWbrHVWY=";
+  };
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    setJavaClassPath
+  ];
+  buildInputs = [ deps ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+      --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.api=ALL-UNNAMED" \
+      --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.file=ALL-UNNAMED" \
+      --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.parser=ALL-UNNAMED" \
+      --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.tree=ALL-UNNAMED" \
+      --add-flags "--add-exports jdk.compiler/com.sun.tools.javac.util=ALL-UNNAMED" \
+      --add-flags "-cp $CLASSPATH com.palantir.javaformat.java.Main"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/palantir-java-format --version 2>&1 | grep -q "${version}"
+  '';
+
+  meta = {
+    description = "Modern, lambda-friendly, 120 character Java formatter based on google-java-format";
+    homepage = "https://github.com/palantir/palantir-java-format";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.tomeraberbach ];
+    platforms = lib.platforms.all;
+    mainProgram = "palantir-java-format";
+  };
+}
