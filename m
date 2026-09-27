From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Sun, 27 Sep 2026 14:08:44 +0000
Message-ID: <567511.patch.9f608b0e0061@nixpkgs.nixlore.dev>
In-Reply-To: <567511@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511/commits/9f608b0e006171ff05687500092eae756a25b515
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar to #318290 but for documentation.

All instances of the old pattern were found using `rg '\}\/bin\/' -tmd`.
Some instances were deliberately left as-is, either because it does not
make sense to convert them, or because they were in release notes.
---
 .../special/makesetuphook.section.md          |  4 ++--
 .../trivial-build-helpers.chapter.md          | 10 ++++-----
 doc/languages-frameworks/beam.section.md      |  6 +++---
 .../emscripten.section.md                     |  2 +-
 doc/languages-frameworks/java.section.md      |  2 +-
 .../javascript.section.md                     |  2 +-
 doc/languages-frameworks/lisp.section.md      |  2 +-
 doc/languages-frameworks/lua.section.md       |  2 +-
 doc/languages-frameworks/maven.section.md     | 10 +++++----
 doc/languages-frameworks/ruby.section.md      |  6 +++---
 doc/packages/build-support.md                 | 10 ++++++---
 doc/packages/darwin-builder.section.md        |  2 +-
 doc/stdenv/multiple-output.chapter.md         |  4 ++--
 lib/types.nix                                 |  3 ++-
 .../sshfs-file-systems.section.md             |  2 +-
 .../services/desktop-managers/gnome.md        |  2 +-
 .../monitoring/prometheus/exporters.md        |  2 +-
 .../system/boot/loader/external/external.md   |  6 +++---
 pkgs/README.md                                | 16 ++++++++------
 pkgs/development/misc/resholve/README.md      | 21 ++++++++++---------
 20 files changed, 63 insertions(+), 51 deletions(-)

