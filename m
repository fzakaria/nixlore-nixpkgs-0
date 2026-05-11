From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] writers: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:15:05 +0000
Message-ID: <519141.patch.4399721ffc2b@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/4399721ffc2bb9aab916a683b907ae44e9752746
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 84 ++++++++++++++------------
 1 file changed, 47 insertions(+), 37 deletions(-)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 5b6a2b2640fc..949158069173 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -13,14 +13,26 @@
 let
   inherit (lib)
     concatMapStringsSep
+    concatStringsSep
     elem
     escapeShellArg
+    escapeShellArgs
+    getBin
+    getExe
+    getLib
+    isAttrs
+    isDerivation
+    isFunction
     last
+    makeBinPath
+    optional
     optionalString
+    optionals
     strings
     toFunction
     types
     ;
+  inherit (lib.cli) toCommandLineShell;
 in
 rec {
   /**
@@ -275,11 +287,11 @@ rec {
           )
           ''
             ${compileScript}
-            ${lib.optionalString strip "${lib.getBin buildPackages.bintools-unwrapped}/bin/${buildPackages.bintools-unwrapped.targetPrefix}strip -S $out"}
+            ${optionalString strip "${getBin buildPackages.bintools-unwrapped}/bin/${buildPackages.bintools-unwrapped.targetPrefix}strip -S $out"}
             # Sometimes binaries produced for darwin (e. g. by GHC) won't be valid
             # mach-o executables from the get-go, but need to be corrected somehow
             # which is done by fixupPhase.
-            ${lib.optionalString pkgs.stdenvNoCC.hostPlatform.isDarwin "fixupPhase"}
+            ${optionalString pkgs.stdenvNoCC.hostPlatform.isDarwin "fixupPhase"}
             mv $out tmp
             mkdir -p $out/$(dirname "${path}")
             mv tmp $out/${path}
@@ -331,10 +343,10 @@ rec {
   */
   writeBash =
     name: argsOrScript:
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
-      makeScriptWriter (argsOrScript // { interpreter = "${lib.getExe pkgs.bashNonInteractive}"; }) name
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
+      makeScriptWriter (argsOrScript // { interpreter = "${getExe pkgs.bashNonInteractive}"; }) name
     else
-      makeScriptWriter { interpreter = "${lib.getExe pkgs.bashNonInteractive}"; } name argsOrScript;
+      makeScriptWriter { interpreter = "${getExe pkgs.bashNonInteractive}"; } name argsOrScript;
 
   /**
     Like writeScriptBin but the first line is a shebang to bash
@@ -404,10 +416,10 @@ rec {
   */
   writeDash =
     name: argsOrScript:
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
-      makeScriptWriter (argsOrScript // { interpreter = "${lib.getExe pkgs.dash}"; }) name
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
+      makeScriptWriter (argsOrScript // { interpreter = "${getExe pkgs.dash}"; }) name
     else
-      makeScriptWriter { interpreter = "${lib.getExe pkgs.dash}"; } name argsOrScript;
+      makeScriptWriter { interpreter = "${getExe pkgs.dash}"; } name argsOrScript;
 
   /**
     Like writeScriptBin but the first line is a shebang to dash
@@ -476,18 +488,18 @@ rec {
   */
   writeFish =
     name: argsOrScript:
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
       makeScriptWriter (
         argsOrScript
         // {
-          interpreter = "${lib.getExe pkgs.fish} --no-config";
-          check = "${lib.getExe pkgs.fish} --no-config --no-execute"; # syntax check only
+          interpreter = "${getExe pkgs.fish} --no-config";
+          check = "${getExe pkgs.fish} --no-config --no-execute"; # syntax check only
         }
       ) name
     else
       makeScriptWriter {
-        interpreter = "${lib.getExe pkgs.fish} --no-config";
-        check = "${lib.getExe pkgs.fish} --no-config --no-execute"; # syntax check only
+        interpreter = "${getExe pkgs.fish} --no-config";
+        check = "${getExe pkgs.fish} --no-config --no-execute"; # syntax check only
       } name argsOrScript;
 
   /**
@@ -597,7 +609,7 @@ rec {
     {
       makeWrapperArgs ? [ ],
       babashka ? pkgs.babashka-unwrapped,
-      check ? "${lib.getExe pkgs.clj-kondo} --lint",
+      check ? "${getExe pkgs.clj-kondo} --lint",
       ...
     }@args:
     makeScriptWriter (
@@ -605,7 +617,7 @@ rec {
         "babashka"
       ])
       // {
-        interpreter = "${lib.getExe babashka}";
+        interpreter = "${getExe babashka}";
       }
     ) name;
 
@@ -702,7 +714,7 @@ rec {
           "srfi"
         ])
         // {
-          interpreter = "${lib.getExe finalGuile} \\";
+          interpreter = "${getExe finalGuile} \\";
           makeWrapperArgs = [
             "--set"
             "GUILE_LOAD_PATH"
@@ -725,12 +737,12 @@ rec {
         certain complication must be made to ensure correctness.
       */
       (
-        lib.concatStringsSep "\n" [
-          (lib.concatStringsSep " " (
+        concatStringsSep "\n" [
+          (concatStringsSep " " (
             [ "--no-auto-compile" ]
-            ++ lib.optional r6rs "--r6rs"
-            ++ lib.optional r7rs "--r7rs"
-            ++ lib.optional (srfi != [ ]) ("--use-srfi=" + concatMapStringsSep "," toString srfi)
+            ++ optional r6rs "--r6rs"
+            ++ optional r7rs "--r7rs"
+            ++ optional (srfi != [ ]) ("--use-srfi=" + concatMapStringsSep "," toString srfi)
             ++ [ "-s" ]
           ))
           "!#"
@@ -779,7 +791,7 @@ rec {
     makeBinWriter {
       compileScript = ''
         cp $contentPath tmp.hs
-        ${(ghc.withPackages (toFunction libraries))}/bin/ghc ${lib.escapeShellArgs ghcArgs'} tmp.hs
+        ${(ghc.withPackages (toFunction libraries))}/bin/ghc ${escapeShellArgs ghcArgs'} tmp.hs
         mv tmp $out
       '';
       inherit makeWrapperArgs strip;
@@ -820,7 +832,7 @@ rec {
         explicitBool = false;
       };
 
-      nimCompileCmdArgs = lib.cli.toCommandLineShell optionFormat (
+      nimCompileCmdArgs = toCommandLineShell optionFormat (
         {
           d = "release";
           nimcache = ".";
@@ -831,7 +843,7 @@ rec {
     makeBinWriter {
       compileScript = ''
         cp $contentPath tmp.nim
-        ${lib.getExe nim} compile ${nimCompileCmdArgs} tmp.nim
+        ${getExe nim} compile ${nimCompileCmdArgs} tmp.nim
         mv tmp $out
       '';
       inherit makeWrapperArgs strip;
@@ -877,12 +889,10 @@ rec {
   */
   writeNu =
     name: argsOrScript:
-    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
-      makeScriptWriter (
-        argsOrScript // { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; }
-      ) name
+    if isAttrs argsOrScript && !isDerivation argsOrScript then
+      makeScriptWriter (argsOrScript // { interpreter = "${getExe pkgs.nushell} --no-config-file"; }) name
     else
-      makeScriptWriter { interpreter = "${lib.getExe pkgs.nushell} --no-config-file"; } name argsOrScript;
+      makeScriptWriter { interpreter = "${getExe pkgs.nushell} --no-config-file"; } name argsOrScript;
 
   /**
     Like writeScriptBin but the first line is a shebang to nu
@@ -1028,12 +1038,12 @@ rec {
       strip ? true,
     }:
     let
-      darwinArgs = lib.optionals stdenv.hostPlatform.isDarwin [ "-L${lib.getLib libiconv}/lib" ];
+      darwinArgs = optionals stdenv.hostPlatform.isDarwin [ "-L${getLib libiconv}/lib" ];
     in
     makeBinWriter {
       compileScript = ''
         cp "$contentPath" tmp.rs
-        PATH=${lib.makeBinPath [ pkgs.gcc ]} ${rustc}/bin/rustc ${lib.escapeShellArgs rustcArgs} ${lib.escapeShellArgs darwinArgs} -o "$out" tmp.rs
+        PATH=${makeBinPath [ pkgs.gcc ]} ${rustc}/bin/rustc ${escapeShellArgs rustcArgs} ${escapeShellArgs darwinArgs} -o "$out" tmp.rs
       '';
       inherit makeWrapperArgs strip;
     } name;
@@ -1088,7 +1098,7 @@ rec {
     in
     writeDash name ''
       export NODE_PATH=${node-env}/lib/node_modules
-      exec ${lib.getExe pkgs.nodejs-slim} ${pkgs.writeText "js" content} "$@"
+      exec ${getExe pkgs.nodejs-slim} ${pkgs.writeText "js" content} "$@"
     '';
 
   /**
@@ -1139,7 +1149,7 @@ rec {
     makeScriptWriter (
       (removeAttrs args [ "libraries" ])
       // {
-        interpreter = "${lib.getExe (pkgs.perl.withPackages (p: libraries))}";
+        interpreter = "${getExe (pkgs.perl.withPackages (p: libraries))}";
       }
     ) name;
 
@@ -1198,7 +1208,7 @@ rec {
         interpreter =
           if libraries == [ ] then
             python.interpreter
-          else if (lib.isFunction libraries) then
+          else if (isFunction libraries) then
             (python.withPackages libraries).interpreter
           else
             (python.withPackages (ps: libraries)).interpreter;
@@ -1323,10 +1333,10 @@ rec {
         export DOTNET_SKIP_WORKLOAD_INTEGRITY_CHECK=1
         script="$1"; shift
         (
-          ${lib.getExe dotnet-sdk} new nugetconfig
-          ${lib.getExe dotnet-sdk} nuget disable source nuget
+          ${getExe dotnet-sdk} new nugetconfig
+          ${getExe dotnet-sdk} nuget disable source nuget
         ) > /dev/null
-        ${lib.getExe dotnet-sdk} fsi --quiet --nologo --readline- ${fsi-flags} "$@" < "$script"
+        ${getExe dotnet-sdk} fsi --quiet --nologo --readline- ${fsi-flags} "$@" < "$script"
       '';
 
     in
