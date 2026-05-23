From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kulala-fmt: 1.4.0 -> 2.11.0
Date: Sat, 23 May 2026 12:35:43 +0000
Message-ID: <523348.patch.884e6661e900@nixpkgs.nixlore.dev>
In-Reply-To: <523348@nixpkgs.nixlore.dev>
References: <523348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523348/commits/884e6661e9005a1c4c8ddabb646cfe360f6708af
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kulala-fmt/package.nix | 142 ++++++++++++++++++++++---
 1 file changed, 130 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ku/kulala-fmt/package.nix b/pkgs/by-name/ku/kulala-fmt/package.nix
index 08c80cb86ef2..2560463e3207 100644
--- a/pkgs/by-name/ku/kulala-fmt/package.nix
+++ b/pkgs/by-name/ku/kulala-fmt/package.nix
@@ -1,36 +1,154 @@
 {
   lib,
-  buildGoModule,
+  stdenv,
+  bun,
   fetchFromGitHub,
+  makeBinaryWrapper,
+  nix-update-script,
+  nodejs,
+  patchelf,
+  python3,
+  removeReferencesTo,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
-buildGoModule (finalAttrs: {
+let
+  node-modules-hash = {
+    "aarch64-darwin" = "sha256-z5PS0kaizEJdzTRcIH8X60Ozmteq4tx5w7SdYYMgCPI=";
+    "aarch64-linux" = "sha256-HTSOjo+8jRmCCeBVujpIAqROTpVEVq1UKM+v3urphfU=";
+    "x86_64-darwin" = "sha256-2CRtIKNqy7axoZ9ZsBrzQlkkPGbEDR3khdd56ltzak4=";
+    "x86_64-linux" = "sha256-WDpj1VSs/JI+9mr7LRWE054iiBRfRD75aRj90E23kYw=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "kulala-fmt";
-  version = "1.4.0";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "mistweaverco";
     repo = "kulala-fmt";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-yq7DMrt+g5wM/tynI7Cf6MBJs/d+fP3IppndKnTJMTw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cjZaE0iz/Km9bJA58HP9MoZRUFEHs7af1vJttK6wUIY=";
   };
 
-  vendorHash = "sha256-GazDEm/qv0nh8vYT+Tf0n4QDGHlcYtbMIj5rlZBvpKo=";
+  node_modules = stdenv.mkDerivation {
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) version src;
+
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
+
+    nativeBuildInputs = [
+      bun
+      nodejs
+      python3
+      writableTmpDirAsHomeHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      patchelf
+      removeReferencesTo
+    ];
+
+    dontConfigure = true;
+    dontFixup = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      export npm_config_nodedir=${nodejs}
+      bun install --frozen-lockfile --no-progress --no-cache
+      find node_modules -type f -name "*.node" -exec sh -c \
+        'for binary in "$@"; do strip -S "$binary" 2>/dev/null || true; done' sh {} +
+      rm -f node_modules/lodash/flake.lock
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        find node_modules -type f -name "*.node" -exec sh -c \
+          'for binary in "$@"; do patchelf --remove-rpath "$binary" 2>/dev/null || true; done' sh {} +
+        find node_modules/@mistweaverco -type f -name "*.node" -exec patchelf --set-rpath "" {} \;
+        find node_modules/@mistweaverco -type f -name "*.node" -exec remove-references-to \
+          -t "$out" \
+          -t "${stdenv.cc.libc}" \
+          -t "${stdenv.cc.cc.lib}" \
+          {} \;
+      ''}
+      rm -rf \
+        node_modules/@mistweaverco/node-addon-api/*.target.mk \
+        node_modules/@mistweaverco/tree-sitter-kulala/build/Makefile \
+        node_modules/@mistweaverco/tree-sitter-kulala/build/config.gypi \
+        node_modules/@mistweaverco/tree-sitter-kulala/build/*.target.mk \
+        node_modules/@mistweaverco/tree-sitter-kulala/build/Release/.deps \
+        node_modules/@mistweaverco/tree-sitter-kulala/build/Release/obj.target
 
-  env.CGO_ENABLED = 0;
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
+    outputHash =
+      node-modules-hash.${stdenv.hostPlatform.system}
+        or (throw "${finalAttrs.pname}: Platform ${stdenv.hostPlatform.system} is not packaged yet. Supported platforms: ${lib.concatStringsSep ", " (builtins.attrNames node-modules-hash)}.");
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
 
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/mistweaverco/kulala-fmt/cmd/kulalafmt.VERSION=${finalAttrs.version}"
+  nativeBuildInputs = [
+    bun
+    makeBinaryWrapper
+    nodejs
   ];
 
+  strictDeps = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    cp -R ${finalAttrs.node_modules}/node_modules .
+    patchShebangs node_modules
+
+    bun run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/${finalAttrs.pname}/node_modules/@mistweaverco
+    cp -R dist package.json $out/lib/${finalAttrs.pname}/
+    cp -R node_modules/{node-addon-api,node-gyp-build,prettier,tree-sitter} \
+      $out/lib/${finalAttrs.pname}/node_modules/
+    cp -R node_modules/@mistweaverco/tree-sitter-kulala \
+      $out/lib/${finalAttrs.pname}/node_modules/@mistweaverco/
+
+    makeBinaryWrapper ${nodejs}/bin/node $out/bin/${finalAttrs.pname} \
+      --add-flags $out/lib/${finalAttrs.pname}/dist/cli.cjs \
+      --set NODE_ENV production
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Opinionated .http and .rest files linter and formatter";
     homepage = "https://github.com/mistweaverco/kulala-fmt";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ CnTeng ];
     mainProgram = "kulala-fmt";
-    platforms = lib.platforms.all;
+    platforms = builtins.attrNames node-modules-hash;
   };
 })
