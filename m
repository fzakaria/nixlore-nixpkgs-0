From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] windows.sdk: move throw behind meta.license check
Date: Mon, 25 Aug 2025 18:26:46 +0000
Message-ID: <436840.patch.b9509c28270a@nixpkgs.nixlore.dev>
In-Reply-To: <436840@nixpkgs.nixlore.dev>
References: <436840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436840/commits/b9509c28270ae8374587b8cfb736a8b47f37810b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/msvcSdk/default.nix | 194 ++++++++++---------
 1 file changed, 98 insertions(+), 96 deletions(-)

diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
index 17e0cce656a6..f57d2bf90de9 100644
--- a/pkgs/os-specific/windows/msvcSdk/default.nix
+++ b/pkgs/os-specific/windows/msvcSdk/default.nix
@@ -24,102 +24,104 @@ let
     else
       throw "Unsupported system";
 in
-if !config.microsoftVisualStudioLicenseAccepted then
-  throw ''
-    Microsoft Software License Terms are not accepted with config.microsoftVisualStudioLicenseAccepted.
-    Please read https://visualstudio.microsoft.com/license-terms/mt644918/ and if you agree, change your
-    config to indicate so.
-  ''
-else
-  stdenvNoCC.mkDerivation (finalAttrs: {
-    inherit version;
-    pname = "msvc-sdk";
-    dontUnpack = true;
-
-    strictDeps = true;
-    nativeBuildInputs = [ xwin ];
-
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = hashes.${arch};
-
-    __structuredAttrs = true;
-    xwinArgs = [
-      "--accept-license"
-      "--cache-dir=xwin-out"
-      "--manifest=${./manifest.json}"
-      "--arch=${arch}"
-      "splat"
-      "--preserve-ms-arch-notation"
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-
-      xwin "''${xwinArgs[@]}"
-      mkdir "$out"
-      mv xwin-out/splat/* "$out"
-
-      runHook postBuild
-    '';
-
-    dontFixup = true;
-    dontInstall = true;
-
-    passthru = {
-      updateScript = ./update.nu;
-      tests = {
-        hello-world = testers.runCommand {
-          name = "hello-msvc";
-
-          nativeBuildInputs = [
-            llvmPackages.clang-unwrapped
-            llvmPackages.bintools-unwrapped
-          ];
-
-          script = ''
-            set -euo pipefail
-
-            cat > hello.c <<- EOF
-            #include <stdio.h>
-
-            int main(int argc, char* argv[]) {
-                printf("Hello world!\n");
-                return 0;
-            }
-            EOF
-
-            clang-cl --target=x86_64-pc-windows-msvc -fuse-ld=lld \
-                /vctoolsdir ${finalAttrs.finalPackage}/crt \
-                /winsdkdir ${finalAttrs.finalPackage}/sdk \
-                ./hello.c -v
-
-            if test ! -f hello.exe; then
-              echo "hello.exe not found!"
-              exit 1
-            else
-              touch $out
-            fi
-          '';
-        };
+stdenvNoCC.mkDerivation (finalAttrs: {
+  inherit version;
+  pname = "msvc-sdk";
+  dontUnpack = true;
+
+  strictDeps = true;
+  nativeBuildInputs = [ xwin ];
+
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash =
+    if !config.microsoftVisualStudioLicenseAccepted then
+      throw ''
+        Microsoft Software License Terms are not accepted with config.microsoftVisualStudioLicenseAccepted.
+        Please read https://visualstudio.microsoft.com/license-terms/mt644918/ and if you agree, change your
+        config to indicate so.
+      ''
+    else
+      hashes.${arch};
+
+  __structuredAttrs = true;
+  xwinArgs = [
+    "--accept-license"
+    "--cache-dir=xwin-out"
+    "--manifest=${./manifest.json}"
+    "--arch=${arch}"
+    "splat"
+    "--preserve-ms-arch-notation"
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    xwin "''${xwinArgs[@]}"
+    mkdir "$out"
+    mv xwin-out/splat/* "$out"
+
+    runHook postBuild
+  '';
+
+  dontFixup = true;
+  dontInstall = true;
+
+  passthru = {
+    updateScript = ./update.nu;
+    tests = {
+      hello-world = testers.runCommand {
+        name = "hello-msvc";
+
+        nativeBuildInputs = [
+          llvmPackages.clang-unwrapped
+          llvmPackages.bintools-unwrapped
+        ];
+
+        script = ''
+          set -euo pipefail
+
+          cat > hello.c <<- EOF
+          #include <stdio.h>
+
+          int main(int argc, char* argv[]) {
+              printf("Hello world!\n");
+              return 0;
+          }
+          EOF
+
+          clang-cl --target=x86_64-pc-windows-msvc -fuse-ld=lld \
+              /vctoolsdir ${finalAttrs.finalPackage}/crt \
+              /winsdkdir ${finalAttrs.finalPackage}/sdk \
+              ./hello.c -v
+
+          if test ! -f hello.exe; then
+            echo "hello.exe not found!"
+            exit 1
+          else
+            touch $out
+          fi
+        '';
       };
     };
-
-    meta = {
-      description = "MSVC SDK and Windows CRT for cross compiling";
-      homepage = "https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/";
-      maintainers = [ lib.maintainers.RossSmyth ];
-      license = {
-        deprecated = false;
-        fullName = "Microsoft Software License Terms";
-        shortName = "msvc";
-        spdxId = "unknown";
-        url = "https://www.visualstudio.com/license-terms/mt644918/";
-      };
-      platforms = lib.platforms.all;
-      # The arm32 manifest is missing critical pieces.
-      broken = stdenvNoCC.hostPlatform.isAarch32;
-      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-      teams = [ lib.teams.windows ];
+  };
+
+  meta = {
+    description = "MSVC SDK and Windows CRT for cross compiling";
+    homepage = "https://developer.microsoft.com/en-us/windows/downloads/windows-sdk/";
+    maintainers = [ lib.maintainers.RossSmyth ];
+    license = {
+      deprecated = false;
+      fullName = "Microsoft Software License Terms";
+      shortName = "msvc";
+      spdxId = "unknown";
+      free = false;
+      url = "https://www.visualstudio.com/license-terms/mt644918/";
     };
-  })
+    platforms = lib.platforms.all;
+    # The arm32 manifest is missing critical pieces.
+    broken = stdenvNoCC.hostPlatform.isAarch32;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    teams = [ lib.teams.windows ];
+  };
+})
