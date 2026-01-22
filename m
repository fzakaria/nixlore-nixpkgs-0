From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin-lsp: init at 261.13587.0
Date: Thu, 22 Jan 2026 23:06:24 +0000
Message-ID: <482845.patch.fa96183c01d9@nixpkgs.nixlore.dev>
In-Reply-To: <482845@nixpkgs.nixlore.dev>
References: <482845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482845/commits/fa96183c01d97ba1a270eacc89621125f24dfbdc
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotlin-lsp/no-chmod.diff | 12 ++++
 pkgs/by-name/ko/kotlin-lsp/package.nix   | 83 ++++++++++++++++++++++++
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotlin-lsp/no-chmod.diff
 create mode 100644 pkgs/by-name/ko/kotlin-lsp/package.nix

diff --git a/pkgs/by-name/ko/kotlin-lsp/no-chmod.diff b/pkgs/by-name/ko/kotlin-lsp/no-chmod.diff
new file mode 100644
index 000000000000..64822a9c3249
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin-lsp/no-chmod.diff
@@ -0,0 +1,12 @@
+diff --git a/kotlin-lsp.sh b/kotlin-lsp.sh
+index c08d876..9f79758 100644
+--- a/kotlin-lsp.sh
++++ b/kotlin-lsp.sh
+@@ -21,7 +21,6 @@ else
+ fi
+ 
+ if [ -d "$LOCAL_JRE_PATH" ] && [ -f "$LOCAL_JRE_PATH/bin/java" ]; then
+-    chmod +x "$LOCAL_JRE_PATH/bin/java"
+     JAVA_BIN="$LOCAL_JRE_PATH/bin/java"
+ else
+     echo >&2 -e "'java' was not found at $LOCAL_JRE_PATH, installation corrupted"
diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
new file mode 100644
index 000000000000..cf23254443e2
--- /dev/null
+++ b/pkgs/by-name/ko/kotlin-lsp/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  autoPatchelfHook,
+  zlib,
+  testers,
+}:
+
+let
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  platform = selectSystem {
+    "x86_64-linux" = "linux-x64";
+    "aarch64-linux" = "linux-aarch64";
+    "x86_64-darwin" = "mac-x64";
+    "aarch64-darwin" = "mac-aarch64";
+  };
+
+  hash = selectSystem {
+    "x86_64-linux" = "sha256-EweSqy30NJuxvlJup78O+e+JOkzvUdb6DshqAy1j9jE=";
+    "aarch64-linux" = "sha256-MhHEYHBctaDH9JVkN/guDCG1if9Bip1aP3n+JkvHCvA=";
+  };
+in
+
+stdenv.mkDerivation (finalAttrs: rec {
+  pname = "kotlin-lsp";
+  version = "261.13587.0";
+
+  src = fetchzip {
+    url = "https://download-cdn.jetbrains.com/kotlin-lsp/${version}/kotlin-lsp-${version}-${platform}.zip";
+    inherit hash;
+    stripRoot = false; # fix for "error: zip file must contain a single file or directory"
+  };
+
+  patches = [
+    ./no-chmod.diff
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    zlib
+    stdenv.cc.cc.lib # for libgcc_s
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    chmod +x ./kotlin-lsp.sh
+    chmod +x ./jre/bin/java
+
+    # kotlin-lsp is headless so we can reduce the auto-patchelf dependencies
+    rm ./jre/lib/lib{awt_{wl,x}awt,jawt,fontmanager,jsound,{wl,}splashscreen}*
+
+    # retain original directory structure to reduce necessary patching
+    mkdir -p $out/opt/kotlin-lsp $out/bin
+    cp -r ./* $out/opt/kotlin-lsp
+    ln -s "$out/opt/kotlin-lsp/kotlin-lsp.sh" "$out/bin/kotlin-lsp"
+  '';
+
+  passthru.tests.help = testers.testVersion {
+    # not checking the version but this checks the JVM classpath and statically (i.e. at import time) loaded native libraries
+    package = finalAttrs.finalPackage;
+    command = "${finalAttrs.meta.mainProgram} --help";
+    version = "Usage: ${finalAttrs.meta.mainProgram}";
+  };
+
+  meta = {
+    description = "Official Kotlin language server based on IntelliJ IDEA and the IntelliJ IDEA Kotlin Plugin.";
+    homepage = "https://github.com/Kotlin/kotlin-lsp";
+    changelog = "https://github.com/Kotlin/kotlin-lsp/releases";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ axka ];
+    platforms = lib.platforms.linux; # macOS people, feel free to expand this!
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    mainProgram = "kotlin-lsp";
+  };
+})
