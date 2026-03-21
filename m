From: "Adam Hellberg" <sharparam@sharparam.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filen-cli: 0.0.34 -> 0.0.36
Date: Sat, 21 Mar 2026 02:54:52 +0000
Message-ID: <501828.patch.5a5e5aa877b2@nixpkgs.nixlore.dev>
In-Reply-To: <501828@nixpkgs.nixlore.dev>
References: <501828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501828/commits/5a5e5aa877b27bb61fae0de5e64a92968a731ec2
X-GitHub-Login: Sharparam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from v0.0.35, it uses bun to build instead of node and esbuild.

Release notes:
0.0.35: https://github.com/FilenCloudDienste/filen-cli/releases/tag/v0.0.35
0.0.36: https://github.com/FilenCloudDienste/filen-cli/releases/tag/v0.0.36
---
 pkgs/by-name/fi/filen-cli/package.nix | 159 ++++++++++++++++++--------
 1 file changed, 113 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/fi/filen-cli/package.nix b/pkgs/by-name/fi/filen-cli/package.nix
index 102847390664..d4202deff945 100644
--- a/pkgs/by-name/fi/filen-cli/package.nix
+++ b/pkgs/by-name/fi/filen-cli/package.nix
@@ -1,83 +1,150 @@
 {
-  stdenv,
   lib,
-  buildNpmPackage,
+  stdenv,
+  bun,
   fetchFromGitHub,
-  makeWrapper,
-  nix-update-script,
   versionCheckHook,
-  libsecret,
-  nodejs,
-  perl,
-  pkg-config,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
 }:
-
-buildNpmPackage (finalAttrs: {
+let
   pname = "filen-cli";
-  version = "0.0.34";
+  version = "0.0.36";
 
   src = fetchFromGitHub {
     owner = "FilenCloudDienste";
     repo = "filen-cli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-iISW9EAk8haWUCh9I8qHhrBKLqHeBUC8sWA0MnXqQSA=";
+    tag = "v${version}";
+    hash = "sha256-2FN9KygSGir/vtHdKXX0zUeug2O6tgAc1PBhzD9HPqY=";
   };
 
-  npmDepsHash = "sha256-0DpiUjUFc0ThzP6/qrSEebKDq2fnr/CpcmtPFaIVHhU=";
+  node_modules = stdenv.mkDerivation {
+    pname = "${pname}-node_modules";
+    inherit version src;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
 
-  inherit nodejs;
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
 
-  env.npm_config_build_from_source = "true";
+      bun install \
+        --force \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --production
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/node_modules
+      cp -R ./node_modules $out
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash =
+      {
+        aarch64-darwin = "sha256-+nTCiCEXsEz7YqRZkHlP3CWL7e7OPdds33BTwfqTL5c=";
+        aarch64-linux = "sha256-uvL498mHFXwoZpeCwsup4Iyh4l5buVnqLRBMyGVRIlA=";
+        x86_64-darwin = "sha256-5nEB6JQLmHasxcIReoiLLLRdSiaT1CRAmGFVyqdd+VY=";
+        x86_64-linux = "sha256-Ky+ewpdd5nKvRzXwEAUgT7P/OW3v6fdb2r6SGxZ/JEc=";
+      }
+      .${stdenv.hostPlatform.system}
+        or (throw "${pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet.");
+
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+stdenv.mkDerivation {
+  inherit pname version src;
 
   nativeBuildInputs = [
+    bun
     makeWrapper
-    pkg-config # for keytar
-  ]
-  ++ lib.optionals stdenv.buildPlatform.isDarwin [
-    # for utf-8-validate
-    # https://github.com/websockets/utf-8-validate/blob/1439ad4cdf99d421084ae3a5f81e2cf43199a690/binding.gyp#L17
-    perl
   ];
 
-  # for keytar
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libsecret ];
+  configurePhase = ''
+    runHook preConfigure
+
+    cp -R ${node_modules}/node_modules .
 
-  postPatch = ''
-    # The version string is substituted during publishing:
-    # https://github.com/FilenCloudDienste/filen-cli/blob/c7d5eb2a2cd6d514321992815f16475f6909af36/.github/workflows/build-and-publish.yml#L24
-    substituteInPlace package.json \
-      --replace-fail '"version": "0.0.0"' '"version": "${finalAttrs.version}"' \
-      --replace-fail '\"--external:*keytar.node\" --external:keytar' \
-        '--loader:.node=copy'
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bun build \
+      --compile \
+      --target=bun \
+      --minify \
+      --sourcemap src/index.ts \
+      --outfile dist/filen \
+      --define IS_RUNNING_AS_BINARY=true \
+      --define "VERSION=v${version}"
+
+    runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin $out/lib
-    install -T -m755 dist/bundle.js $out/lib/index.js
-    install -D -m755 dist/*.node $out/lib
-    install -D -m644 package.json $out/lib
-    makeWrapper "${lib.getExe nodejs}" $out/bin/filen \
-      --add-flags $out/lib/index.js
+
+    mkdir -p $out/bin
+    cp ./dist/filen $out/bin
+
+    wrapProgram $out/bin/filen \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ stdenv.cc.cc ]}"
+
     runHook postInstall
   '';
 
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgram = "${placeholder "out"}/bin/filen";
+  # strip removes the JS bundle from the binary
+  dontStrip = true;
 
-  # Writes $HOME/Library/Application Support on darwin
-  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
-  };
+  versionCheckKeepEnvironment = [ "HOME" ];
+
+  preVersionCheck = ''
+    cat > filen-version << EOF
+    #!/bin/sh
+    exec $out/bin/filen --skip-update "\$@"
+    EOF
+    chmod +x filen-version
+    versionCheckProgram="$(pwd)/filen-version"
+  '';
+
+  doInstallCheck = true;
 
   meta = {
     description = "CLI tool for interacting with the Filen cloud";
     homepage = "https://github.com/FilenCloudDienste/filen-cli";
-    changelog = "https://github.com/FilenCloudDienste/filen-cli/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/FilenCloudDienste/filen-cli/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ eilvelia ];
     mainProgram = "filen";
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
   };
-})
+}
