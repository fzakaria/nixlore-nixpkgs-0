From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_zitadel_2.71.7_=E2=86=92_4.0.0?=
Date: Tue, 26 Aug 2025 16:29:39 +0000
Message-ID: <431585.c3224910981@nixpkgs.nixlore.dev>
In-Reply-To: <431585@nixpkgs.nixlore.dev>
References: <431585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431585#issuecomment-3224910981
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a working 4.0 derivation that I was going to upstream, but I wouldn't personally work on this until the large-ish refactor in #389737 is merged. I'll leave my code and findings here if someone would like to take it up.

#### Zitadel package

The main package is straightforward. It needs hash updates and `excludedPackages = [ "apps/login" ];` to prevent building the go acceptance tests in the separate v2 login app.

zitadel/package.nix
```diff
@@ -8,6 +8,7 @@
   buf,
   cacert,
   grpc-gateway,
+  protoc-gen-connect-go,
   protoc-gen-go,
   protoc-gen-go-grpc,
   protoc-gen-validate,
@@ -16,14 +17,14 @@
 }:
 
 let
-  version = "2.71.7";
+  version = "4.0.3";
   zitadelRepo = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel";
     rev = "v${version}";
-    hash = "sha256-0ZOiwJ/ehDBkbd7iTTyVJzLj6Etph5/oxrDrck30ZL8=";
+    hash = "sha256-hVL0sq/s8eXz2Rb4dxAGrmZDI5NxBeMlBTqhgrcdAmE=";
   };
-  goModulesHash = "sha256-iZCjHSpQ7Gy41Dd4svRLbyEh1N8VE8U0uCOlN9rfJQU=";
+  goModulesHash = "sha256-zW2Uai6O+fh0/904AarO0WOfjDHwBb2HpBd8hG5/t5Q=";
 
   buildZitadelProtocGen =
     name:
@@ -94,13 +95,14 @@ let
     nativeBuildInputs = [
       grpc-gateway
       protoc-gen-authoption
+      protoc-gen-connect-go
       protoc-gen-go
       protoc-gen-go-grpc
       protoc-gen-validate
       protoc-gen-zitadel
     ];
     outputPath = ".artifacts";
-    hash = "sha256-rc5A2bQ2iWkybprQ7IWsQ/LLAQxPqhlxzVvPn8Ec56E=";
+    hash = "sha256-SzgAMP6zrYgKNe0qiWwTxG8i+y6Jo8rPktIfPTEuMT8=";
   };
 in
 buildGoModule rec {
@@ -114,10 +116,17 @@ buildGoModule rec {
     statik
   ];
 
   proxyVendor = true;
   vendorHash = goModulesHash;
   ldflags = [ "-X 'github.com/zitadel/zitadel/cmd/build.version=${version}'" ];
 
+  # Exclude the login app, which contains separate go acceptance tests
+  excludedPackages = [ "apps/login" ];
+
   # Adapted from Makefile in repo, with dependency fetching and protobuf codegen
   # bits removed
   preBuild = ''

```
#### Zitadel console

- Switch from yarn to pnpm. Load dependencies for the `@zitadel/proto`, `@zitadel/client` and `console` workspace members.
- Fix `protoc-gen-js` for macOS. I bypassed the bazel build, like homebrew does.
- Generate the APIs in the correct order.
  - First `buf` generate `@zitadel/proto`.
  - Then `pnpm build` `@zitadel/client`
  - Lastly `pnpm build` `console`.

