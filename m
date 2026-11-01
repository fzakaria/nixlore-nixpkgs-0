From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold-unwrapped: fix mold-wrapper.so usage
Date: Sun, 01 Nov 2026 21:27:58 +0000
Message-ID: <581944.patch.d156802677f8@nixpkgs.nixlore.dev>
In-Reply-To: <581944@nixpkgs.nixlore.dev>
References: <581944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581944/commits/d156802677f8f05713922c694b8e138ed0a5bfe4
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adds a test for `mold -run` and installs missing manpages.
---
 pkgs/by-name/mo/mold-unwrapped/package.nix | 114 +++++++++++++--------
 1 file changed, 70 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
index 2f40abfac444..87eeea027ca4 100644
--- a/pkgs/by-name/mo/mold-unwrapped/package.nix
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -4,9 +4,12 @@
   fetchFromGitHub,
   gccStdenv,
   hello,
+  installShellFiles,
   lib,
   mold,
+  mold-unwrapped,
   nix-update-script,
+  runCommand,
   runCommandCC,
   rustPlatform,
   stdenv,
@@ -27,12 +30,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-DgCFmTz+qulwXu1Oax8gBnc/6HIT6TlY8+xzBRGFvu0=";
 
+  strictDeps = true;
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
   # Upstream integration tests are way to finicky to keep around. Our internal
   # linking tests should suffice.
   doCheck = false;
 
   postInstall = ''
-    cp $out/bin/{mold,ld.mold}
+    ln -s $out/bin/{,ld.}mold
+
+    mkdir -p $out/lib/mold
+    mv $out/lib/mold-wrapper.so $out/lib/mold
+
+    installManPage docs/mold.1
+    ln -s $out/share/man/man1/{,ld.}mold.1.gz
   '';
 
   doInstallCheck = true;
@@ -42,54 +56,66 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
     tests =
       let
-        helloTest =
-          name: helloMold:
-          let
-            command = "$READELF -p .comment ${lib.getExe helloMold}";
-            emulator = stdenv.hostPlatform.emulator buildPackages;
-          in
-          runCommandCC "mold-${name}-test" { passthru = { inherit helloMold; }; } ''
-            echo "Testing running the 'hello' binary which should be linked with 'mold'" >&2
-            ${emulator} ${lib.getExe helloMold}
+        emulator = stdenv.hostPlatform.emulator buildPackages;
+      in
+      {
+        run = runCommand "mold-run-test" { } ''
+          ${emulator} ${lib.getExe mold-unwrapped} -run true
+          if [[ "$?" == 0 ]]; then
+            touch $out
+          fi
+        '';
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux (
+        let
+          helloTest =
+            name: helloMold:
+            let
+              command = "$READELF -p .comment ${lib.getExe helloMold}";
+            in
+            runCommandCC "mold-${name}-test" { passthru = { inherit helloMold; }; } ''
+              echo "Testing running the 'hello' binary which should be linked with 'mold'" >&2
+              ${emulator} ${lib.getExe helloMold}
 
-            echo "Checking for mold in the '.comment' section" >&2
-            if output=$(${command} 2>&1); then
-              if grep -Fw -- "mold" - <<< "$output"; then
-                touch $out
+              echo "Checking for mold in the '.comment' section" >&2
+              if output=$(${command} 2>&1); then
+                if grep -Fw -- "mold" - <<< "$output"; then
+                  touch $out
+                else
+                  echo "No mention of 'mold' detected in the '.comment' section" >&2
+                  echo "The command was:" >&2
+                  echo "${command}" >&2
+                  echo "The output was:" >&2
+                  echo "$output" >&2
+                  exit 1
+                fi
               else
-                echo "No mention of 'mold' detected in the '.comment' section" >&2
-                echo "The command was:" >&2
-                echo "${command}" >&2
-                echo "The output was:" >&2
+                echo -n "${command}" >&2
+                echo " returned a non-zero exit code." >&2
                 echo "$output" >&2
                 exit 1
               fi
-            else
-              echo -n "${command}" >&2
-              echo " returned a non-zero exit code." >&2
-              echo "$output" >&2
-              exit 1
-            fi
-          '';
-      in
-      lib.optionalAttrs stdenv.hostPlatform.isLinux {
-        adapter-gcc = helloTest "adapter-gcc" (
-          hello.override (old: {
-            stdenv = useMoldLinker gccStdenv;
-          })
-        );
-        adapter-llvm = helloTest "adapter-llvm" (
-          hello.override (old: {
-            stdenv = useMoldLinker clangStdenv;
-          })
-        );
-        wrapped = helloTest "wrapped" (
-          hello.overrideAttrs (previousAttrs: {
-            nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ mold ];
-            env.NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
-          })
-        );
-      };
+            '';
+        in
+        {
+          adapter-gcc = helloTest "adapter-gcc" (
+            hello.override (old: {
+              stdenv = useMoldLinker gccStdenv;
+            })
+          );
+          adapter-llvm = helloTest "adapter-llvm" (
+            hello.override (old: {
+              stdenv = useMoldLinker clangStdenv;
+            })
+          );
+          wrapped = helloTest "wrapped" (
+            hello.overrideAttrs (previousAttrs: {
+              nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ mold ];
+              env.NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+            })
+          );
+        }
+      );
   };
 
   meta = {
