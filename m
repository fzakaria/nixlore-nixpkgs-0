From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold-unwrapped: fix darwin install phase and tests
Date: Fri, 06 Nov 2026 23:35:47 +0000
Message-ID: <584202.patch.e34d87003680@nixpkgs.nixlore.dev>
In-Reply-To: <584202@nixpkgs.nixlore.dev>
References: <584202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584202/commits/e34d87003680b20f30d02574a545ea2fe4cf9645
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 103 ++++++++++-----------
 1 file changed, 50 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 87eeea027ca4..476c67f2e6ee 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -42,8 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     ln -s $out/bin/{,ld.}mold
 
-    mkdir -p $out/lib/mold
-    mv $out/lib/mold-wrapper.so $out/lib/mold
+    ${lib.optionalString stdenv.targetPlatform.isLinux ''
+      mkdir -p $out/lib/mold
+      mv $out/lib/mold-wrapper.so $out/lib/mold
+    ''}
 
     installManPage docs/mold.1
     ln -s $out/share/man/man1/{,ld.}mold.1.gz
@@ -54,11 +56,55 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { };
-    tests =
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux (
       let
         emulator = stdenv.hostPlatform.emulator buildPackages;
+        helloTest =
+          name: helloMold:
+          let
+            command = "$READELF -p .comment ${lib.getExe helloMold}";
+          in
+          runCommandCC "mold-${name}-test" { passthru = { inherit helloMold; }; } ''
+            echo "Testing running the 'hello' binary which should be linked with 'mold'" >&2
+            ${emulator} ${lib.getExe helloMold}
+
+            echo "Checking for mold in the '.comment' section" >&2
+            if output=$(${command} 2>&1); then
+              if grep -Fw -- "mold" - <<< "$output"; then
+                touch $out
+              else
+                echo "No mention of 'mold' detected in the '.comment' section" >&2
+                echo "The command was:" >&2
+                echo "${command}" >&2
+                echo "The output was:" >&2
+                echo "$output" >&2
+                exit 1
+              fi
+            else
+              echo -n "${command}" >&2
+              echo " returned a non-zero exit code." >&2
+              echo "$output" >&2
+              exit 1
+            fi
+          '';
       in
       {
+        adapter-gcc = helloTest "adapter-gcc" (
+          hello.override (old: {
+            stdenv = useMoldLinker gccStdenv;
+          })
+        );
+        adapter-llvm = helloTest "adapter-llvm" (
+          hello.override (old: {
+            stdenv = useMoldLinker clangStdenv;
+          })
+        );
+        wrapped = helloTest "wrapped" (
+          hello.overrideAttrs (previousAttrs: {
+            nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ mold ];
+            env.NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+          })
+        );
         run = runCommand "mold-run-test" { } ''
           ${emulator} ${lib.getExe mold-unwrapped} -run true
           if [[ "$?" == 0 ]]; then
@@ -66,56 +112,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           fi
         '';
       }
-      // lib.optionalAttrs stdenv.hostPlatform.isLinux (
-        let
-          helloTest =
-            name: helloMold:
-            let
-              command = "$READELF -p .comment ${lib.getExe helloMold}";
-            in
-            runCommandCC "mold-${name}-test" { passthru = { inherit helloMold; }; } ''
-              echo "Testing running the 'hello' binary which should be linked with 'mold'" >&2
-              ${emulator} ${lib.getExe helloMold}
-
-              echo "Checking for mold in the '.comment' section" >&2
-              if output=$(${command} 2>&1); then
-                if grep -Fw -- "mold" - <<< "$output"; then
-                  touch $out
-                else
-                  echo "No mention of 'mold' detected in the '.comment' section" >&2
-                  echo "The command was:" >&2
-                  echo "${command}" >&2
-                  echo "The output was:" >&2
-                  echo "$output" >&2
-                  exit 1
-                fi
-              else
-                echo -n "${command}" >&2
-                echo " returned a non-zero exit code." >&2
-                echo "$output" >&2
-                exit 1
-              fi
-            '';
-        in
-        {
-          adapter-gcc = helloTest "adapter-gcc" (
-            hello.override (old: {
-              stdenv = useMoldLinker gccStdenv;
-            })
-          );
-          adapter-llvm = helloTest "adapter-llvm" (
-            hello.override (old: {
-              stdenv = useMoldLinker clangStdenv;
-            })
-          );
-          wrapped = helloTest "wrapped" (
-            hello.overrideAttrs (previousAttrs: {
-              nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ mold ];
-              env.NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
-            })
-          );
-        }
-      );
+    );
   };
 
   meta = {
