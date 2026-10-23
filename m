From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.systems: Add attrset w/ clang information
Date: Fri, 23 Oct 2026 20:57:41 +0000
Message-ID: <578047.patch.807d0cc1c58f@nixpkgs.nixlore.dev>
In-Reply-To: <578047@nixpkgs.nixlore.dev>
References: <578047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578047/commits/807d0cc1c58f4fe394d4a558422abdcd895b55da
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

powerpc64-linux has afew things that need to be taken into consideration w/r/t differences between GCC and Clang, both in
the cc-wrapper and in other places that may end up calling an unwrapped Clang.
---
 lib/systems/default.nix                   | 15 ++++++++++++++
 pkgs/build-support/cc-wrapper/default.nix | 25 +++++++----------------
 2 files changed, 22 insertions(+), 18 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d8e0fcba1d4a..d83906ae8c99 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -5,11 +5,13 @@ let
     any
     foldl'
     hasInfix
+    hasPrefix
     isAttrs
     isList
     mapAttrs
     optional
     optionalString
+    removePrefix
     removeSuffix
     replaceString
     toUpper
@@ -442,6 +444,19 @@ let
       // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
       // args
       // {
+        clang =
+          let
+            hasPpc64UnsupportedGnuSuffix = final.isPower64 && hasPrefix "gnuabielfv" final.parsed.abi.name;
+          in
+          {
+            target =
+              if hasPpc64UnsupportedGnuSuffix then
+                removeSuffix (removePrefix "gnu" final.parsed.abi.name) final.config
+              else
+                final.config;
+            abi = if hasPpc64UnsupportedGnuSuffix then final.parsed.abi.abi else "";
+          };
+
         rust = rust // {
           platform =
             rust.platform or (
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 0dacd8b93c53..159054a0e3c4 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -995,24 +995,13 @@ stdenvNoCC.mkDerivation {
     ## General Clang support
     ## Needs to go after ^ because the for loop eats \n and makes this file an invalid script
     ##
-    + optionalString isClang (
-      let
-        hasUnsupportedGnuSuffix = hasPrefix "gnuabielfv" targetPlatform.parsed.abi.name;
-        clangCompatibleConfig =
-          if hasUnsupportedGnuSuffix then
-            removeSuffix (removePrefix "gnu" targetPlatform.parsed.abi.name) targetPlatform.config
-          else
-            targetPlatform.config;
-        explicitAbiValue = if hasUnsupportedGnuSuffix then targetPlatform.parsed.abi.abi else "";
-      in
-      ''
-        # Escape twice: once for this script, once for the one it gets substituted into.
-        export machineFlags=${escapeShellArg (escapeShellArgs machineFlags)}
-        export defaultTarget=${clangCompatibleConfig}
-        export explicitAbiValue=${explicitAbiValue}
-        substituteAll ${./add-clang-cc-cflags-before.sh} $out/nix-support/add-local-cc-cflags-before.sh
-      ''
-    )
+    + optionalString isClang ''
+      # Escape twice: once for this script, once for the one it gets substituted into.
+      export machineFlags=${escapeShellArg (escapeShellArgs machineFlags)}
+      export defaultTarget=${targetPlatform.clang.target}
+      export explicitAbiValue=${targetPlatform.clang.abi}
+      substituteAll ${./add-clang-cc-cflags-before.sh} $out/nix-support/add-local-cc-cflags-before.sh
+    ''
 
     ##
     ## Extra custom steps
