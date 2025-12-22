From: "Henrique Oliveira" <ho.henrique@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jelu: init at 0.84.2
Date: Mon, 22 Dec 2025 12:55:09 +0000
Message-ID: <473285.patch.c267e1150578@nixpkgs.nixlore.dev>
In-Reply-To: <473285@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285/commits/c267e11505783bdb1e801860a8630c4ddc2cfdaa
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jelu/package.nix | 76 ++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/je/jelu/package.nix

diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
new file mode 100644
index 000000000000..4832638a8a36
--- /dev/null
+++ b/pkgs/by-name/je/jelu/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  jre_minimal,
+  nixosTests,
+}:
+let
+  jre = jre_minimal.override {
+    modules = [
+      "java.base"
+      "java.compiler"
+      "java.desktop"
+      "java.instrument"
+      "java.logging"
+      "java.management"
+      "java.naming"
+      "java.net.http"
+      "java.prefs"
+      "java.scripting"
+      "java.security.jgss"
+      "java.sql"
+      "java.sql.rowset"
+      "java.transaction.xa"
+      "java.xml"
+      "jdk.charsets"
+      "jdk.crypto.ec"
+      "jdk.localedata"
+      "jdk.management"
+      "jdk.unsupported"
+    ];
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jelu";
+  version = "0.84.2";
+  strictDeps = true;
+  __structuredAttrs = true;
+  src = fetchurl {
+    url = "https://github.com/bayang/jelu/releases/download/v${finalAttrs.version}/jelu-${finalAttrs.version}.jar";
+    hash = "sha256-0UWCNqggozVruXTpQ1/gu244RQhVCmYjPc2zb1bJZGk=";
+  };
+  dontUnpack = true;
+  nativeBuildInputs = [ makeWrapper ];
+  # TODO: Build from source using buildGradleApplication once Gradle build support
+  # is more mature. Currently using pre-built JAR due to complex build process
+  # combining Java (Gradle) and Node.js (for the web UI).
+  installPhase = ''
+    runHook preInstall
+    install -Dm444 $src $out/share/jelu/jelu.jar
+    makeWrapper ${lib.getExe jre} $out/bin/jelu \
+      --add-flags "-jar $out/share/jelu/jelu.jar" \
+      --set JAVA_HOME ${jre}
+    runHook postInstall
+  '';
+  passthru.tests = {
+    inherit (nixosTests) jelu;
+  };
+  meta = {
+    description = "Self hosted read and to-read list book tracker";
+    longDescription = ''
+      Jelu is a self-hosted book tracking application that allows you to track
+      what you have read, what you are reading, and what you want to read.
+      It provides an alternative to online services like Goodreads, giving you
+      full control over your reading data.
+    '';
+    homepage = "https://github.com/bayang/jelu";
+    changelog = "https://github.com/bayang/jelu/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ m0streng0 ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    mainProgram = "jelu";
+  };
+})
