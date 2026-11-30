From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] bundlerEnv: enable strictDeps, enable structuredAttrs
Date: Mon, 30 Nov 2026 16:58:57 +0000
Message-ID: <595670.patch.7227e7bede33@nixpkgs.nixlore.dev>
In-Reply-To: <595670@nixpkgs.nixlore.dev>
References: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670/commits/7227e7bede3376351ef080fb4a86fdcd5467c1e8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/bundled-common/default.nix   | 49 +++++++++++++------
 .../ruby-modules/bundler-env/default.nix      | 24 ++++++---
 2 files changed, 52 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
index 75acf01e5df3..3a9e78f2c437 100644
--- a/pkgs/development/ruby-modules/bundled-common/default.nix
+++ b/pkgs/development/ruby-modules/bundled-common/default.nix
@@ -114,14 +114,20 @@ let
   # We have to normalize the Gemfile.lock, otherwise bundler tries to be
   # helpful by doing so at run time, causing executables to immediately bail
   # out. Yes, I'm serious.
-  confFiles = runCommand "gemfile-and-lockfile" { } ''
-    mkdir -p $out
-    ${maybeCopyAll mainGemName}
-    cp ${gemFiles.gemfile} $out/Gemfile || ls -l $out/Gemfile
-    cp ${gemFiles.lockfile} $out/Gemfile.lock || ls -l $out/Gemfile.lock
+  confFiles =
+    runCommand "gemfile-and-lockfile"
+      {
+        strictDeps = true;
+        __structuredAttrs = true;
+      }
+      ''
+        mkdir -p $out
+        ${maybeCopyAll mainGemName}
+        cp ${gemFiles.gemfile} $out/Gemfile || ls -l $out/Gemfile
+        cp ${gemFiles.lockfile} $out/Gemfile.lock || ls -l $out/Gemfile.lock
 
-    ${lib.concatMapStringsSep "\n" (path: "cp -r ${path} $out/") extraConfigPaths}
-  '';
+        ${lib.concatMapStringsSep "\n" (path: "cp -r ${path} $out/") extraConfigPaths}
+      '';
 
   buildGem =
     name: attrs:
@@ -148,6 +154,8 @@ let
     name = name';
     version = version';
 
+    derivationArgs.strictDeps = true; # remove this once https://github.com/NixOS/nixpkgs/pull/555734 has been merged
+
     paths = envPaths;
     pathsToLink = [ "/lib" ];
 
@@ -185,6 +193,9 @@ let
 
           nativeBuildInputs = [ makeBinaryWrapper ];
 
+          strictDeps = true;
+          __structuredAttrs = true;
+
           dontUnpack = true;
 
           buildPhase = ''
@@ -221,6 +232,8 @@ let
           in
           stdenv.mkDerivation {
             name = "${pname'}-interactive-environment";
+            strictDeps = true;
+            __structuredAttrs = true;
             nativeBuildInputs = [
               wrappedRuby
               basicEnv
@@ -243,13 +256,21 @@ let
 
   basicEnv =
     if copyGemFiles then
-      runCommand name' (basicEnvArgs // { __structuredAttrs = true; }) ''
-        mkdir -p $out
-        for i in $paths; do
-          ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
-        done
-        eval "$postBuild"
-      ''
+      runCommand name'
+        (
+          basicEnvArgs
+          // {
+            __structuredAttrs = true;
+            strictDeps = true;
+          }
+        )
+        ''
+          mkdir -p $out
+          for i in $paths; do
+            ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
+          done
+          eval "$postBuild"
+        ''
     else
       buildEnv basicEnvArgs;
 in
diff --git a/pkgs/development/ruby-modules/bundler-env/default.nix b/pkgs/development/ruby-modules/bundler-env/default.nix
index 614c4719baca..f7faefaadf50 100644
--- a/pkgs/development/ruby-modules/bundler-env/default.nix
+++ b/pkgs/development/ruby-modules/bundler-env/default.nix
@@ -71,6 +71,8 @@ else
 
       inherit (basicEnv) pname version;
 
+      derivationArgs.strictDeps = true; # remove this once https://github.com/NixOS/nixpkgs/pull/555734 has been merged
+
       paths = envPaths;
       pathsToLink = [ "/lib" ];
 
@@ -102,12 +104,20 @@ else
     };
   in
   if copyGemFiles then
-    runCommand basicEnv.name (bundlerEnvArgs // { __structuredAttrs = true; }) ''
-      mkdir -p $out
-      for i in $paths; do
-        ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
-      done
-      eval "$postBuild"
-    ''
+    runCommand basicEnv.name
+      (
+        bundlerEnvArgs
+        // {
+          __structuredAttrs = true;
+          strictDeps = true;
+        }
+      )
+      ''
+        mkdir -p $out
+        for i in $paths; do
+          ${buildPackages.rsync}/bin/rsync -a $i/lib $out/
+        done
+        eval "$postBuild"
+      ''
   else
     buildEnv bundlerEnvArgs
