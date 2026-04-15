From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jfrconv: init at 4.6
Date: Wed, 15 Apr 2026 10:48:05 +0000
Message-ID: <510258.patch.fb0e434cb483@nixpkgs.nixlore.dev>
In-Reply-To: <510258@nixpkgs.nixlore.dev>
References: <510258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510258/commits/fb0e434cb4833d386ded7d761bebe9dff01b40d2
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jfrconv/package.nix | 56 +++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/jf/jfrconv/package.nix

diff --git a/pkgs/by-name/jf/jfrconv/package.nix b/pkgs/by-name/jf/jfrconv/package.nix
new file mode 100644
index 000000000000..f7de2eeede68
--- /dev/null
+++ b/pkgs/by-name/jf/jfrconv/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  jre_headless,
+  makeBinaryWrapper,
+  maven,
+  nix-update-script,
+}:
+
+maven.buildMavenPackage (finalAttrs: {
+  pname = "jfrconv";
+  version = "4.6";
+
+  src = fetchFromGitHub {
+    owner = "async-profiler";
+    repo = "async-profiler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gD/VSX65RDs4dqTM0daKUYy7UbNX0DYrPz2N32Nf8Nc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  mvnHash = "sha256-tFXv+ILgOI7YDzOhb2Br5MehrlD0Om1HVmWKxgSkhRA=";
+  mvnParameters = lib.escapeShellArgs [
+    "--file=pom-converter.xml"
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/jfrconv
+    install -Dm644 target/jfr-converter-${finalAttrs.version}.jar $out/share/jfrconv/jfr-converter.jar
+
+    makeWrapper ${jre_headless}/bin/java $out/bin/jfrconv \
+      --add-flags "-jar $out/share/jfrconv/jfr-converter.jar"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility to convert between different JVM profile output formats";
+    homepage = "https://github.com/async-profiler/async-profiler/blob/master/docs/ConverterUsage.md";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
+    inherit (jre_headless.meta) platforms;
+  };
+})
