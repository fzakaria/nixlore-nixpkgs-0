From: "Mohamed Laradji" <mlaradji@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zitadel: 2.71.7 -> 4.3.0
Date: Sat, 04 Oct 2025 11:18:43 +0000
Message-ID: <448518.patch.5b9033e210ab@nixpkgs.nixlore.dev>
In-Reply-To: <448518@nixpkgs.nixlore.dev>
References: <448518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448518/commits/5b9033e210ab9f3c387ea550788cb5f5c640eaa7
X-GitHub-Login: mlaradji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../console-use-local-protobuf-plugins.patch  |   6 +-
 pkgs/by-name/zi/zitadel/console.nix           | 148 ++++++++++++++++--
 pkgs/by-name/zi/zitadel/package.nix           |  29 +++-
 3 files changed, 157 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch b/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
index 4babb92b25f9..f26f3720498a 100644
--- a/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
+++ b/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
@@ -1,16 +1,16 @@
 diff --git a/console/buf.gen.yaml b/console/buf.gen.yaml
-index 1737c2ded..d6affa8bc 100644
+index bfb5f7e51..4b5641bbd 100644
 --- a/console/buf.gen.yaml
 +++ b/console/buf.gen.yaml
 @@ -3,12 +3,12 @@ version: v1
  managed:
    enabled: true
  plugins:
--  - plugin: buf.build/protocolbuffers/js
+-  - plugin: buf.build/protocolbuffers/js:v3.21.4
 +  - plugin: js
      out: src/app/proto/generated
      opt: import_style=commonjs,binary
--  - plugin: buf.build/grpc/web
+-  - plugin: buf.build/grpc/web:v1.5.0
 +  - plugin: grpc-web
      out: src/app/proto/generated
      opt: import_style=typescript,mode=grpcweb
diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 46b62a41c40e..64c0e2892478 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -5,58 +5,172 @@
 }:
 
 {
+  lib,
   stdenv,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
+  pnpm,
   nodejs,
-
   grpc-gateway,
+  protoc-gen-connect-go,
   protoc-gen-grpc-web,
-  protoc-gen-js,
+  buf,
+  fetchFromGitHub,
+  pkg-config,
+  protobuf_27,
 }:
 
 let
+  protoc-gen-js = stdenv.mkDerivation (finalAttrs: {
+    pname = "protoc-gen-js";
+    version = "3.21.4";
+
+    src = fetchFromGitHub {
+      owner = "protocolbuffers";
+      repo = "protobuf-javascript";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-eIOtVRnHv2oz4xuVc4aL6JmhpvlODQjXHt1eJHsjnLg=";
+    };
+
+    nativeBuildInputs = [
+      pkg-config
+      stdenv.cc
+    ];
+
+    buildInputs = [
+      protobuf_27
+      protobuf_27.passthru.abseil-cpp
+    ];
+
+    doCheck = false;
+
+    buildPhase = ''
+      runHook preBuild
+
+      $CXX -std=c++17 \
+        -I. \
+        $(pkg-config --cflags protobuf) \
+        generator/*.cc \
+        -o protoc-gen-js \
+        $(pkg-config --libs protobuf) \
+        -lprotoc
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      install -Dm755 protoc-gen-js $out/bin/protoc-gen-js
+
+      runHook postInstall
+    '';
+  });
+
   protobufGenerated = generateProtobufCode {
     pname = "zitadel-console";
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
+    hash = "sha256-Bv0wlGOUpb2y5mU2Z1fj5RO5oBmyJ704A3FNzO++pFE=";
   };
+
+  zitadelProtobufGenerated = generateProtobufCode {
+    pname = "zitadel-proto";
+    inherit version;
+    workDir = "packages/zitadel-proto";
+    bufArgs = "../../proto";
+    outputPath = ".";
+    hash = "sha256-baPS1wbsUQzelI55zswTPvX7ojXbPts967lwgcZGvlE=";
+  };
+
+  client = stdenv.mkDerivation (finalAttrs: {
+    pname = "zitadel-client";
+    inherit version;
+    src = zitadelRepo;
+
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs) pname version src;
+      fetcherVersion = 2;
+      hash = "sha256-53G8vWbaFDFufh3KLGq+KzrHB4CEICElkMCGudDHYcc=";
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
+    hash = "sha256-53G8vWbaFDFufh3KLGq+KzrHB4CEICElkMCGudDHYcc=";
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
+    cp -r ${protobufGenerated} console/src/app/proto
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
+
+    cp -r console/dist/console "$out"
+
     runHook postInstall
   '';
-}
+})
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 78e2fa9c2274..ab8c331f3a4b 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -4,10 +4,10 @@
   callPackage,
   fetchFromGitHub,
   lib,
-
   buf,
   cacert,
   grpc-gateway,
+  protoc-gen-connect-go,
   protoc-gen-go,
   protoc-gen-go-grpc,
   protoc-gen-validate,
@@ -16,14 +16,23 @@
 }:
 
 let
-  version = "2.71.7";
+  version = "4.3.0";
   zitadelRepo = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel";
     rev = "v${version}";
-    hash = "sha256-0ZOiwJ/ehDBkbd7iTTyVJzLj6Etph5/oxrDrck30ZL8=";
+    hash = "sha256-4jtSxdgXnSqtp7lvNg63TiPHrviWTxb+U9olRufBz5w=";
+    # populate values that require us to use git. By doing this in postFetch we
+    # can delete .git afterwards and maintain better reproducibility of the src.
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      TZ=utc date -d @$(git log -1 --format=%ct) --iso-8601=s > $out/DATE
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
   };
-  goModulesHash = "sha256-iZCjHSpQ7Gy41Dd4svRLbyEh1N8VE8U0uCOlN9rfJQU=";
+  goModulesHash = "sha256-IiI8le1u4+Rm534lX0X9Qdb8zr6TX6AwX70WOX24oA0=";
 
   buildZitadelProtocGen =
     name:
@@ -94,13 +103,14 @@ let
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
+    hash = "sha256-iNJPJ8Z+POI0Vnd5DjYEvxVtip9Xu1TUIYzgZqiILKs=";
   };
 in
 buildGoModule rec {
@@ -116,11 +126,18 @@ buildGoModule rec {
 
   proxyVendor = true;
   vendorHash = goModulesHash;
-  ldflags = [ "-X 'github.com/zitadel/zitadel/cmd/build.version=${version}'" ];
+  ldflags = [
+    "-X 'github.com/zitadel/zitadel/cmd/build.version=${version}'"
+  ];
+
+  # Exclude the login app, which contains separate go acceptance tests
+  excludedPackages = [ "apps/login" ];
 
   # Adapted from Makefile in repo, with dependency fetching and protobuf codegen
   # bits removed
   preBuild = ''
+    # ldflags based on metadata from git and source
+    ldflags+=" -X github.com/zitadel/zitadel/cmd/build.commit=$(cat COMMIT) -X github.com/zitadel/zitadel/cmd/build.date=$(cat DATE)"
     mkdir -p pkg/grpc
     cp -r ${protobufGenerated}/grpc/github.com/zitadel/zitadel/pkg/grpc/* pkg/grpc
     mkdir -p openapi/v2/zitadel
