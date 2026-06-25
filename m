From: =?utf-8?q?Daniels_=C5=A0atcs?= <dev@dshatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kotlin-cli: init at 0.11.1
Date: Thu, 25 Jun 2026 06:52:48 +0000
Message-ID: <535157.patch.2b35ffed0abc@nixpkgs.nixlore.dev>
In-Reply-To: <535157@nixpkgs.nixlore.dev>
References: <535157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535157/commits/2b35ffed0abc52ed38c8f8296b238dca2f242d4a
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-cli/package.nix | 62 ++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotlin-cli/package.nix

diff --git a/pkgs/by-name/ko/kotlin-cli/package.nix b/pkgs/by-name/ko/kotlin-cli/package.nix
new file mode 100644
index 000000000000..02ca48c9c907
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin-cli/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  jre,
+  makeWrapper,
+  nix-update-script,
+  jdk25,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kotlin-cli";
+  version = "0.11.1";
+
+  src = fetchurl {
+    url = "https://packages.jetbrains.team/maven/p/amper/amper/org/jetbrains/kotlin/kotlin-cli/${finalAttrs.version}/kotlin-cli-${finalAttrs.version}-dist.tgz";
+    hash = "sha256-De0qQ09r8ZOyTiptVsO6RD9CMnIRVaZaqoNyeJQSES8=";
+  };
+  sourceRoot = ".";
+  dontBuild = true;
+  nativeBuildInputs = [ makeWrapper ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    mkdir -p $out/share/kotlin-cli
+    cp -r * $out/share/kotlin-cli/
+
+    mkdir -p $out/bin
+    chmod +x $out/share/kotlin-cli/bin/launcher.sh
+
+    # Override amper runtime JVM.
+    sed -i 's|^[[:space:]]*jre_url=.*|  jre_url=""|' $out/share/kotlin-cli/bin/launcher.sh
+    sed -i 's|^[[:space:]]*jre_target_dir=.*|  jre_target_dir="${jdk25}"|' $out/share/kotlin-cli/bin/launcher.sh
+
+    # Create the missing .flag file to satisfy the runtime check
+    touch $out/share/kotlin-cli/.flag
+
+    # Override kotlin toolchain launcher JVM.
+    makeWrapper $out/share/kotlin-cli/bin/launcher.sh $out/bin/kotlin \
+      --set KOTLIN_CLI_JAVA_HOME "${jdk25.home}"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url=https://github.com/JetBrains/kotlin-toolchain"
+    ];
+  };
+
+  meta = {
+    description = "Kotlin Toolchain CLI";
+    homepage = "https://github.com/JetBrains/kotlin-toolchain";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.dshatz ];
+    platforms = jre.meta.platforms;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    mainProgram = "kotlin";
+  };
+})
