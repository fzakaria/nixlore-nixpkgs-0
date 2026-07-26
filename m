From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart-source: 3.11.4 -> 3.12.2
Date: Sun, 26 Jul 2026 16:54:06 +0000
Message-ID: <546005.patch.807a4d22671c@nixpkgs.nixlore.dev>
In-Reply-To: <546005@nixpkgs.nixlore.dev>
References: <546005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546005/commits/807a4d22671cf844efd615b21e0130c2f113e17a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/dart/source/default.nix         | 140 +++++++++---------
 1 file changed, 69 insertions(+), 71 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 3637ad19e52c..6e7d9d3614e2 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -22,13 +22,14 @@
   samurai,
   stdenv,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   writeShellScript,
   writeText,
   zlib,
 }:
 
 let
-  version = "3.11.4";
+  version = "3.12.2";
 
   tools = callPackage ../../flutter/engine/tools.nix { inherit (stdenv) hostPlatform buildPlatform; };
 
@@ -53,78 +54,75 @@ let
     ]
   );
 
-  src =
-    runCommand "dart-source-deps"
-      {
-        pname = "dart-source-deps";
-        inherit version;
+  src = stdenv.mkDerivation (finalAttrs: {
+    pname = "dart-source-deps";
+    inherit version;
 
-        nativeBuildInputs = [
-          cacert
-          curlMinimal
-          gitMinimal
-          pax-utils
-          python3
-          tools.cipd
-        ];
+    nativeBuildInputs = [
+      cacert
+      curlMinimal
+      tools.cipd
+      gitMinimal
+      pax-utils
+      python3
+      writableTmpDirAsHomeHook
+    ];
 
-        env = {
-          NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-          GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-          SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-          DEPOT_TOOLS_UPDATE = "0";
-          DEPOT_TOOLS_COLLECT_METRICS = "0";
-          PYTHONDONTWRITEBYTECODE = "1";
-          CIPD_HTTP_USER_AGENT = "standard-nix-build";
-        };
+    env = {
+      NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+      GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+      DEPOT_TOOLS_UPDATE = "0";
+      DEPOT_TOOLS_COLLECT_METRICS = "0";
+      PYTHONDONTWRITEBYTECODE = "1";
+      CIPD_HTTP_USER_AGENT = "standard-nix-build";
+    };
 
-        outputHashAlgo = "sha256";
-        outputHashMode = "recursive";
-        outputHash = "sha256-y2F+wB0M5dq6koxGpCs9BExGU7p8tFOIiRqfdf8ip+8=";
-      }
-      ''
-        mkdir source
-        cd source
-        source ${../../../../build-support/fetchgit/deterministic-git}
-        export -f clean_git
-        export -f make_deterministic_repo
-        cp ${writeText ".gclient" ''
-          solutions = [{
-              'name': 'sdk',
-              'url': 'https://dart.googlesource.com/sdk.git@${version}',
-          }]
-          target_os = ['linux']
-          target_cpu = ['x64', 'arm64', 'riscv64']
-          target_cpu_only = True
-        ''} .gclient
-        export PATH=${python3}/bin:$PATH:${tools.depot_tools}
-        python3 ${tools.depot_tools}/gclient.py sync --no-history --nohooks --noprehooks
-        find sdk -name ".versions" -type d -exec rm -rf {} +
-        rm --recursive --force sdk/buildtools/sysroot
-        rm --recursive --force sdk/buildtools/linux-arm64
-        rm --recursive --force sdk/buildtools/reclient
-        rm --recursive --force sdk/buildtools/*/clang
-        find sdk -type f \( -name "*.snapshot" -o -name "*.dill" -o -name "*.sym" \) -delete
-        rm --recursive --force sdk/tools/sdks/dart-sdk
-        find . -type l ! -exec test -e {} \; -delete
-        find . -name "ChangeLog*" -delete
-        rm --force .gclient .gclient_entries .gclient_previous_sync_commits .last_sync_hashes
-        rm --recursive --force .cipd .cipd_cache
-        find . -name ".git" -type d -prune -exec rm --recursive --force {} +
-        find . -name ".git*" -exec rm --recursive --force {} +
-        find . \( \
-            -name ".build-id" -o \
-            -name ".svn" -o \
-            -name "*~" -o \
-            -name "#*#" \
-        \) -exec rm --recursive --force {} +
-        for elf in $(scanelf --recursive --all --format "%F" sdk | sort); do
-            rm --force "$elf"
-        done
-        find . -name "__pycache__" -type d -exec rm --recursive --force {} +
-        find . -name "*.pyc" -delete
-        cp --recursive sdk $out
-      '';
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = "sha256-J+qlj0sSWYqqvMiTP6hZYD97ho2VsrqRynCaiSRQV6Q=";
+
+    buildCommand = ''
+      mkdir source
+      cd source
+      cp ${writeText ".gclient" ''
+        solutions = [{
+            'name': 'sdk',
+            'url': 'https://dart.googlesource.com/sdk.git@${finalAttrs.version}',
+        }]
+        target_os = ['linux']
+        target_cpu = ['x64', 'arm64', 'riscv64']
+        target_cpu_only = True
+      ''} .gclient
+      export PATH=${python3}/bin:$PATH:${tools.depot_tools}
+      python3 ${tools.depot_tools}/gclient.py sync --no-history --nohooks --noprehooks
+      find sdk -name ".versions" -type d -exec rm -rf {} +
+      rm --recursive --force sdk/buildtools/sysroot
+      rm --recursive --force sdk/buildtools/linux-arm64
+      rm --recursive --force sdk/buildtools/reclient
+      rm --recursive --force sdk/buildtools/*/clang
+      find sdk -type f \( -name "*.snapshot" -o -name "*.dill" -o -name "*.sym" \) -delete
+      rm --recursive --force sdk/tools/sdks/dart-sdk
+      find . -type l ! -exec test -e {} \; -delete
+      find . -name "ChangeLog*" -delete
+      rm --force .gclient .gclient_entries .gclient_previous_sync_commits .last_sync_hashes
+      rm --recursive --force .cipd .cipd_cache
+      find . -name ".git" -type d -prune -exec rm --recursive --force {} +
+      find . -name ".git*" -exec rm --recursive --force {} +
+      find . \( \
+          -name ".build-id" -o \
+          -name ".svn" -o \
+          -name "*~" -o \
+          -name "#*#" \
+      \) -exec rm --recursive --force {} +
+      for elf in $(scanelf --recursive --all --format "%F" sdk | sort); do
+          rm --force "$elf"
+      done
+      find . -name "__pycache__" -type d -exec rm --recursive --force {} +
+      find . -name "*.pyc" -delete
+      cp --recursive sdk $out
+    '';
+  });
 in
 dart-bin.overrideAttrs (oldAttrs: {
   inherit version src;
@@ -153,7 +151,7 @@ dart-bin.overrideAttrs (oldAttrs: {
   ];
 
   postPatch = ''
-    sed --in-place 's/"-fsanitize=memory"//g' build/config/compiler/BUILD.gn
+    sed --in-place '/"-fsanitize=memory"/d' build/config/compiler/BUILD.gn
     patchShebangs runtime/tools/
     sed --in-place 's/ldflags = pkgresult\[4\]/ldflags = []/' build/config/linux/pkg_config.gni
     cp ${
