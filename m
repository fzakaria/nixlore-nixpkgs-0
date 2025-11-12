From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mold: prepare to switch default from unwrapped to wrapped
Date: Wed, 12 Nov 2025 22:13:24 +0000
Message-ID: <461063.patch.12116b1b228b@nixpkgs.nixlore.dev>
In-Reply-To: <461063@nixpkgs.nixlore.dev>
References: <461063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461063/commits/12116b1b228bbf134b55123c3441fa8d77e01a93
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcxr/package.nix             |   4 +-
 pkgs/by-name/gf/gfold/package.nix             |   4 +-
 pkgs/by-name/hy/hyperspeedcube/package.nix    |   4 +-
 pkgs/by-name/mo/mold-unwrapped/package.nix    | 133 ++++++++++++++++++
 pkgs/by-name/mo/mold/package.nix              | 133 ------------------
 .../universal-android-debloater/package.nix   |   4 +-
 pkgs/stdenv/adapters.nix                      |   6 +-
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   6 +-
 9 files changed, 148 insertions(+), 147 deletions(-)
 create mode 100644 pkgs/by-name/mo/mold-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/mo/mold/package.nix

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index 6b6c235dfadc..efad8d2f83c4 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -9,7 +9,7 @@
   libiconv,
   cargo,
   gcc,
-  mold,
+  mold-wrapped,
   rustc,
   nix-update-script,
 
@@ -75,7 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
                 gcc
                 rustc
               ]
-              ++ lib.optional withMold mold
+              ++ lib.optional withMold mold-wrapped
             )
           } \
           --set-default RUST_SRC_PATH "$RUST_SRC_PATH"
diff --git a/pkgs/by-name/gf/gfold/package.nix b/pkgs/by-name/gf/gfold/package.nix
index 638214c3443b..40529342a981 100644
--- a/pkgs/by-name/gf/gfold/package.nix
+++ b/pkgs/by-name/gf/gfold/package.nix
@@ -4,7 +4,7 @@
   lib,
   rustPlatform,
   testers,
-  mold,
+  mold-wrapped,
   nix-update-script,
 }:
 
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-pbIE8QXY8lYsDGdmGVsOPesVTaHRjDBSd7ihQhN2XrI=";
 
-  nativeBuildInputs = [ mold ];
+  nativeBuildInputs = [ mold-wrapped ];
 
   passthru = {
     updateScript = nix-update-script { };
diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
index 51dd533f7726..71be35dd1058 100644
--- a/pkgs/by-name/hy/hyperspeedcube/package.nix
+++ b/pkgs/by-name/hy/hyperspeedcube/package.nix
@@ -21,7 +21,7 @@
   libxkbcommon,
   libXrandr,
   makeWrapper,
-  mold,
+  mold-wrapped,
   pango,
   pkg-config,
   python3,
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage rec {
     glib
     gtk3
     harfbuzz
-    mold
+    mold-wrapped
     pango
     shaderc
     zlib
diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
new file mode 100644
index 000000000000..bfb968cd3736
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
+  mold-unwrapped,
+  mold-wrapped,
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
+            nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ mold-wrapped ];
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
diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
index 3c4d1b9e9a34..fc33effb9cd6 100644
--- a/pkgs/by-name/un/universal-android-debloater/package.nix
+++ b/pkgs/by-name/un/universal-android-debloater/package.nix
@@ -9,7 +9,7 @@
   libglvnd,
   libxkbcommon,
   makeWrapper,
-  mold,
+  mold-wrapped,
   nix-update-script,
   pkg-config,
   rustPlatform,
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [
     makeWrapper
-    mold
+    mold-wrapped
     pkg-config
   ];
 
diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
index 5878cbb81a5a..0e5d2f9047d4 100644
--- a/pkgs/stdenv/adapters.nix
+++ b/pkgs/stdenv/adapters.nix
@@ -310,9 +310,9 @@ rec {
       let
         bintools = stdenv.cc.bintools.override {
           extraBuildCommands = ''
-            wrap ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
-            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold}/bin/ld.mold
+            wrap ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold-unwrapped}/bin/ld.mold
+            wrap ${stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold-unwrapped}/bin/ld.mold
+            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.mold-unwrapped}/bin/ld.mold
           '';
         };
       in
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f2910e792c0..851000a92514 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1044,6 +1044,7 @@ mapAliases {
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
   mmutils = throw "'mmutils' has been removed due to being unmaintained upstream"; # Added 2025-08-29
   moar = warnAlias "`moar` has been renamed to `moor` by upstream in v2.0.0. See https://github.com/walles/moor/pull/305 for more." pkgs.moor; # Added 2025-09-02
+  mold = warnAlias "'mold' package will switch from being unwrapped to being wrapped; use explicit 'mold-wrapped' or 'mold-unwrapped' in the interim" pkgs.mold-unwrapped; # Added 2025-11-12
   mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
   monitor = pantheon.elementary-monitor; # Added 2025-10-10
   mono4 = mono6; # Added 2025-08-25
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4aedb08df141..e9244f99081c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6544,10 +6544,10 @@ with pkgs;
   mkdocs = with python3Packages; toPythonApplication mkdocs;
 
   mold-wrapped = wrapBintoolsWith {
-    bintools = mold;
+    bintools = mold-unwrapped;
     extraBuildCommands = ''
-      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold}/bin/ld.mold
-      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold}/bin/mold
+      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}ld.mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold-unwrapped}/bin/ld.mold
+      wrap ${targetPackages.stdenv.cc.bintools.targetPrefix}mold ${../build-support/bintools-wrapper/ld-wrapper.sh} ${mold-unwrapped}/bin/mold
     '';
   };
 
