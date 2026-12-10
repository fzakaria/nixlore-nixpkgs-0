From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parquet-cli: init at 1.18.2
Date: Thu, 10 Dec 2026 15:03:20 +0000
Message-ID: <600368.patch.1d707480b0fc@nixpkgs.nixlore.dev>
In-Reply-To: <600368@nixpkgs.nixlore.dev>
References: <600368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600368/commits/1d707480b0fc21315b35caef905db300ca09994a
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parquet-cli/package.nix | 83 +++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/pa/parquet-cli/package.nix

diff --git a/pkgs/by-name/pa/parquet-cli/package.nix b/pkgs/by-name/pa/parquet-cli/package.nix
new file mode 100644
index 000000000000..86d7fd914fb9
--- /dev/null
+++ b/pkgs/by-name/pa/parquet-cli/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  fetchFromGitHub,
+  jdk21_headless,
+  makeWrapper,
+  maven,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+maven.buildMavenPackage (finalAttrs: {
+  pname = "parquet-cli";
+  version = "1.18.2";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "parquet-java";
+    tag = "apache-parquet-${finalAttrs.version}";
+    hash = "sha256-LVfR6F4z3aaQlG+MnChEkDoLmPBjz9m8540OCgPKt/s=";
+  };
+
+  # Hadoop 3.3.0 is incompatible with newer JDKs due to HADOOP-19212
+  mvnJdk = jdk21_headless;
+  mvnHash = "sha256-1ar7dFQpppr97ahLO4Fl0h+/t5Qii4OMiTwxKLIJHN4=";
+  mvnParameters = lib.escapeShellArgs [
+    "-f"
+    "parquet-cli/pom.xml"
+    "-Plocal"
+    "-Dmaven.buildNumber.skip=true"
+    "-Dcyclonedx.skip=true"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 "parquet-cli/target/parquet-cli-${finalAttrs.version}-runtime.jar" \
+      -t "$out/share/parquet-cli"
+
+    makeWrapper "${lib.getExe jdk21_headless}" "$out/bin/parquet" \
+      --add-flags "-jar $out/share/parquet-cli/parquet-cli-${finalAttrs.version}-runtime.jar"
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/parquet" schema parquet-avro/src/test/avro/stringBehavior.avsc | grep -q '"name" : "StringBehaviorTest"'
+    "$out/bin/parquet" schema parquet-avro/src/test/resources/strings-2.parquet | grep -q '"name" : "mystring"'
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex=^apache-parquet-(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
+  meta = {
+    description = "Apache Parquet command-line tools and utilities";
+    homepage = "https://parquet.apache.org/";
+    changelog = "https://github.com/apache/parquet-java/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+      binaryNativeCode
+    ];
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "parquet";
+  };
+})
