From: "Alexander Rundberg" <alex@theshis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kotlin-lsp: init at 271.3588.0
Date: Fri, 13 Nov 2026 15:37:42 +0000
Message-ID: <587729.patch.65533d664707@nixpkgs.nixlore.dev>
In-Reply-To: <587729@nixpkgs.nixlore.dev>
References: <587729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587729/commits/65533d664707793f2a27d0d66131b32c7453c02d
X-GitHub-Login: terminalnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ko/kotlin-lsp/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotlin-lsp/package.nix

diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
new file mode 100644
index 000000000000..caabaa01c18a
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin-lsp/package.nix
@@ -0,0 +1,69 @@
+{
+  autoPatchelfHook,
+  fetchzip,
+  jetbrains,
+  lib,
+  makeWrapper,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kotlin-lsp";
+  version = "271.3588.0";
+  src = fetchzip {
+    url = "https://download.jetbrains.com/language-server/kotlin-server/${finalAttrs.version}/kotlin-server-${finalAttrs.version}.tar.gz";
+    hash = "sha256-TzJu1YaT1n7FUqX572ykGwkR2DYJxUgkHucKdgOurMU=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url"
+      "https://github.com/Kotlin/kotlin-lsp"
+      "--version-regex"
+      "kotlin-lsp/v(.*)"
+    ];
+  };
+
+  dontBuild = true;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/kotlin-lsp
+    cp -r bin lib modules plugins product-info.json $out/lib/kotlin-lsp/
+    ln -s ${jetbrains.jdk}/lib/openjdk $out/lib/kotlin-lsp/jbr
+    makeWrapper $out/lib/kotlin-lsp/bin/intellij-server $out/bin/kotlin-lsp
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Official Language Server for Kotlin by JetBrains";
+    longDescription = ''
+      Language Server Protocol implementation for Kotlin, based on IntelliJ IDEA.
+    '';
+    maintainers = with lib.maintainers; [ terminalnode ];
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.asl20;
+    sourceProvenance = [
+      lib.sourceTypes.binaryNativeCode
+      lib.sourceTypes.binaryBytecode
+    ];
+    homepage = "https://github.com/Kotlin/kotlin-lsp";
+    mainProgram = "kotlin-lsp";
+  };
+})
