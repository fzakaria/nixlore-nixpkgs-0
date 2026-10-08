From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.crowdanki: init at 0.9.6
Date: Thu, 08 Oct 2026 20:10:43 +0000
Message-ID: <567116.rc4223647135@nixpkgs.nixlore.dev>
In-Reply-To: <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
References: <567116@nixpkgs.nixlore.dev> <567116.patch.55e8f55a0cee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116#discussion_r4223647135
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/crowdanki/default.nix b/pkgs/by-name/an/anki/addons/crowdanki/default.nix
> @@ -0,0 +1,43 @@
> +{
> +  lib,
> +  anki-utils,
> +  fetchFromGitHub,
> +  python3,
> +}:
> +let
> +  pythonEnv = python3.withPackages (

So the Python version matches Anki, use `anki.python.withPackages`. The Python version isn't currently in Anki's passthru, so you'll have to add it in a separate commit. Here's a diff for that:

```
diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index d53ca31f1ce4..4b934a58628d 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -15,7 +15,6 @@
   jq,
   protobuf_31,
   python3,
-  python3Packages,
   qt6,
   rsync,
   rustPlatform,
@@ -36,6 +35,7 @@
 
 let
   yarn-berry = yarn-berry_4;
+  python = python3;
 
   pname = "anki";
   version = "26.08";
@@ -45,7 +45,7 @@ let
   cargoHash = "sha256-LQ5uD86ZOKXy9vGbTqPBi3Q57PZEjwQkbHR94QAIVMg=";
   yarnHash = "sha256-mpHGclmQxFqiIuZWFTOYBKQW24ugSVhQiYMTmyyk/n4=";
   pythonDeps =
-    with python3Packages;
+    with python.pkgs;
     [
       # anki (pylib) runtime deps
       decorator
@@ -136,7 +136,7 @@ let
   );
 in
 
-python3Packages.buildPythonApplication (finalAttrs: {
+python.pkgs.buildPythonApplication (finalAttrs: {
   pyproject = false;
   inherit pname version;
 
@@ -183,7 +183,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     jq
     ninja
     nodejs
-    python3Packages.mypy-protobuf
+    python.pkgs.mypy-protobuf
     qt6.wrapQtAppsHook
     rsync
     rustPlatform.cargoSetupHook
@@ -203,7 +203,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
 
-  nativeCheckInputs = with python3Packages; [
+  nativeCheckInputs = with python.pkgs; [
     pytest
     pytest-mock
     mock
@@ -232,7 +232,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     OFFLINE_BUILD = "1";
     NODE_BINARY = lib.getExe nodejs;
     PROTOC_BINARY = lib.getExe protobuf_31;
-    PYTHON_BINARY = lib.getExe python3;
+    PYTHON_BINARY = lib.getExe python;
     UV_BINARY = lib.getExe uv;
     UV_NO_MANAGED_PYTHON = "1";
     UV_SYSTEM_PYTHON = true;
@@ -248,7 +248,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mkdir -p out/pylib/anki .git
 
     echo ${builtins.substring 0 8 rev} > out/buildhash
-    echo ${python3.version} > .python-version
+    echo ${python.version} > .python-version
 
     # Setup the python environment.
     # We use nixpkgs python packages (via UV_FIND_LINKS), whose versions may
@@ -271,14 +271,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # anki's build tooling expects python and protoc-gen-mypy in pyenv
     mkdir -p ./out/pyenv/bin
     ln -sf $PYTHON_BINARY ./out/pyenv/bin/python
-    ln -sf ${lib.getExe python3Packages.mypy-protobuf} ./out/pyenv/bin/protoc-gen-mypy
+    ln -sf ${lib.getExe python.pkgs.mypy-protobuf} ./out/pyenv/bin/protoc-gen-mypy
 
     mv node_modules out
 
     # And finally build
     patchShebangs ./ninja
 
-    export PYTHONPATH=$PYTHONPATH:$PWD/out/pyenv/${python3.sitePackages}
+    export PYTHONPATH=$PYTHONPATH:$PWD/out/pyenv/${python.sitePackages}
     # Necessary for yarn to not complain about 'corepack'
     jq 'del(.packageManager)' package.json > package.json.tmp && mv package.json.tmp package.json
     YARN_BINARY="${lib.getExe noInstallYarn}" PIP_USER=1 \
@@ -307,7 +307,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     in
     ''
       runHook preCheck
-      export PYTHONPATH=$PYTHONPATH:$PWD/out/pyenv/${python3.sitePackages}
+      export PYTHONPATH=$PYTHONPATH:$PWD/out/pyenv/${python.sitePackages}
       ANKI_TEST_MODE=1 PYTHONPATH=$PYTHONPATH:$PWD/out/pylib \
         pytest -p no:cacheprovider pylib/tests -k ${disabledTestsString}
       ANKI_TEST_MODE=1 PYTHONPATH=$PYTHONPATH:$PWD/out/pylib:$PWD/pylib:$PWD/out/qt \
@@ -345,11 +345,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
       ${lib.optionalString stdenv.hostPlatform.isLinux ''"''${gappsWrapperArgs[@]}"''}
       "''${qtWrapperArgs[@]}"
       --prefix PATH ':' "${lame}/bin:${mpv-unwrapped}/bin"
-      --prefix PYTHONPATH ':' "$lib/${python3.sitePackages}"
+      --prefix PYTHONPATH ':' "$lib/${python.sitePackages}"
     )
   '';
 
   passthru = {
+    inherit python;
     withAddons = ankiAddons: callPackage ./with-addons.nix { inherit ankiAddons; };
     tests.anki-sync-server = nixosTests.anki-sync-server;
   };

```