diff --git a/doc/build-helpers/special/makesetuphook.section.md b/doc/build-helpers/special/makesetuphook.section.md
index 0823851aa37e..8dcd54249213 100644
--- a/doc/build-helpers/special/makesetuphook.section.md
+++ b/doc/build-helpers/special/makesetuphook.section.md
@@ -25,8 +25,8 @@ pkgs.makeSetupHook
       pkgs.cowsay
     ];
     substitutions = {
-      shell = "${pkgs.bash}/bin/bash";
-      cowsay = "${pkgs.cowsay}/bin/cowsay";
+      shell = lib.getExe pkgs.bash;
+      cowsay = lib.getExe pkgs.cowsay;
     };
   }
   (
diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index 6bf75c8be1b2..5fcd825b30fb 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -15,7 +15,7 @@ Typically both the *attributes* and *script* arguments support this, simultaneou
 # Using `finalAttrs` in a build helper
 
 ```nix
-runCommand "hi" (finalAttrs: { passthru.exe = "${finalAttrs.finalPackage}/bin/hi"; }) ''
+runCommand "hi" (finalAttrs: { passthru.exe = lib.getExe' finalAttrs.finalPackage "hi"; }) ''
   mkdir -p $out/bin
   substitute ${./hi.foo} $out/bin/hi --replace-fail "@foo@" ${lib.getExe foo}
 ''
@@ -414,7 +414,7 @@ writeTextFile {
   executable = true;
   destination = "/some/subpath/my-cool-script";
   checkPhase = ''
-    ${pkgs.shellcheck}/bin/shellcheck $out/some/subpath/my-cool-script
+    ${lib.getExe pkgs.shellcheck} $out/some/subpath/my-cool-script
   '';
   meta = {
     license = pkgs.lib.licenses.cc0;
@@ -836,7 +836,7 @@ Runtime environment variables can be set with the `runtimeEnv` argument.
 ::: {.example #ex-writeShellApplication}
 # Usage of `writeShellApplication`
 
-The following shell application can refer to `curl` directly, rather than needing to write `${curl}/bin/curl`
+The following shell application can refer to `curl` directly, rather than needing to write `${lib.getExe curl}`
 
 ```nix
 writeShellApplication {
@@ -894,7 +894,7 @@ The result is equivalent to the output of `nix-store -q --requisites`.
 For example,
 
 ```nix
-writeClosure [ (writeScriptBin "hi" "${hello}/bin/hello") ]
+writeClosure [ (writeScriptBin "hi" (lib.getExe hello)) ]
 ```
 
 produces an output path `/nix/store/<hash>-runtime-deps` containing
@@ -920,7 +920,7 @@ This produces the equivalent of `nix-store -q --references`.
 For example,
 
 ```nix
-writeDirectReferencesToFile (writeScriptBin "hi" "${hello}/bin/hello")
+writeDirectReferencesToFile (writeScriptBin "hi" (lib.getExe hello))
 ```
 
 produces an output path `/nix/store/<hash>-runtime-references` containing
diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 8788740ab16d..43b9034fed78 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -299,13 +299,13 @@ in
       # Implied by DynamicUser, but just to emphasize due to RELEASE_TMP
       PrivateTmp = true;
       ExecStart = ''
-        ${release}/bin/${release_name} start
+        ${lib.getExe' release release_name} start
       '';
       ExecStop = ''
-        ${release}/bin/${release_name} stop
+        ${lib.getExe' release release_name} stop
       '';
       ExecReload = ''
-        ${release}/bin/${release_name} restart
+        ${lib.getExe' release release_name} restart
       '';
       Restart = "on-failure";
       RestartSec = 5;
diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
index 96b5ab0daca3..aaf464e878c7 100644
--- a/doc/languages-frameworks/emscripten.section.md
+++ b/doc/languages-frameworks/emscripten.section.md
@@ -86,7 +86,7 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
     libz.so.${old.version} -I . -o example.js
 
     echo "Using node to execute the test"
-    ${pkgs.nodejs}/bin/node ./example.js
+    ${lib.getExe pkgs.nodejs} ./example.js
 
     set +x
     if [ $? -ne 0 ]; then
diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index a69f7a16f268..cffa3779ea7d 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -72,7 +72,7 @@ script to run it using a JRE. You can use `makeWrapper` for this:
     runHook preInstall
 
     mkdir -p $out/bin
-    makeWrapper ${jre}/bin/java $out/bin/foo \
+    makeWrapper ${lib.getExe jre} $out/bin/foo \
       --add-flags "-cp $out/share/java/foo.jar org.foo.Main"
 
     runHook postInstall
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index ed1cf59945ac..bf28cdf5b2bd 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -62,7 +62,7 @@ Exceptions to this rule are:
   ```nix
   {
     patchedPackageJSON = final.runCommand "package.json" { } ''
-      ${jq}/bin/jq '.version = "0.4.0" |
+      ${lib.getExe jq} '.version = "0.4.0" |
         .devDependencies."@jsdoc/cli" = "^0.2.5"
         ${sonar-src}/package.json > $out
     '';
diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index 084a55924d66..bf5aa50bf6b9 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -59,7 +59,7 @@ Such a Lisp can be now used e.g. to compile your sources:
   buildPhase = ''
     runHook preBuild
 
-    ${sbcl'}/bin/sbcl --load my-build-file.lisp
+    ${lib.getExe sbcl'} --load my-build-file.lisp
 
     runHook postBuild
   '';
diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index f942d258e821..d2dd289ac484 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -213,7 +213,7 @@ The Nix expressions for the interpreters can be found in `pkgs/development/inter
 
 Each interpreter has the following attributes:
 
-- `interpreter`. Alias for `${pkgs.lua}/bin/lua`.
+- `interpreter`. Alias for `${lib.getExe pkgs.lua}`.
 - `buildEnv`. Function to build lua interpreter environments with extra packages bundled together. See section *lua.buildEnv function* for usage and documentation.
 - `withPackages`. Simpler interface to `buildEnv`.
 - `pkgs`. Set of Lua packages for that specific interpreter. The package set can be modified by overriding the interpreter and passing `packageOverrides`.
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index b61c256ff322..9733d75484d9 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -38,7 +38,7 @@ maven.buildMavenPackage (finalAttrs: {
     mkdir -p $out/bin $out/share/jd-cli
     install -Dm644 jd-cli/target/jd-cli.jar $out/share/jd-cli
 
-    makeWrapper ${jre}/bin/java $out/bin/jd-cli \
+    makeWrapper ${lib.getExe jre} $out/bin/jd-cli \
       --add-flags "-jar $out/share/jd-cli/jd-cli.jar"
 
     runHook postInstall
@@ -210,7 +210,7 @@ maven_4.buildMavenPackage (finalAttrs: {
     mkdir -p $out/bin $out/share/jd-cli
     install -Dm644 jd-cli/target/jd-cli.jar $out/share/jd-cli
 
-    makeWrapper ${jre}/bin/java $out/bin/jd-cli \
+    makeWrapper ${lib.getExe jre} $out/bin/jd-cli \
       --add-flags "-jar $out/share/jd-cli/jd-cli.jar"
 
     runHook postInstall
@@ -485,6 +485,7 @@ We make sure to provide this classpath to the `makeWrapper`.
 
 ```nix
 {
+  lib,
   stdenv,
   maven,
   callPackage,
@@ -520,7 +521,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 target/maven-demo-${finalAttrs.version}.jar $out/share/java
     # create a wrapper that will automatically set the classpath
     # this should be the paths from the dependency derivation
-    makeWrapper ${jre}/bin/java $out/bin/maven-demo \
+    makeWrapper ${lib.getExe jre} $out/bin/maven-demo \
           --add-flags "-classpath $out/share/java/maven-demo-${finalAttrs.version}.jar:''${classpath#:}" \
           --add-flags "Main"
 
@@ -577,6 +578,7 @@ We will modify the derivation above to add a symlink to our repository so that i
 
 ```nix
 {
+  lib,
   stdenv,
   maven,
   callPackage,
@@ -615,7 +617,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 target/maven-demo-${finalAttrs.version}.jar $out/share/java
     # create a wrapper that will automatically set the classpath
     # this should be the paths from the dependency derivation
-    makeWrapper ${jre}/bin/java $out/bin/maven-demo \
+    makeWrapper ${lib.getExe jre} $out/bin/maven-demo \
           --add-flags "-jar $out/share/java/maven-demo-${finalAttrs.version}.jar"
 
     runHook postInstall
diff --git a/doc/languages-frameworks/ruby.section.md b/doc/languages-frameworks/ruby.section.md
index 80234f05d4e6..15c2ab8bda12 100644
--- a/doc/languages-frameworks/ruby.section.md
+++ b/doc/languages-frameworks/ruby.section.md
@@ -173,7 +173,7 @@ let
     defaultGemConfig = pkgs.defaultGemConfig // {
       pg = attrs: {
         buildFlags = [
-          "--with-pg-config=${pkgs."postgresql_${pg_version}".pg_config}/bin/pg_config"
+          "--with-pg-config=${pkgs.lib.getExe' pkgs."postgresql_${pg_version}".pg_config "pg_config"}"
         ];
       };
     };
@@ -196,7 +196,7 @@ let
     gemConfig = pkgs.defaultGemConfig // {
       pg = attrs: {
         buildFlags = [
-          "--with-pg-config=${pkgs."postgresql_${pg_version}".pg_config}/bin/pg_config"
+          "--with-pg-config=${pkgs.lib.getExe' pkgs."postgresql_${pg_version}".pg_config "pg_config"}"
         ];
       };
     };
@@ -223,7 +223,7 @@ let
         defaultGemConfig = super.defaultGemConfig // {
           pg = attrs: {
             buildFlags = [
-              "--with-pg-config=${pkgs."postgresql_${pg_version}".pg_config}/bin/pg_config"
+              "--with-pg-config=${pkgs.lib.getExe' pkgs."postgresql_${pg_version}".pg_config "pg_config"}"
             ];
           };
         };
diff --git a/doc/packages/build-support.md b/doc/packages/build-support.md
index 1e4756d7f258..40c0b20ed361 100644
--- a/doc/packages/build-support.md
+++ b/doc/packages/build-support.md
@@ -12,19 +12,23 @@ It replaces strings in `src` as specified by the `substitutions` argument.
 In a build script, the line:
 
 ```bash
-substitute $infile $outfile --replace-fail @foo@ ${foopkg}/bin/foo
+substitute $infile $outfile --replace-fail @foo@ ${lib.getExe foopkg}
 ```
 
 is equivalent to:
 
 ```nix
-{ substitute, foopkg }:
+{
+  lib,
+  substitute,
+  foopkg,
+}:
 substitute {
   src = ./sourcefile.txt;
   substitutions = [
     "--replace"
     "@foo@"
-    "${foopkg}/bin/foo"
+    (lib.getExe foopkg)
   ];
 }
 ```
diff --git a/doc/packages/darwin-builder.section.md b/doc/packages/darwin-builder.section.md
index 1e07f9c6305e..516fbf476d96 100644
--- a/doc/packages/darwin-builder.section.md
+++ b/doc/packages/darwin-builder.section.md
@@ -196,7 +196,7 @@ running NixOS integration tests on the builder (macOS 15+, M3 or newer).
               ];
 
               launchd.daemons.darwin-builder = {
-                command = "${darwin-builder.config.system.build.macos-builder-installer}/bin/create-builder";
+                command = nixpkgs.lib.getExe darwin-builder.config.system.build.macos-builder-installer;
                 serviceConfig = {
                   KeepAlive = true;
                   RunAtLoad = true;
diff --git a/doc/stdenv/multiple-output.chapter.md b/doc/stdenv/multiple-output.chapter.md
index 9140f5a952b7..32825ce5f28d 100644
--- a/doc/stdenv/multiple-output.chapter.md
+++ b/doc/stdenv/multiple-output.chapter.md
@@ -48,9 +48,9 @@ There is a special handling of the `debug` output, described at [](#stdenv-separ
 
 ### “Binaries first” {#multiple-output-file-binaries-first-convention}
 
-A commonly adopted convention in `nixpkgs` is that executables provided by the package are contained within its first output. This convention allows the dependent packages to reference the executables provided by packages in a uniform manner. For instance, provided with the knowledge that the `perl` package contains a `perl` executable it can be referenced as `${pkgs.perl}/bin/perl` within a Nix derivation that needs to execute a Perl script.
+A commonly adopted convention in `nixpkgs` is that executables provided by the package are contained within its first output. This convention allows the dependent packages to reference the executables provided by packages in a uniform manner. For instance, provided with the knowledge that the `perl` package contains a `perl` executable it can be referenced as `lib.getExe pkgs.perl` (which points to `${pkgs.perl}/bin/perl`) within a Nix derivation that needs to execute a Perl script.
 
-The `glibc` package is a deliberate single exception to the “binaries first” convention. The `glibc` has `libs` as its first output allowing the libraries provided by `glibc` to be referenced directly (e.g. `${glibc}/lib/ld-linux-x86-64.so.2`). The executables provided by `glibc` can be accessed via its `bin` attribute (e.g. `${lib.getBin stdenv.cc.libc}/bin/ldd`).
+The `glibc` package is a deliberate single exception to the “binaries first” convention. The `glibc` has `libs` as its first output allowing the libraries provided by `glibc` to be referenced directly (e.g. `${glibc}/lib/ld-linux-x86-64.so.2`). The executables provided by `glibc` can be accessed via `lib.getExe' stdenv.cc.libc "ldd"` (which points to `${lib.getBin stdenv.cc.libc}/bin/ldd`).
 
 The reason for why `glibc` deviates from the convention is because referencing a library provided by `glibc` is a very common operation among Nix packages. For instance, third-party executables packaged by Nix are typically patched and relinked with the relevant version of `glibc` libraries from Nix packages (please see the documentation on [patchelf](https://github.com/NixOS/patchelf) for more details).
 
diff --git a/lib/types.nix b/lib/types.nix
index 8030f43b76fc..a72cf88a340f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -916,7 +916,8 @@ rec {
 
   /**
     A path that is contained in the Nix store. This can be a top-level store
-    path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.
+    path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`,
+    (or, more simply, `lib.getExe pkgs.hello`).
   */
   pathInStore = pathWith {
     inStore = true;
diff --git a/nixos/doc/manual/configuration/sshfs-file-systems.section.md b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
index 2c9b77b43aac..948d1321469b 100644
--- a/nixos/doc/manual/configuration/sshfs-file-systems.section.md
+++ b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
@@ -70,7 +70,7 @@ For example:
 {
   options = [
     (builtins.replaceStrings [ " " ] [ "\\040" ]
-      "ssh_command=${pkgs.openssh}/bin/ssh -v -L 8080:localhost:80"
+      "ssh_command=${lib.getExe pkgs.openssh} -v -L 8080:localhost:80"
     )
   ];
 
diff --git a/nixos/modules/services/desktop-managers/gnome.md b/nixos/modules/services/desktop-managers/gnome.md
index 114bd9e63124..97d29f7ae596 100644
--- a/nixos/modules/services/desktop-managers/gnome.md
+++ b/nixos/modules/services/desktop-managers/gnome.md
@@ -82,7 +82,7 @@ The following example uses `xmonad` window manager:
     {
       wmName = "xmonad";
       wmLabel = "XMonad";
-      wmCommand = "${pkgs.haskellPackages.xmonad}/bin/xmonad";
+      wmCommand = lib.getExe pkgs.haskellPackages.xmonad;
       enableGnomePanel = false;
     }
   ];
diff --git a/nixos/modules/services/monitoring/prometheus/exporters.md b/nixos/modules/services/monitoring/prometheus/exporters.md
index f0bff8154291..d355c4b2f443 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters.md
+++ b/nixos/modules/services/monitoring/prometheus/exporters.md
@@ -137,7 +137,7 @@ example:
         serviceConfig = {
           DynamicUser = false;
           ExecStart = ''
-            ${pkgs.prometheus-postfix-exporter}/bin/postfix_exporter \
+            ${lib.getExe pkgs.prometheus-postfix-exporter} \
               --web.listen-address ${cfg.listenAddress}:${toString cfg.port} \
               --web.telemetry-path ${cfg.telemetryPath} \
               ${lib.concatStringsSep " \\\n  " cfg.extraFlags}
diff --git a/nixos/modules/system/boot/loader/external/external.md b/nixos/modules/system/boot/loader/external/external.md
index 1982bdfe5d8b..14303d66c5ed 100644
--- a/nixos/modules/system/boot/loader/external/external.md
+++ b/nixos/modules/system/boot/loader/external/external.md
@@ -7,16 +7,16 @@ Some users may prefer to create advanced workflows around managing the bootloade
 You can replace the built-in bootloader support with your own tooling using the "external" bootloader option.
 
 Imagine you have created a new package called FooBoot.
-FooBoot provides a program at `${pkgs.fooboot}/bin/fooboot-install` which takes the system closure's path as its only argument and configures the system's bootloader.
+FooBoot provides a program at `${lib.getExe' pkgs.fooboot "fooboot-install"}` which takes the system closure's path as its only argument and configures the system's bootloader.
 
 You can enable FooBoot like this:
 
 ```nix
-{ pkgs, ... }:
+{ lib, pkgs, ... }:
 {
   boot.loader.external = {
     enable = true;
-    installHook = "${pkgs.fooboot}/bin/fooboot-install";
+    installHook = lib.getExe' pkgs.fooboot "fooboot-install";
   };
 }
 ```
diff --git a/pkgs/README.md b/pkgs/README.md
index 53454b3ce64b..068e39d7b405 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -767,14 +767,14 @@ For very simple tests, they can be written inline:
 
 ```nix
 # ... ,
-{ yq-go }:
+{ lib, yq-go }:
 
 buildGoModule rec {
   # …
 
   passthru.tests = {
     simple = runCommand "${pname}-test" { } ''
-      echo "test: 1" | ${yq-go}/bin/yq eval -j > $out
+      echo "test: 1" | ${lib.getExe yq-go} eval -j > $out
       [ "$(cat $out | tr -d $'\n ')" = '{"test":1}' ]
     '';
   };
@@ -850,7 +850,11 @@ stdenv.mkDerivation {
 Create `tests.nix` in the package directory:
 
 ```nix
-{ runCommand, phoronix-test-suite }:
+{
+  lib,
+  runCommand,
+  phoronix-test-suite,
+}:
 
 let
   inherit (phoronix-test-suite) pname version;
@@ -858,14 +862,14 @@ let
 in
 runCommand "${pname}-tests" { meta.timeout = 60; } ''
   # automatic initial setup to prevent interactive questions
-  ${phoronix-test-suite}/bin/phoronix-test-suite enterprise-setup >/dev/null
+  ${lib.getExe phoronix-test-suite} enterprise-setup >/dev/null
   # get version of installed program and compare with package version
-  if [[ `${phoronix-test-suite}/bin/phoronix-test-suite version` != *"${version}"*  ]]; then
+  if [[ `${lib.getExe phoronix-test-suite} version` != *"${version}"*  ]]; then
     echo "Error: program version does not match package version"
     exit 1
   fi
   # run dummy command
-  ${phoronix-test-suite}/bin/phoronix-test-suite dummy_module.dummy-command >/dev/null
+  ${lib.getExe phoronix-test-suite} dummy_module.dummy-command >/dev/null
   # needed for Nix to register the command as successful
   touch $out
 ''
diff --git a/pkgs/development/misc/resholve/README.md b/pkgs/development/misc/resholve/README.md
index f137cdbbcc65..6b0c8f6ff3c0 100644
--- a/pkgs/development/misc/resholve/README.md
+++ b/pkgs/development/misc/resholve/README.md
@@ -60,14 +60,14 @@ resholve.mkDerivation rec {
   dontBuild = true;
 
   installPhase = ''
-    sed -i '2i GOSS_PATH=${goss}/bin/goss' extras/dgoss/dgoss
+    sed -i '2i GOSS_PATH=${lib.getExe goss}' extras/dgoss/dgoss
     install -D extras/dgoss/dgoss $out/bin/dgoss
   '';
 
   solutions = {
     default = {
       scripts = [ "bin/dgoss" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = lib.getExe bash;
       inputs = [
         coreutils
         gnused
@@ -107,7 +107,7 @@ trivial, so I'll also link to some real-world examples:
     resholve.writeScript "name"
       {
         inputs = [ file ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = lib.getExe bash;
       }
       ''
         echo "Hello"
@@ -117,7 +117,7 @@ trivial, so I'll also link to some real-world examples:
     resholve.writeScriptBin "name"
       {
         inputs = [ file ];
-        interpreter = "${bash}/bin/bash";
+        interpreter = lib.getExe bash;
       }
       ''
         echo "Hello"
@@ -134,6 +134,7 @@ trivial for now. If you have a real usage that you find helpful, please PR it.
 
 ```nix
 {
+  lib,
   stdenv,
   resholve,
   module1,
@@ -149,7 +150,7 @@ stdenv.mkDerivation {
     install conjure.sh $out/bin/conjure.sh
     ${resholve.phraseSolution "conjure" {
       scripts = [ "bin/conjure.sh" ];
-      interpreter = "${bash}/bin/bash";
+      interpreter = lib.getExe bash;
       inputs = [ module1 ];
       fake = {
         external = [
@@ -307,26 +308,26 @@ do it piecemeal:
 
 ```nix
 {
-  # --execer 'cannot:${openssl.bin}/bin/openssl can:${openssl.bin}/bin/c_rehash'
+  # --execer 'cannot:${lib.getExe openssl} can:${lib.getExe' openssl "c_rehash"}'
   execer = [
     /*
       This is the same verdict binlore will
       come up with. It's a no-op just to demo
       how to fiddle lore via the Nix API.
     */
-    "cannot:${openssl.bin}/bin/openssl"
+    "cannot:${lib.getExe openssl}"
     # different verdict, but not used
-    "can:${openssl.bin}/bin/c_rehash"
+    "can:${lib.getExe' openssl "c_rehash"}"
   ];
 
-  # --wrapper '${gnugrep}/bin/egrep:${gnugrep}/bin/grep'
+  # --wrapper '${lib.getExe' gnugrep "egrep"}:${lib.getExe gnugrep}'
   wrapper = [
     /*
       This is the same verdict binlore will
       come up with. It's a no-op just to demo
       how to fiddle lore via the Nix API.
     */
-    "${gnugrep}/bin/egrep:${gnugrep}/bin/grep"
+    "${lib.getExe' gnugrep "egrep"}:${lib.getExe gnugrep}"
   ];
 }
 ```