zitaldel/console.nix
```diff 
 {
   stdenv,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
+  pnpm,
   nodejs,
 
   grpc-gateway,
+  protoc-gen-connect-go,
   protoc-gen-grpc-web,
   protoc-gen-js,
+  buf,
 }:
 
 let
@@ -22,41 +21,63 @@ let
     inherit version;
     nativeBuildInputs = [
       grpc-gateway
+      protoc-gen-connect-go
       protoc-gen-grpc-web
       protoc-gen-js
     ];
     workDir = "console";
     bufArgs = "../proto --include-imports --include-wkt";
     outputPath = "src/app/proto";
-    hash = "sha256-UzmwUUYg0my3noAQNtlUEBQ+K6GVnBSkWj4CzoaoLKw=";
+    hash = "sha256-mjpyvjBXPnuZw5l8VI2iqkGTm4qiWhi9xTen+DXXHaA";
   };

+   zitadelProtobufGenerated = generateProtobufCode {
+    pname = "zitadel-proto";
+    inherit version;
+    workDir = "packages/zitadel-proto";
+    bufArgs = "../../proto";
+    outputPath = ".";
+    hash = "sha256-HZ3zSdYY4uzDEe73MRnwy2hXSsu8+IEw1hUsBxk/Hu0=";
+  };
+
+  client = stdenv.mkDerivation (finalAttrs: {
+    pname = "zitadel-client";
+    inherit version;
+
+    src = zitadelRepo;
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs) pname version src;
+      fetcherVersion = 2;
+      hash = "sha256-67W35bs00ZTTy5z3eXc9c1I9Qi1CsfU22/BXAx2Gbp4=";
+    };
+
+    pnpmWorkspaces = [
+      "@zitadel/proto"
+      "@zitadel/client"
+    ];
+
+    nativeBuildInputs = [
+      pnpm.configHook
+      nodejs
+      buf
+    ];
+
+    preBuild = ''
+      cp -r ${zitadelProtobufGenerated}/{cjs,es,types} packages/zitadel-proto
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm --filter=@zitadel/client run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r packages/zitadel-client/dist "$out"
+      runHook postInstall
+    '';
+  });
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zitadel-console";
   inherit version;
 
   src = zitadelRepo;
 
-  sourceRoot = "${zitadelRepo.name}/console";
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${zitadelRepo}/console/yarn.lock";
-    hash = "sha256-ekgLd5DTOBZWuT63QnTjx40ZYvLKZh+FXCn+h5vj9qQ=";
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    fetcherVersion = 2;
+    hash = "sha256-67W35bs00ZTTy5z3eXc9c1I9Qi1CsfU22/BXAx2Gbp4=";
   };
 
+  pnpmWorkspaces = [
+    "@zitadel/proto"
+    "@zitadel/client"
+    "console"
+  ];
+
   nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
+    pnpm.configHook
     nodejs
+    buf
   ];
 
   preBuild = ''
-    cp -r ${protobufGenerated} src/app/proto
+    cp -r ${zitadelProtobufGenerated}/{cjs,es,types} packages/zitadel-proto
+    cp -r ${client} packages/zitadel-client/dist
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm --filter=console build
+
+    runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    cp -r dist/console "$out"
+    cp -r console/dist/console "$out"
     runHook postInstall
   '';
-}
+})
   ```
protoc-gen-js
```nix
{
  stdenv,
  lib,
  fetchFromGitHub,
  pkg-config,
  protobuf_27
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "protoc-gen-js";
  version = "3.21.4";

  src = fetchFromGitHub {
    owner = "protocolbuffers";
    repo = "protobuf-javascript";
    rev = "v${finalAttrs.version}";
    hash = "sha256-eIOtVRnHv2oz4xuVc4aL6JmhpvlODQjXHt1eJHsjnLg=";
  };

  nativeBuildInputs = [
    pkg-config
    stdenv.cc
  ];

  buildInputs = [
    protobuf_27
    protobuf_27.passthru.abseil-cpp
  ];

  doCheck = false;

  buildPhase = ''
    runHook preBuild

    $CXX -std=c++17 \
      -I. \
      $(pkg-config --cflags protobuf) \
      generator/*.cc \
      -o protoc-gen-js \
      $(pkg-config --libs protobuf) \
      -lprotoc

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    install -Dm755 protoc-gen-js $out/bin/protoc-gen-js

    runHook postInstall
  '';
})
```
</details
