From: "Eman Resu" <ellakalle6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "stdenv: run pre/post hooks automatically"
Date: Sun, 18 Oct 2026 17:50:32 +0000
Message-ID: <575684.patch.ab5bb3a44591@nixpkgs.nixlore.dev>
In-Reply-To: <575684@nixpkgs.nixlore.dev>
References: <575684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575684/commits/ab5bb3a4459118210758aa2c0608eae52cb66455
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/lib-function-docs.nix         |  6 +++
 doc/doc-support/package.nix                   |  8 ++++
 doc/hooks/memcached-test-hook.section.md      | 13 ++++++
 doc/hooks/postgresql-test-hook.section.md     | 11 +++++
 doc/hooks/redis-test-hook.section.md          | 13 ++++++
 doc/languages-frameworks/agda.section.md      |  4 ++
 doc/languages-frameworks/dlang.section.md     |  2 +
 .../emscripten.section.md                     | 31 +++++++++++++-
 doc/languages-frameworks/java.section.md      | 10 +++++
 .../javascript.section.md                     |  4 ++
 doc/languages-frameworks/lisp.section.md      |  4 ++
 doc/languages-frameworks/maven.section.md     | 40 +++++++++++++++++++
 doc/languages-frameworks/python.section.md    |  4 ++
 doc/languages-frameworks/swift.section.md     | 12 ++++++
 doc/languages-frameworks/texlive.section.md   | 14 +++++++
 doc/packages/weechat.section.md               |  4 ++
 doc/stdenv/stdenv.chapter.md                  | 10 +++++
 pkgs/README.md                                |  1 +
 pkgs/build-support/fetchurl/builder.sh        |  1 -
 .../python/hooks/conda-unpack-hook.sh         |  2 +-
 .../python/hooks/egg-unpack-hook.sh           |  2 +-
 .../python/hooks/wheel-unpack-hook.sh         |  2 +-
 .../python-modules/granian/default.nix        |  6 +--
 pkgs/stdenv/generic/setup.sh                  | 17 --------
 24 files changed, 194 insertions(+), 27 deletions(-)

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index 9af20daf1340..855cd6d0e3da 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -18,4 +18,10 @@ stdenvNoCC.mkDerivation {
     mkdir -p $out
     nixdoc --manifest ${../function-catalog.json} --root src --output $out/lib-functions.json
   '';
+
+  installPhase = ''
+    runHook preInstall
+
+    runHook postInstall
+  '';
 }
diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 78c232159324..5533a4ca38c9 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -86,6 +86,8 @@ stdenvNoCC.mkDerivation (
     '';
 
     buildPhase = ''
+      runHook preBuild
+
       substituteInPlace ./languages-frameworks/python.section.md \
         --subst-var-by python-interpreter-table "$(<"${pythonInterpreterTable}")"
 
@@ -121,9 +123,13 @@ stdenvNoCC.mkDerivation (
         --no-navheader \
         manual.md \
         out/index.html
+
+      runHook postBuild
     '';
 
     installPhase = ''
+      runHook preInstall
+
       dest="$out/share/doc/nixpkgs"
       mkdir -p "$(dirname "$dest")"
       mv out "$dest"
@@ -136,6 +142,8 @@ stdenvNoCC.mkDerivation (
       mkdir -p $out/nix-support/
       echo "doc manual $dest index.html" >> $out/nix-support/hydra-build-products
       echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
+
+      runHook postInstall
     '';
 
     passthru = {
diff --git a/doc/hooks/memcached-test-hook.section.md b/doc/hooks/memcached-test-hook.section.md
index d0a38521df0c..6575d33b7e05 100644
--- a/doc/hooks/memcached-test-hook.section.md
+++ b/doc/hooks/memcached-test-hook.section.md
@@ -13,6 +13,19 @@ stdenv.mkDerivation {
 }
 ```
 
+If you use a custom `checkPhase`, remember to add the `runHook` calls:
+```nix
+{
+  checkPhase = ''
+    runHook preCheck
+
+    # ... your tests
+
+    runHook postCheck
+  '';
+}
+```
+
 ## Variables {#sec-memcachedTestHook-variables}
 
 Bash-only variables:
diff --git a/doc/hooks/postgresql-test-hook.section.md b/doc/hooks/postgresql-test-hook.section.md
index e91f1f880f95..96917192c521 100644
--- a/doc/hooks/postgresql-test-hook.section.md
+++ b/doc/hooks/postgresql-test-hook.section.md
@@ -20,6 +20,17 @@ stdenv.mkDerivation {
 }
 ```
 
+If you use a custom `checkPhase`, remember to add the `runHook` calls:
+```nix
+checkPhase ''
+  runHook preCheck
+
+  # ... your tests
+
+  runHook postCheck
+''
+```
+
 ## Variables {#sec-postgresqlTestHook-variables}
 
 The hook logic will read a number of variables and set them to a default value if unset or empty.
diff --git a/doc/hooks/redis-test-hook.section.md b/doc/hooks/redis-test-hook.section.md
index cfcce2026dd3..3f5b0ba737d1 100644
--- a/doc/hooks/redis-test-hook.section.md
+++ b/doc/hooks/redis-test-hook.section.md
@@ -17,6 +17,19 @@ stdenv.mkDerivation {
 }
 ```
 
+If you use a custom `checkPhase`, remember to add the `runHook` calls:
+```nix
+{
+  checkPhase = ''
+    runHook preCheck
+
+    # ... your tests
+
+    runHook postCheck
+  '';
+}
+```
+
 ## Variables {#sec-redisTestHook-variables}
 
 The hook logic will read the following variables and set them to a default value if unset or empty.
diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
index c86ae7aa1d3b..9f19229fac05 100644
--- a/doc/languages-frameworks/agda.section.md
+++ b/doc/languages-frameworks/agda.section.md
@@ -216,8 +216,12 @@ mkDerivation {
   libraryName = "IAL-1.3";
 
   buildPhase = ''
+    runHook preBuild
+
     patchShebangs find-deps.sh
     make
+
+    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/dlang.section.md b/doc/languages-frameworks/dlang.section.md
index 693d0ce113f2..34106e5cce14 100644
--- a/doc/languages-frameworks/dlang.section.md
+++ b/doc/languages-frameworks/dlang.section.md
@@ -35,7 +35,9 @@ buildDubPackage rec {
   ];
 
   installPhase = ''
+    runHook preInstall
     install -Dm755 btdu -t $out/bin
+    runHook postInstall
   '';
 }
 ```
diff --git a/doc/languages-frameworks/emscripten.section.md b/doc/languages-frameworks/emscripten.section.md
index c0b183fe5b09..aaf464e878c7 100644
--- a/doc/languages-frameworks/emscripten.section.md
+++ b/doc/languages-frameworks/emscripten.section.md
@@ -48,23 +48,36 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
   configurePhase = ''
     # FIXME: Some tests require writing at $HOME
     HOME=$TMPDIR
+    runHook preConfigure
 
     #export EMCC_DEBUG=2
     emconfigure ./configure --prefix=$out --shared
+
+    runHook postConfigure
   '';
 
   dontStrip = true;
   outputs = [ "out" ];
 
   buildPhase = ''
+    runHook preBuild
+
     emmake make
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     emmake make install
+
+    runHook postInstall
   '';
 
   checkPhase = ''
+    runHook preCheck
+
     echo "================= testing zlib using node ================="
 
     echo "Compiling a custom test"
@@ -83,6 +96,8 @@ One advantage is that when `pkgs.zlib` is updated, it will automatically update
       echo "it seems to work! very good."
     fi
     echo "================= /testing zlib using node ================="
+
+    runHook postCheck
   '';
 
   postPatch = pkgs.lib.optionalString pkgs.stdenv.hostPlatform.isDarwin ''
@@ -130,6 +145,8 @@ pkgs.buildEmscriptenPackage {
   };
 
   configurePhase = ''
+    runHook preConfigure
+
     rm -f fastXmlLint.js*
     # a fix for ERROR:root:For asm.js, TOTAL_MEMORY must be a multiple of 16MB, was 234217728
     # https://gitlab.com/odfplugfest/xmlmirror/issues/8
@@ -139,10 +156,16 @@ pkgs.buildEmscriptenPackage {
     sed -e "s/\$(JSONC_LDFLAGS) \$(ZLIB_LDFLAGS) \$(LIBXML20_LDFLAGS)/\$(JSONC_LDFLAGS) \$(LIBXML20_LDFLAGS) \$(ZLIB_LDFLAGS) /g" -i Makefile.emEnv
     # https://gitlab.com/odfplugfest/xmlmirror/issues/11
     sed -e "s/-o fastXmlLint.js/-s EXTRA_EXPORTED_RUNTIME_METHODS='[\"ccall\", \"cwrap\"]' -o fastXmlLint.js/g" -i Makefile.emEnv
+
+    runHook postConfigure
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     make -f Makefile.emEnv
+
+    runHook postBuild
   '';
 
   outputs = [
@@ -151,6 +174,8 @@ pkgs.buildEmscriptenPackage {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share
     mkdir -p $doc/share/${name}
 
@@ -164,10 +189,14 @@ pkgs.buildEmscriptenPackage {
     cp *.json $out/share
     cp *.rng $out/share
     cp README.md $doc/share/${name}
+
+    runHook postInstall
   '';
 
   checkPhase = ''
-    ...
+    runHook preCheck
+
+    runHook postCheck
   '';
 }
 ```
diff --git a/doc/languages-frameworks/java.section.md b/doc/languages-frameworks/java.section.md
index 6be7378af30a..cffa3779ea7d 100644
--- a/doc/languages-frameworks/java.section.md
+++ b/doc/languages-frameworks/java.section.md
@@ -18,12 +18,18 @@ stdenv.mkDerivation {
   ];
 
   buildPhase = ''
+    runHook preBuild
     ant # build the project using ant
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     # copy generated jar file(s) to an appropriate location in $out
     install -Dm644 build/foo.jar $out/share/java/foo.jar
+
+    runHook postInstall
   '';
 }
 ```
@@ -63,9 +69,13 @@ script to run it using a JRE. You can use `makeWrapper` for this:
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     makeWrapper ${lib.getExe jre} $out/bin/foo \
       --add-flags "-cp $out/share/java/foo.jar org.foo.Main"
+
+    runHook postInstall
   '';
 }
 ```
diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 1cd59967d12d..bf28cdf5b2bd 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -440,7 +440,11 @@ For these projects, build with `pnpm --filter=<pnpm workspace name> build`, beca
 ```nix
 {
   buildPhase = ''
+    runHook preBuild
+
     pnpm --filter=@astrojs/language-server build
+
+    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/lisp.section.md b/doc/languages-frameworks/lisp.section.md
index 57fb7718d15c..bf5aa50bf6b9 100644
--- a/doc/languages-frameworks/lisp.section.md
+++ b/doc/languages-frameworks/lisp.section.md
@@ -57,7 +57,11 @@ Such a Lisp can be now used e.g. to compile your sources:
 ```nix
 {
   buildPhase = ''
+    runHook preBuild
+
     ${lib.getExe sbcl'} --load my-build-file.lisp
+
+    runHook postBuild
   '';
 }
 ```
diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index 65861891f71c..9733d75484d9 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -33,11 +33,15 @@ maven.buildMavenPackage (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/jd-cli
     install -Dm644 jd-cli/target/jd-cli.jar $out/share/jd-cli
 
     makeWrapper ${lib.getExe jre} $out/bin/jd-cli \
       --add-flags "-jar $out/share/jd-cli/jd-cli.jar"
+
+    runHook postInstall
   '';
 
   meta = {
@@ -201,11 +205,15 @@ maven_4.buildMavenPackage (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin $out/share/jd-cli
     install -Dm644 jd-cli/target/jd-cli.jar $out/share/jd-cli
 
     makeWrapper ${lib.getExe jre} $out/bin/jd-cli \
       --add-flags "-jar $out/share/jd-cli/jd-cli.jar"
+
+    runHook postInstall
   '';
 
   meta = {
@@ -350,16 +358,24 @@ stdenv.mkDerivation {
   buildInputs = [ maven ];
   src = ./.; # or fetchFromGitHub, cleanSourceWith, etc
   buildPhase = ''
+    runHook preBuild
+
     mvn package -Dmaven.repo.local=$out
+
+    runHook postBuild
   '';
 
   # keep only *.{pom,jar,sha1,nbm} and delete all ephemeral files with lastModified timestamps inside
   installPhase = ''
+    runHook preInstall
+
     find $out -type f \
       -name \*.lastUpdated -or \
       -name resolver-status.properties -or \
       -name _remote.repositories \
       -delete
+
+    runHook postInstall
   '';
 
   # don't do any fixup
@@ -415,12 +431,20 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ maven ];
 
   buildPhase = ''
+    runHook preBuild
+
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm644 target/${finalAttrs.pname}-${finalAttrs.version}.jar $out/share/java
+
+    runHook postInstall
   '';
 })
 ```
@@ -480,11 +504,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ maven ];
 
   buildPhase = ''
+    runHook preBuild
+
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
 
     classpath=$(find ${repository} -name "*.jar" -printf ':%h/%f');
@@ -494,6 +524,8 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper ${lib.getExe jre} $out/bin/maven-demo \
           --add-flags "-classpath $out/share/java/maven-demo-${finalAttrs.version}.jar:''${classpath#:}" \
           --add-flags "Main"
+
+    runHook postInstall
   '';
 })
 ```
@@ -566,11 +598,17 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ maven ];
 
   buildPhase = ''
+    runHook preBuild
+
     echo "Using repository ${repository}"
     mvn --offline -Dmaven.repo.local=${repository} package;
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
 
     # create a symbolic link for the repository directory
@@ -581,6 +619,8 @@ stdenv.mkDerivation (finalAttrs: {
     # this should be the paths from the dependency derivation
     makeWrapper ${lib.getExe jre} $out/bin/maven-demo \
           --add-flags "-jar $out/share/java/maven-demo-${finalAttrs.version}.jar"
+
+    runHook postInstall
   '';
 })
 ```
diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index c164698a4e14..3ad93703b9b7 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1361,7 +1361,11 @@ test run would be:
 {
   nativeCheckInputs = [ pytest ];
   checkPhase = ''
+    runHook preCheck
+
     pytest
+
+    runHook postCheck
   '';
 }
 ```
diff --git a/doc/languages-frameworks/swift.section.md b/doc/languages-frameworks/swift.section.md
index 9767cc87bf40..d1e0d8496ee6 100644
--- a/doc/languages-frameworks/swift.section.md
+++ b/doc/languages-frameworks/swift.section.md
@@ -143,16 +143,24 @@ stdenv.mkDerivation (finalAttrs: {
   # The helper provides a configure snippet that will prepare all dependencies
   # in the correct place, where SwiftPM expects them.
   configurePhase = ''
+    runHook preConfigure
+
     ${generated.configure}
+
+    runHook postConfigure
   '';
 
   installPhase = ''
+    runHook preInstall
+
     # This is a special function that invokes swiftpm to find the location
     # of the binaries it produced.
     binPath="$(swiftpmBinPath)"
     # Now perform any installation steps.
     mkdir -p $out/bin
     cp $binPath/myproject $out/bin/
+
+    runHook postInstall
   '';
 })
 ```
@@ -186,12 +194,16 @@ A special function `swiftpmMakeMutable` is available to replace the symlink with
 ```nix
 {
   configurePhase = ''
+    runHook preConfigure
+
     ${generated.configure}
 
     # Replace the dependency symlink with a writable copy.
     swiftpmMakeMutable swift-crypto
     # Now apply a patch.
     patch -p1 -d .build/checkouts/swift-crypto -i ${./some-fix.patch}
+
+    runHook postConfigure
   '';
 }
 ```
diff --git a/doc/languages-frameworks/texlive.section.md b/doc/languages-frameworks/texlive.section.md
index 0e10b1328ecc..391cb48633c3 100644
--- a/doc/languages-frameworks/texlive.section.md
+++ b/doc/languages-frameworks/texlive.section.md
@@ -69,7 +69,9 @@ There is a TeX Live packaging that lives entirely under attribute `texlive`.
     inherit (finalAttrs.src) pname version;
 
     installPhase = ''
+      runHook preInstall
       install -Dm644 $src/fonts/opentype/nowacki/iwona/*.otf -t $out/share/fonts/opentype
+      runHook postInstall
     '';
   })
   ```
@@ -116,9 +118,13 @@ let
     ];
 
     unpackPhase = ''
+      runHook preUnpack
+
       for _src in $srcs; do
         cp "$_src" $(stripHash "$_src")
       done
+
+      runHook postUnpack
     '';
 
     nativeBuildInputs = [
@@ -140,14 +146,20 @@ let
     dontConfigure = true;
 
     buildPhase = ''
+      runHook preBuild
+
       # Generate the style files
       latex foiltex.ins
 
       # Generate the documentation
       latexmk -pdf foiltex.dtx
+
+      runHook postBuild
     '';
 
     installPhase = ''
+      runHook preInstall
+
       path="$tex/tex/latex/foiltex"
       mkdir -p "$path"
       cp *.{cls,def,clo,sty} "$path/"
@@ -155,6 +167,8 @@ let
       path="$texdoc/doc/tex/latex/foiltex"
       mkdir -p "$path"
       cp *.pdf "$path/"
+
+      runHook postInstall
     '';
 
     meta = {
diff --git a/doc/packages/weechat.section.md b/doc/packages/weechat.section.md
index 6ba6a188522a..60e99302879a 100644
--- a/doc/packages/weechat.section.md
+++ b/doc/packages/weechat.section.md
@@ -112,9 +112,13 @@ stdenv.mkDerivation {
     "bar.lua"
   ];
   installPhase = ''
+    runHook preInstall
+
     mkdir $out/share
     cp foo.py $out/share
     cp bar.lua $out/share
+
+    runHook postInstall
   '';
 }
 ```
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index 925b1afe1bf6..24ebe31d45f4 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -57,12 +57,20 @@ stdenv.mkDerivation {
   # ...
 
   buildPhase = ''
+    runHook preBuild
+
     gcc foo.c -o foo
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp foo $out/bin
+
+    runHook postInstall
   '';
 }
 ```
@@ -589,6 +597,8 @@ This generic command either invokes a script at *buildCommandPath*, or a *buildC
 
 Each phase can be overridden in its entirety either by setting the environment variable `namePhase` to a string containing some shell commands to be executed, or by redefining the shell function `namePhase`. The former is convenient to override a phase from the derivation, while the latter is convenient from a build script. However, typically one only wants to *add* some commands to a phase, e.g. by defining `postInstall` or `preFixup`, as skipping some of the default actions may have unexpected consequences. The default script for each phase is defined in the file `pkgs/stdenv/generic/setup.sh`.
 
+When overriding a phase, for example `installPhase`, it is important to start with `runHook preInstall` and end it with `runHook postInstall`, otherwise `preInstall` and `postInstall` will not be run. Even if you don't use them directly, it is good practice to do so anyways for downstream users who would want to add a `postInstall` by overriding your derivation.
+
 While inside an interactive `nix-shell`, if you wanted to run all phases in the order they would be run in an actual build, you can invoke `genericBuild` yourself.
 
 ### Controlling phases {#ssec-controlling-phases}
diff --git a/pkgs/README.md b/pkgs/README.md
index 38bb8d25c04c..068e39d7b405 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1275,6 +1275,7 @@ Sample template for a new package review is provided below.
 - [ ] source is fetched using the appropriate function
 - [ ] the motives for any special packaging choices are documented
 - [ ] the list of `phases` is not overridden
+- [ ] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
 - [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
 - [ ] patches that are remotely available are fetched rather than vendored
 
diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
index e1e9772cfb8c..9a5a8e2f7987 100644
--- a/pkgs/build-support/fetchurl/builder.sh
+++ b/pkgs/build-support/fetchurl/builder.sh
@@ -85,7 +85,6 @@ finish() {
     if [ -z "$skipPostFetch" ]; then
         runHook postFetch
     fi
-    runHookDone[postFetch]=1
 
     exit 0
 }
diff --git a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
index f90ccc1d42bc..b9d13fe1ee10 100644
--- a/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/conda-unpack-hook.sh
@@ -8,7 +8,7 @@ condaUnpackPhase() {
     # use lbzip2 for parallel decompression (bz2 is slow)
     lbzip2 -dc -n $NIX_BUILD_CORES $src | tar --exclude='info' -x
 
-    runHookDone[postUnpack]=1 # Calls find...?
+    # runHook postUnpack # Calls find...?
     echo "Finished executing condaUnpackPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
index 8fb33194b6ca..25d099bfc5ef 100644
--- a/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/egg-unpack-hook.sh
@@ -7,7 +7,7 @@ eggUnpackPhase() {
 
     cp "$src" "$(stripHash "$src")"
 
-    runHookDone[postUnpack]=1 # Calls find...?
+    # runHook postUnpack # Calls find...?
     echo "Finished executing eggUnpackPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
index 4b81cb3b6eb9..d15ec0412c25 100644
--- a/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/wheel-unpack-hook.sh
@@ -8,7 +8,7 @@ wheelUnpackPhase() {
     mkdir -p dist
     cp "$src" "dist/$(stripHash "$src")"
 
-    runHookDone[postUnpack]=1 # Calls find...?
+    # runHook postUnpack # Calls find...?
     echo "Finished executing wheelUnpackPhase"
 }
 
diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 70843e0b3eba..2a1b0745899b 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -112,13 +112,9 @@ buildPythonPackage rec {
     # overridePythonAttrs is not available in finalAttrs.finalPackage
     pytest = granian.overridePythonAttrs {
       pname = "granian-with-check-phase";
-
-      preHook = ''
-        runHookDone[preBuild]=1
-      '';
-
       # skip repeat build
       buildPhase = ''
+        # runHook preBuild
         die() { echo >&2 "$@"; exit 1; }
         [[ ! -d dist ]] || die "ERROR: dist/ found at start of buildPhase"
         cp -r ${granian.dist} dist
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 022b63e6a93f..eed3f63d6144 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -195,25 +195,12 @@ _logHook() {
 ######################################################################
 # Hook handling.
 
-# Keep track if pre/post hook was already run, so whether the package uses
-# explicit "runHook" or not, hook runs exactly one. In rare cases when
-# derivation needs to skip particular hook or run it multiple times, it can
-# manipulate this hashmap directly.
-declare -A runHookDone
-
 # Run all hooks with the specified name in the order in which they
 # were added, stopping if any fails (returns a non-zero exit
 # code). The hooks for <hookName> are the shell function or variable
 # <hookName>, and the values of the shell array ‘<hookName>Hooks’.
 runHook() {
     local hookName="$1"
-    if [[ "$hookName" =~ ^(pre|post)[a-zA-Z] ]]; then
-        if [[ -v runHookDone[$hookName] ]] ; then
-            return 0
-        fi
-        runHookDone[$hookName]=1
-    fi
-
     shift
     local hooksSlice="${hookName%Hook}Hooks[@]"
 
@@ -1771,14 +1758,10 @@ runPhase() {
     local startTime endTime
     startTime=$(date +"%s")
 
-    [[ "$curPhase" =~ ^(.*)Phase$ ]] && runHook "pre${BASH_REMATCH[1]^}"
-
     # Evaluate the variable named $curPhase if it exists, otherwise the
     # function named $curPhase.
     eval "${!curPhase:-$curPhase}"
 
-    [[ "$curPhase" =~ ^(.*)Phase$ ]] && runHook "post${BASH_REMATCH[1]^}"
-
     endTime=$(date +"%s")
 
     showPhaseFooter "$curPhase" "$startTime" "$endTime"
