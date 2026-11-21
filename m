From: "pharra" <typechasing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: patchelf OpenSSL 3 libraries in vscode for Copilot SDK runtime
Date: Sat, 21 Nov 2026 05:00:27 +0000
Message-ID: <591155.patch.30f71da69052@nixpkgs.nixlore.dev>
In-Reply-To: <591155@nixpkgs.nixlore.dev>
References: <591155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591155/commits/30f71da69052031a29d9ebb74da151b13228a1bb
X-GitHub-Login: pharra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/generic.nix | 50 +++++++++++++-------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 0d4f23929221..864aa850aeac 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -180,6 +180,22 @@ stdenv.mkDerivation (
         customizedArgs = customizeFHSEnv defaultArgs;
       in
       buildFHSEnv customizedArgs;
+
+    # see https://www.npmjs.com/package/@vscode/ripgrep-universal?activeTab=code
+    targetSystem =
+      {
+        aarch64-darwin = "darwin-arm64";
+        armv7l-linux = "linux-arm";
+        aarch64-linux = "linux-arm64";
+        i686-linux = "linux-ia32";
+        loongarch64-linux = "linux-loong64";
+        powerpc64-linux = "linux-ppc64";
+        riscv64-linux = "linux-riscv64";
+        s390x-linux = "linux-s390x";
+        x86_64-linux = "linux-x64";
+      }
+      .${stdenv.hostPlatform.system}
+        or (throw "Unknown system for ripgrep-universal: ${stdenv.hostPlatform.system}");
   in
   {
     inherit
@@ -459,25 +475,9 @@ stdenv.mkDerivation (
             else
               "resources/app/node_modules";
 
-          # see https://www.npmjs.com/package/@vscode/ripgrep-universal?activeTab=code
-          ripgrepSystem =
-            {
-              aarch64-darwin = "darwin-arm64";
-              armv7l-linux = "linux-arm";
-              aarch64-linux = "linux-arm64";
-              i686-linux = "linux-ia32";
-              loongarch64-linux = "linux-loong64";
-              powerpc64-linux = "linux-ppc64";
-              riscv64-linux = "linux-riscv64";
-              s390x-linux = "linux-s390x";
-              x86_64-linux = "linux-x64";
-            }
-            .${stdenv.hostPlatform.system}
-              or (throw "Unknown system for ripgrep-universal: ${stdenv.hostPlatform.system}");
-
           ripgrepPath =
             if lib.versionAtLeast vscodeVersion "1.122.0" then
-              "@vscode/ripgrep-universal/bin/${ripgrepSystem}/rg"
+              "@vscode/ripgrep-universal/bin/${targetSystem}/rg"
             else
               "@vscode/ripgrep/bin/rg";
 
@@ -502,6 +502,22 @@ stdenv.mkDerivation (
           --add-needed ${libglvnd}/lib/libEGL.so.1 \
           $out/lib/${libraryName}/${executableName}
       ''
+      + (
+        if lib.versionAtLeast vscodeVersion "1.148.0" then
+          ''
+            patchelf \
+              --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
+              $out/lib/vscode/resources/app/node_modules.asar.unpacked/@microsoft/copilot-sdk-${targetSystem}/prebuilds/${targetSystem}/runtime.node
+          ''
+        else if lib.versionAtLeast vscodeVersion "1.146.0" then
+          ''
+            patchelf \
+              --add-needed ${lib.getLib openssl}/lib/libssl.so.3 \
+              $out/lib/vscode/resources/app/node_modules.asar.unpacked/@github/copilot-sdk-${targetSystem}/prebuilds/${targetSystem}/runtime.node
+          ''
+        else
+          ""
+      )
       # restore original vsce-sign, which has integrity checks
       + (lib.optionalString hasVsceSign ''
         cp -r ./resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign "$out/lib/vscode/resources/app/node_modules/@vscode/vsce-sign/bin/vsce-sign"
