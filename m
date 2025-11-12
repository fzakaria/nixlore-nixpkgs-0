From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold: switch to wrapped by default
Date: Wed, 12 Nov 2025 21:33:52 +0000
Message-ID: <461050.patch.a468b2ed9239@nixpkgs.nixlore.dev>
In-Reply-To: <461050@nixpkgs.nixlore.dev>
References: <461050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461050/commits/a468b2ed92390d5bc7044101cb57cf5b13b98c86
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md       |   2 +
 pkgs/by-name/mo/mold-unwrapped/package.nix | 133 +++++++++++++++++++++
 pkgs/by-name/mo/mold/package.nix           | 133 ---------------------
 pkgs/stdenv/adapters.nix                   |  11 +-
 pkgs/top-level/aliases.nix                 |   1 +
 pkgs/top-level/all-packages.nix            |   8 +-
 6 files changed, 148 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/mo/mold-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/mo/mold/package.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index e057adfcc8f3..a0825236d322 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -45,6 +45,8 @@
 
 - The `nodejs_latest` alias now points to `nodejs_25` instead of `nodejs_24`.
 
+- `mold` is now wrapped by default.
+
 
 ### Deprecations {#sec-nixpkgs-release-26.05-lib-deprecations}
 
diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
new file mode 100644
index 000000000000..6c8d2f36e645
--- /dev/null
+++ b/pkgs/by-name/mo/mold-unwrapped/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+
+  cmake,
+  mimalloc,
+  ninja,
+  onetbb,
+  zlib,
+  zstd,
+
+  buildPackages,
+  clangStdenv,
+  gccStdenv,
+  hello,
+  mold,
+  mold-unwrapped,
+  runCommandCC,
+  testers,
+  useMoldLinker,
+
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mold-unwrapped";
+  version = "2.40.4";
+
+  src = fetchFromGitHub {
+    owner = "rui314";
+    repo = "mold";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BiPeZJvMlLIC0TbsqBD1JSt/RE4xZ5wSRYujPXKb+RY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    onetbb
+    zlib
+    zstd
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    mimalloc
+  ];
+
+  cmakeFlags = [
+    "-DMOLD_USE_SYSTEM_MIMALLOC:BOOL=ON"
+    "-DMOLD_USE_SYSTEM_TBB:BOOL=ON"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests =
+      let
+        helloTest =
+          name: helloMold:
+          let
+            command = "$READELF -p .comment ${lib.getExe helloMold}";
+            emulator = stdenv.hostPlatform.emulator buildPackages;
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
+      in
+      {
+        version = testers.testVersion { package = mold-unwrapped; };
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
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
+            NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
+          })
+        );
+      };
+  };
+
+  meta = {
+    description = "Faster drop-in replacement for existing Unix linkers (unwrapped)";
+    longDescription = ''
+      mold is a faster drop-in replacement for existing Unix linkers. It is
+      several times faster than the LLVM lld linker. mold is designed to
+      increase developer productivity by reducing build time, especially in
+      rapid debug-edit-rebuild cycles.
+    '';
+    homepage = "https://github.com/rui314/mold";
+    changelog = "https://github.com/rui314/mold/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "mold";
+    maintainers = with lib.maintainers; [ azahi ];
+  };
+})
diff --git a/pkgs/by-name/mo/mold/package.nix b/pkgs/by-name/mo/mold/package.nix
deleted file mode 100644
index 19d73b4ac2f2..000000000000
--- a/pkgs/by-name/mo/mold/package.nix
+++ /dev/null
@@ -1,133 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-
-  cmake,
-  mimalloc,
-  ninja,
-  onetbb,
-  zlib,
-  zstd,
-
-  buildPackages,
-  clangStdenv,
-  gccStdenv,
-  hello,
-  mold,
-  mold-wrapped,
-  runCommandCC,
-  testers,
-  useMoldLinker,
-
-  versionCheckHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mold";
-  version = "2.40.4";
-
-  src = fetchFromGitHub {
-    owner = "rui314";
-    repo = "mold";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-BiPeZJvMlLIC0TbsqBD1JSt/RE4xZ5wSRYujPXKb+RY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
-
-  buildInputs = [
-    onetbb
-    zlib
-    zstd
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    mimalloc
-  ];
-
-  cmakeFlags = [
-    "-DMOLD_USE_SYSTEM_MIMALLOC:BOOL=ON"
-    "-DMOLD_USE_SYSTEM_TBB:BOOL=ON"
-  ];
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "--version";
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests =
-      let
-        helloTest =
-          name: helloMold:
-          let
-            command = "$READELF -p .comment ${lib.getExe helloMold}";
-            emulator = stdenv.hostPlatform.emulator buildPackages;
-          in
-          runCommandCC "mold-${name}-test" { passthru = { inherit helloMold; }; } ''
-            echo "Testing running the 'hello' binary which should be linked with 'mold'" >&2
-            ${emulator} ${lib.getExe helloMold}
-
-            echo "Checking for mold in the '.comment' section" >&2
-            if output=$(${command} 2>&1); then
-              if grep -Fw -- "mold" - <<< "$output"; then
-                touch $out
-              else
-                echo "No mention of 'mold' detected in the '.comment' section" >&2
-                echo "The command was:" >&2
-                echo "${command}" >&2
-                echo "The output was:" >&2
-                echo "$output" >&2
-                exit 1
-              fi
-            else
-              echo -n "${command}" >&2
-              echo " returned a non-zero exit code." >&2
-              echo "$output" >&2
-              exit 1
-            fi
-          '';
-      in
-      {
-        version = testers.testVersion { package = mold; };
-      }
-      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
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
-            nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ mold-wrapped ];
-            NIX_CFLAGS_LINK = toString (previousAttrs.NIX_CFLAGS_LINK or "") + " -fuse-ld=mold";
-          })
-        );
-      };
-  };
-
-  meta = {
-    description = "Faster drop-in replacement for existing Unix linkers (unwrapped)";
-    longDescription = ''
-      mold is a faster drop-in replacement for existing Unix linkers. It is
-      several times faster than the LLVM lld linker. mold is designed to
-      increase developer productivity by reducing build time, especially in
-      rapid debug-edit-rebuild cycles.
-    '';
-    homepage = "https://github.com/rui314/mold";
-    changelog = "https://github.com/rui314/mold/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    mainProgram = "mold";
-    maintainers = with lib.maintainers; [ azahi ];
-  };
-})
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 5878cbb81a5a..d2efb4be73ef 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -310,9 +310,14 @@ rec {
       let
         bintools = stdenv.cc.bintools.override {
           extraBuildCommands = ''
-            wrap ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
+            pushd $out/bin
+            ln -s ${pkgs.buildPackages.mold}/bin/${stdenv.cc.bintools.targetPrefix}ld.mold ${stdenv.cc.bintools.targetPrefix}ld.mold
+          '' # Pre-generated configure scripts call the linker binary without the target prefix when cross compiling.
+          + lib.optionalString (stdenv.cc.bintools.targetPrefix != "") ''
+            ln -s ${stdenv.cc.bintools.targetPrefix}ld.mold ld.mold
+          ''
+          + ''
+            popd
           '';
         };
       in
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a388c14de2a5..32bd07b4a2a6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1075,6 +1075,7 @@ mapAliases {
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
   mmutils = throw "'mmutils' has been removed due to being unmaintained upstream"; # Added 2025-08-29
   moar = warnAlias "`moar` has been renamed to `moor` by upstream in v2.0.0. See https://github.com/walles/moor/pull/305 for more." pkgs.moor; # Added 2025-09-02
+  mold-wrapped = warnAlias "'mold-wrapped' has been renamed to 'mold'" pkgs.mold; # Added 2025-11-12
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
   monitor = pantheon.elementary-monitor; # Added 2025-10-10
   mono4 = mono6; # Added 2025-08-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c5b6b5b8c757..84448f2750a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6498,11 +6498,11 @@ with pkgs;
 
   mkdocs = with python3Packages; toPythonApplication mkdocs;
 
-  mold-wrapped = wrapBintoolsWith {
-    bintools = mold;
+  mold = wrapBintoolsWith {
+    bintools = mold-unwrapped;
     extraBuildCommands = ''
-      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold}/bin/ld.mold
-      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold}/bin/mold
+      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold-unwrapped}/bin/ld.mold
+      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold-unwrapped}/bin/mold
     '';
   };
 
