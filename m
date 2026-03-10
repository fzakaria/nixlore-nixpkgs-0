From: "NullString1" <kernd2005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objection: fix missing android dependencies and objection agent
Date: Tue, 10 Mar 2026 13:32:56 +0000
Message-ID: <498541.patch.707bac656942@nixpkgs.nixlore.dev>
In-Reply-To: <498541@nixpkgs.nixlore.dev>
References: <498541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498541/commits/707bac656942f208a473fae51c9b1d0a695e2eb4
X-GitHub-Login: NullString1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objection/package.nix | 120 ++++++++++++++++++++++++--
 1 file changed, 113 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
index c2c445f742ca..08b5f65a2bc6 100644
--- a/pkgs/by-name/ob/objection/package.nix
+++ b/pkgs/by-name/ob/objection/package.nix
@@ -2,14 +2,20 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchurl,
   frida-tools,
+  apktool,
+  aapt,
+  apksigner,
+  android-tools,
+  androidenv,
+  makeWrapper,
+  buildNpmPackage,
+  stdenv,
 }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "objection";
+let
+  androidComposition = androidenv.composeAndroidPackages { };
   version = "1.12.4";
-  pyproject = true;
-
   src = fetchFromGitHub {
     owner = "sensepost";
     repo = "objection";
@@ -17,16 +23,98 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-sXMhLwTsksLRFBGEsKSmDaD0+uDugz2U3yn50rHFbnQ=";
   };
 
+  fridaVersion = "17.5.1";
+
+  supportedPlatforms = {
+    x86_64-linux = {
+      fridaArch = "linux-x64";
+      fridaHash = "sha256-g7uZs/fUwraIu6SZaU9kGGVuzD/nyqmXHVp0zL3jhdY=";
+    };
+    aarch64-linux = {
+      fridaArch = "linux-arm64";
+      fridaHash = "sha256-BsCgpHS3IFMPciu9hsdu9vWwKu+pon+EtqF10NO1EAc=";
+    };
+    armv7l-linux = {
+      fridaArch = "linux-armv7l";
+      fridaHash = "sha256-mNl+kP+9a4AC2Tf1SM7mYL5b+j4pPz+E9R88JjLgifE=";
+    };
+    i686-linux = {
+      fridaArch = "linux-ia32";
+      fridaHash = "sha256-vLwf+EwWNDLznda8J+xVqp8XmuivdZ0VKgISR9YoQR0=";
+    };
+    x86_64-darwin = {
+      fridaArch = "darwin-x64";
+      fridaHash = "sha256-raODa/EHRpMYNwFK9gxTXWrxnx1G1IbKTKV1343MTm8=";
+    };
+    aarch64-darwin = {
+      fridaArch = "darwin-arm64";
+      fridaHash = "sha256-mR6HM9rmRmXhWqXA0GC4Xkdj9KVSthhtvMAzijE+j5c=";
+    };
+    x86_64-freebsd = {
+      fridaArch = "freebsd-x64";
+      fridaHash = "sha256-ddvUtdZJdVH9O7np04ayB/Nebxq4Raw0eAQJpFAFl6Q=";
+    };
+  };
+
+  currentPlatform =
+    supportedPlatforms.${stdenv.hostPlatform.system}
+      or (throw "frida Node.js binding: unsupported system ${stdenv.hostPlatform.system}");
+
+  fridaNodeBinding = fetchurl {
+    url = "https://github.com/frida/frida/releases/download/${fridaVersion}/frida-v${fridaVersion}-napi-v8-${currentPlatform.fridaArch}.tar.gz";
+    hash = currentPlatform.fridaHash;
+  };
+
+  runtimeTools = [
+    apktool
+    aapt
+    apksigner
+    android-tools
+  ];
+
+  agent = buildNpmPackage {
+    pname = "objection-agent";
+    inherit version src;
+    sourceRoot = "source/agent";
+
+    npmDepsHash = "sha256-oG0uMhy6Gv2lc1SNJwqnvYRdhhqWwPMY0MCDMt2hPf0=";
+
+    npmRebuildFlags = [ "--ignore-scripts" ];
+
+    postPatch = ''
+      substituteInPlace package.json \
+        --replace-fail '"frida-compile src/index.ts -o ../objection/agent.js -T none"' \
+                       '"frida-compile src/index.ts -o ./agent.js -T none"'
+    '';
+
+    preBuild = ''
+      mkdir -p node_modules/frida
+      tar -xzf ${fridaNodeBinding} -C node_modules/frida
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm644 agent.js $out/agent.js
+      runHook postInstall
+    '';
+  };
+in
+python3Packages.buildPythonApplication {
+  pname = "objection";
+  inherit version src;
+  pyproject = true;
+
   build-system = with python3Packages; [
     setuptools
   ];
 
-  buildInputs = [
-    frida-tools
+  nativeBuildInputs = [
+    makeWrapper
   ];
 
   dependencies = with python3Packages; [
     frida-python
+    frida-tools
     prompt-toolkit
     click
     tabulate
@@ -48,6 +136,23 @@ python3Packages.buildPythonApplication rec {
 
   pythonRuntimeDepsCheck = true;
 
+  postUnpack = ''
+    cp ${agent}/agent.js $sourceRoot/objection/
+  '';
+
+  postFixup = ''
+    mkdir -p "$out/bin-wrapped"
+    ln -s "${aapt}/bin/aapt2" "$out/bin-wrapped/aapt"
+    BUILD_TOOLS_PATH="${androidComposition.androidsdk}/libexec/android-sdk/build-tools"
+    if [ -d "$BUILD_TOOLS_PATH" ]; then
+      LATEST_BUILD_TOOLS=$(ls -d "$BUILD_TOOLS_PATH"/* 2>/dev/null | sort -V | tail -1)
+      [ -n "$LATEST_BUILD_TOOLS" ] && ln -s "$LATEST_BUILD_TOOLS/zipalign" "$out/bin-wrapped/zipalign" 2>/dev/null || true
+    fi
+
+    wrapProgram $out/bin/objection \
+      --prefix PATH : "$out/bin-wrapped:${lib.makeBinPath runtimeTools}"
+  '';
+
   meta = {
     description = "Runtime mobile exploration toolkit, powered by Frida";
     longDescription = ''
@@ -60,5 +165,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ nullstring1 ];
     mainProgram = "objection";
+    platforms = builtins.attrNames supportedPlatforms;
   };
 }
