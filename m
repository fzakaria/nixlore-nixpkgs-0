From: =?utf-8?q?Marco_K=C3=B6pcke?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] jetbrains.pycharm{-oss}: move overrides out of default.nix
Date: Tue, 11 Aug 2026 06:53:50 +0000
Message-ID: <551369.patch.65828caa238f@nixpkgs.nixlore.dev>
In-Reply-To: <551369@nixpkgs.nixlore.dev>
References: <551369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551369/commits/65828caa238f156ecc4149b3d3dfa1415ffa0aff
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/default.nix             | 26 ++--------------
 .../editors/jetbrains/ides/pycharm-oss.nix    |  3 +-
 .../editors/jetbrains/ides/pycharm.nix        | 31 +++++++++++++++++--
 3 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 3b76ea713b9b..14852a92197d 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -4,7 +4,6 @@
   stdenv,
   callPackage,
 
-  python3,
   jetbrains,
 
   vmopts ? null,
@@ -13,27 +12,6 @@
 let
   # Common build overrides, fixes, etc.
   # TODO: These should eventually be moved outside of this file
-  pyCharmCommonOverrides = (
-    finalAttrs: previousAttrs:
-    lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      buildInputs =
-        with python3.pkgs;
-        (previousAttrs.buildInputs or [ ])
-        ++ [
-          python3
-          setuptools
-        ];
-      preInstall = ''
-        echo "compiling cython debug speedups"
-        if [[ -d plugins/python-ce ]]; then
-            ${python3.interpreter} plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
-        else
-            ${python3.interpreter} plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
-        fi
-      '';
-      # See https://www.jetbrains.com/help/pycharm/2022.1/cython-speedups.html
-    }
-  );
   patchSharedLibs = lib.optionalString stdenv.hostPlatform.isLinux ''
     ls -d \
       $out/*/bin/*/linux/*/lib/liblldb.so \
@@ -66,8 +44,8 @@ in
   idea-oss = callPackage ./ides/idea-oss.nix { };
   mps = callPackage ./ides/mps.nix { };
   phpstorm = callPackage ./ides/phpstorm.nix { };
-  pycharm = callPackage ./ides/pycharm.nix { inherit pyCharmCommonOverrides; };
-  pycharm-oss = callPackage ./ides/pycharm-oss.nix { inherit pyCharmCommonOverrides; };
+  pycharm = callPackage ./ides/pycharm.nix { };
+  pycharm-oss = callPackage ./ides/pycharm-oss.nix { };
   rider = callPackage ./ides/rider.nix { inherit patchSharedLibs; };
   ruby-mine = callPackage ./ides/ruby-mine.nix { };
   rust-rover = callPackage ./ides/rust-rover.nix { inherit patchSharedLibs; };
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
index 8ac6630b270f..ccc68775c9e5 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
@@ -2,7 +2,6 @@
   fsnotifier,
   lib,
   jetbrains,
-  pyCharmCommonOverrides,
 }:
 let
   src = jetbrains.mkJetBrainsSource {
@@ -73,4 +72,4 @@ in
     ];
   };
 }).overrideAttrs
-  pyCharmCommonOverrides
+  jetbrains.pycharm.pycharm-overrides
diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
index 7319c139f0da..5a3bc36c4453 100644
--- a/pkgs/applications/editors/jetbrains/ides/pycharm.nix
+++ b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
@@ -5,10 +5,32 @@
   jetbrains,
   jetbrains-libdbm,
   fsnotifier,
-  pyCharmCommonOverrides,
+  python3,
   musl,
 }:
 let
+  pycharm-overrides = (
+    finalAttrs: previousAttrs:
+    lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      buildInputs =
+        with python3.pkgs;
+        (previousAttrs.buildInputs or [ ])
+        ++ [
+          python3
+          setuptools
+        ];
+      preInstall = ''
+        echo "compiling cython debug speedups"
+        if [[ -d plugins/python-ce ]]; then
+            ${python3.interpreter} plugins/python-ce/helpers/pydev/setup_cython.py build_ext --inplace
+        else
+            ${python3.interpreter} plugins/python/helpers/pydev/setup_cython.py build_ext --inplace
+        fi
+      '';
+      # See https://www.jetbrains.com/help/pycharm/2022.1/cython-speedups.html
+    }
+  );
+
   system = stdenv.hostPlatform.system;
   # update-script-start: urls
   urls = {
@@ -48,6 +70,11 @@ in
     musl
   ];
 
+  passthru = {
+    # for pycharm-oss
+    inherit pycharm-overrides;
+  };
+
   # NOTE: meta attrs are used for the Linux desktop entries and may cause rebuilds when changed
   meta = {
     homepage = "https://www.jetbrains.com/pycharm/";
@@ -68,4 +95,4 @@ in
         [ lib.sourceTypes.binaryBytecode ];
   };
 }).overrideAttrs
-  pyCharmCommonOverrides
+  pycharm-overrides
