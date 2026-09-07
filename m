From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] zitadel: 2.71.7 -> 4.20.3
Date: Mon, 07 Sep 2026 21:39:45 +0000
Message-ID: <561044.patch.250ff65d5d64@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044/commits/250ff65d5d64f13e27545ee4b0a045a341e395a0
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Zitadel's build system fully migrated from a Makefile (removed
upstream) to an Nx monorepo (pnpm workspaces) between these versions.
This bump extracts the real underlying build commands from Nx's
project.json/package.json scripts rather than invoking Nx itself,
matching the existing packaging approach.

- package.nix: Go binary via buildGoModule, unchanged in kind but
  updated for the new source layout; subPackages = [ "." ] is now
  required, otherwise buildGoModule also tries (and fails) to build
  doc snippets under apps/docs and apps/login/acceptance. Adds
  protoc-gen-connect-go to the codegen plugin set. Build date is
  injected from SOURCE_DATE_EPOCH.
- console.nix: buf codegen + pnpm/Angular production build (`ng build
  --configuration production --base-href=/ui/console/`), still embedded
  into the Go binary via statik exactly as before (build-console copies
  console/dist/console into internal/api/ui/console/static prior to
  `go generate`). console-use-local-protobuf-plugins.patch is dropped:
  upstream's own console/buf.gen.yaml now references local plugin names
  directly.
- javascript.nix (new): the fetchPnpmDeps store and the
  packages/zitadel-proto protobuf-es codegen that the console build
  needs out of the repository-wide pnpm-lock.yaml. The generated package
  is also exposed as passthru.protoPackageGenerated, because zitadel-login
  builds against the same one.
- internal/api/ui/login/static/resources/generate.go's //go:generate
  directive changed from `sass` to `pnpm sass`; nixpkgs' sass package
  (Ruby-based) is the wrong tool for that invocation, patched to use
  dart-sass instead.
- meta.maintainers: adds byteflavour alongside nrabulinski.

Protobuf codegen is arranged differently from before. Only one step
genuinely needs the network: buf resolves the BSR modules pinned in
proto/buf.lock. That step, and nothing else, is the fixed-output
derivation now -- `buf export` of each locked module as plain .proto
files, which come out the same whichever buf version fetches them.
Compiling the workspace into a descriptor set is an ordinary
derivation, with the exported modules as local workspace modules
instead of BSR ones: the bytes of a buf image change between buf
releases (1.72.0 and 1.75.0 differ), so a hash recorded over it would
break on every buf bump. The three generation steps (protoc-gen-js and
friends for the console, the Go plugins for the API stubs,
protoc-gen-es for packages/zitadel-proto) run offline against that
image as ordinary derivations.

This is load-bearing rather than cosmetic. Previously the generators
themselves sat inside the fixed-output derivations, which are
content-addressed: Nix resolves them from the recorded hash and never
looks at their inputs. The protoc-gen-js 3.21.4 -> 4.0.2 bump in the
companion commit on this branch would therefore have had no effect on
the generated code -- the console would have kept shipping 3.21.4-era
output against the google-protobuf 4.0.2 runtime that
console/package.json pins. Those two disagree on the reader API for
packable fields: 3.x emits calls to reader.readPackedEnum(), which
4.0.2 renamed to readPackableEnumInto (JSBinaryReadWriteMethodName in
generator/js_generator.cc) and whose binary/reader.js no longer defines
the old name at all, so every console response carrying a repeated enum
fails to deserialize. Generating against the image instead keeps a
generator bump connected to the code it generates.

The standalone Login V2 frontend (apps/login), which did not exist as a
separate unit in 2.71.7, is packaged as its own top-level zitadel-login
in the following commit. It is a separately deployed HTTP service;
nothing here depends on it, and `nix build .#zitadel` does not build it.

Verified at runtime, not just compiled: started against a throwaway
PostgreSQL 16 via start-from-init. `/debug/healthz` -> ok.
`/ui/console/` served the real embedded Angular console, with its
hashed main chunk (696 kB) and assets/environment.json both 200, so
the statik embedding of the Angular build works. The statik-embedded
Login V1 templates still render as well
(`/ui/login/login/externalidp/callback` -> 200) together with their
dart-sass-generated zitadel.css (200, 78 kB), which is what the
generate.go patch above produces. Note that plain `/ui/login/login`
302s to the console in 4.x: Login V2 is the default flow now, so the
V1 entry point is not reachable without an auth request.

The console's protobuf code was checked against the runtime it ships
with, not only compiled: the generated code contains no calls to the
readPacked* reader methods that google-protobuf 4.0.2 dropped, only to
the readPackable*Into it defines.
Loading the generated code against that runtime and decoding real
gRPC-Web responses from a running 4.20.3 works for ListApps in every
project, including the packed repeated enums OIDCConfig.responseTypes
and .grantTypes, and for GetLoginPolicy with secondFactors and
multiFactors populated.

Not attempted here: reviewing nixos/modules/services/web-apps/zitadel.nix
for 2.x -> 4.x settings/steps schema compatibility (opaque passthrough,
separate concern), and adding a NixOS service for zitadel-login (Login
V2 being the new default flow means a real deployment needs one, but
that is module-level work, not packaging).

Assisted-by: Claude Code (Anthropic); primary model Claude Opus 5,
orchestrated by Claude Sonnet 5
Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../console-use-local-protobuf-plugins.patch  |  21 --
 pkgs/by-name/zi/zitadel/console.nix           |  69 ++++--
 pkgs/by-name/zi/zitadel/javascript.nix        |  72 +++++++
 pkgs/by-name/zi/zitadel/package.nix           | 200 ++++++++++++++----
 4 files changed, 282 insertions(+), 80 deletions(-)
 delete mode 100644 pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
 create mode 100644 pkgs/by-name/zi/zitadel/javascript.nix

diff --git a/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch b/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
deleted file mode 100644
index 4babb92b25f9..000000000000
--- a/pkgs/by-name/zi/zitadel/console-use-local-protobuf-plugins.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/console/buf.gen.yaml b/console/buf.gen.yaml
-index 1737c2ded..d6affa8bc 100644
---- a/console/buf.gen.yaml
-+++ b/console/buf.gen.yaml
-@@ -3,12 +3,12 @@ version: v1
- managed:
-   enabled: true
- plugins:
--  - plugin: buf.build/protocolbuffers/js
-+  - plugin: js
-     out: src/app/proto/generated
-     opt: import_style=commonjs,binary
--  - plugin: buf.build/grpc/web
-+  - plugin: grpc-web
-     out: src/app/proto/generated
-     opt: import_style=typescript,mode=grpcweb
--  - plugin: buf.build/grpc-ecosystem/openapiv2
-+  - plugin: openapiv2
-     out: src/app/proto/generated
-     opt: allow_delete_body
-\ No newline at end of file
diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
index 46b62a41c40e..7b43d404e45f 100644
--- a/pkgs/by-name/zi/zitadel/console.nix
+++ b/pkgs/by-name/zi/zitadel/console.nix
@@ -1,23 +1,27 @@
 {
   generateProtobufCode,
+  jsDeps,
   version,
   zitadelRepo,
 }:
 
 {
+  lib,
   stdenv,
-  fetchYarnDeps,
-  yarnConfigHook,
-  yarnBuildHook,
-  nodejs,
 
   grpc-gateway,
+  nodejs,
+  pnpmConfigHook,
   protoc-gen-grpc-web,
   protoc-gen-js,
 }:
 
 let
-  protobufGenerated = generateProtobufCode {
+  # Upstream generates this from console/ with
+  # `buf generate ../proto --include-imports --include-wkt` (the `generate`
+  # target in console/project.json). Here the same generators run against
+  # protoImage instead of the proto tree.
+  consoleProtobufGenerated = generateProtobufCode {
     pname = "zitadel-console";
     inherit version;
     nativeBuildInputs = [
@@ -26,9 +30,8 @@ let
       protoc-gen-js
     ];
     workDir = "console";
-    bufArgs = "../proto --include-imports --include-wkt";
-    outputPath = "src/app/proto";
-    hash = "sha256-UzmwUUYg0my3noAQNtlUEBQ+K6GVnBSkWj4CzoaoLKw=";
+    bufArgs = "--include-imports --include-wkt";
+    outputPath = "src/app/proto/generated";
   };
 in
 stdenv.mkDerivation {
@@ -37,26 +40,56 @@ stdenv.mkDerivation {
 
   src = zitadelRepo;
 
-  sourceRoot = "${zitadelRepo.name}/console";
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${zitadelRepo}/console/yarn.lock";
-    hash = "sha256-ekgLd5DTOBZWuT63QnTjx40ZYvLKZh+FXCn+h5vj9qQ=";
-  };
+  inherit (jsDeps) pnpmDeps;
+  pnpmWorkspaces = [
+    "@zitadel/client"
+    "@zitadel/console"
+    "@zitadel/proto"
+  ];
 
   nativeBuildInputs = [
-    yarnConfigHook
-    yarnBuildHook
     nodejs
+    jsDeps.pnpm
+    pnpmConfigHook
   ];
 
+  env.NODE_OPTIONS = "--max-old-space-size=8192";
+
   preBuild = ''
-    cp -r ${protobufGenerated} src/app/proto
+    cp -r ${jsDeps.protoPackageGenerated}/* packages/zitadel-proto/
+    mkdir -p console/src/app/proto
+    cp -r ${consoleProtobufGenerated} console/src/app/proto/generated
+    chmod -R u+w packages/zitadel-proto console/src/app/proto
+  '';
+
+  # console/project.json's `build` target resolves to the same-named script in
+  # console/package.json; nx.json's targetDefaults make it depend on the
+  # workspace packages' builds first.
+  buildPhase = ''
+    runHook preBuild
+
+    pushd packages/zitadel-client
+    pnpm run build
+    popd
+
+    pushd console
+    pnpm run build
+    popd
+
+    runHook postBuild
   '';
 
   installPhase = ''
     runHook preInstall
-    cp -r dist/console "$out"
+    cp -r console/dist/console "$out"
     runHook postInstall
   '';
+
+  meta = {
+    description = "Management console for the ZITADEL identity and access management platform";
+    homepage = "https://zitadel.com/";
+    # console/ is not among the Apache-2.0 or MIT exceptions in LICENSING.md
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
 }
diff --git a/pkgs/by-name/zi/zitadel/javascript.nix b/pkgs/by-name/zi/zitadel/javascript.nix
new file mode 100644
index 000000000000..2d1d5cda47a5
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel/javascript.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+
+  buf,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+
+  protoImage,
+  version,
+  zitadelRepo,
+}:
+
+let
+  pnpm = pnpm_10;
+
+  # The workspace packages the console needs out of the repository-wide
+  # pnpm-lock.yaml. Individual derivations narrow this down again via their own
+  # `pnpmWorkspaces`.
+  pnpmDeps = fetchPnpmDeps {
+    pname = "zitadel";
+    inherit version pnpm;
+    src = zitadelRepo;
+    fetcherVersion = 4;
+    pnpmWorkspaces = [
+      "@zitadel/client"
+      "@zitadel/console"
+      "@zitadel/proto"
+    ];
+    hash = "sha256-gJeaDmyC5LSVSZTq0nmnT6wo/VjKDHxN8Xgr66gX3jE=";
+  };
+
+  # Upstream generates packages/zitadel-proto with `buf generate ../../proto`
+  # (that package's `generate` script), using @bufbuild/protoc-gen-es from its
+  # own npm dev dependencies. Here the generator runs against protoImage
+  # instead of the proto tree, so it needs no network of its own.
+  protoPackageGenerated = stdenv.mkDerivation {
+    pname = "zitadel-proto-buf-generated";
+    inherit version;
+
+    src = zitadelRepo;
+
+    inherit pnpmDeps;
+    pnpmWorkspaces = [ "@zitadel/proto" ];
+
+    nativeBuildInputs = [
+      buf
+      nodejs
+      pnpm
+      pnpmConfigHook
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      cd packages/zitadel-proto
+      export PATH="$PWD/node_modules/.bin:$PATH"
+      HOME=$TMPDIR buf generate ${protoImage}#format=binpb
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r es cjs types $out/
+      runHook postInstall
+    '';
+  };
+in
+{
+  inherit pnpm pnpmDeps protoPackageGenerated;
+}
diff --git a/pkgs/by-name/zi/zitadel/package.nix b/pkgs/by-name/zi/zitadel/package.nix
index 0906e905a638..827b1d61b62a 100644
--- a/pkgs/by-name/zi/zitadel/package.nix
+++ b/pkgs/by-name/zi/zitadel/package.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  stdenvNoCC,
   buildGoModule,
   callPackage,
   fetchFromGitHub,
@@ -7,24 +8,29 @@
 
   buf,
   cacert,
+  dart-sass,
   grpc-gateway,
+  protoc-gen-connect-go,
   protoc-gen-go,
   protoc-gen-go-grpc,
   protoc-gen-validate,
-  sass,
   statik,
+  yq-go,
 }:
 
 let
-  version = "2.71.7";
+  version = "4.20.3";
   zitadelRepo = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel";
-    rev = "v${version}";
-    hash = "sha256-0ZOiwJ/ehDBkbd7iTTyVJzLj6Etph5/oxrDrck30ZL8=";
+    tag = "v${version}";
+    hash = "sha256-gOyMm+6GWItFnoaypmST/RsuurBqy+K4U5mf60d5jyE=";
   };
-  goModulesHash = "sha256-iZCjHSpQ7Gy41Dd4svRLbyEh1N8VE8U0uCOlN9rfJQU=";
+  goModulesHash = "sha256-IZM5DS7SbEgwPinkb/GA0aU9IqnLmPpP6C0Bp4Nh5Vc=";
 
+  # protoc plugins that live inside the ZITADEL repo itself. Upstream installs
+  # them with `go install ./internal/protoc/...` (the `generate-install` target
+  # in apps/api/project.json).
   buildZitadelProtocGen =
     name:
     buildGoModule {
@@ -36,22 +42,95 @@ let
       proxyVendor = true;
       vendorHash = goModulesHash;
 
-      buildPhase = ''
-        go install internal/protoc/protoc-gen-${name}/main.go
-      '';
+      subPackages = [ "internal/protoc/protoc-gen-${name}" ];
 
-      postInstall = ''
-        mv $out/bin/main $out/bin/protoc-gen-${name}
-      '';
+      doCheck = false;
     };
 
   protoc-gen-authoption = buildZitadelProtocGen "authoption";
   protoc-gen-zitadel = buildZitadelProtocGen "zitadel";
 
-  # Buf downloads dependencies from an external repo - there doesn't seem to
-  # really be any good way around it. We'll use a fixed-output derivation so it
-  # can download what it needs, and output the relevant generated code for use
-  # during the main build.
+  # proto/buf.lock pins dependencies that buf resolves from the Buf Schema
+  # Registry. Fetching them is the only step that needs network access, so it
+  # is the only fixed-output derivation: `buf export` writes each locked module
+  # out as plain .proto files, which do not depend on the buf version that
+  # fetches them. Compiling is left to protoImage, because the bytes of a buf
+  # image do change between buf releases.
+  protoDeps = stdenvNoCC.mkDerivation {
+    pname = "zitadel-proto-deps";
+    inherit version;
+
+    src = zitadelRepo;
+
+    nativeBuildInputs = [
+      buf
+      cacert
+      yq-go
+    ];
+
+    dontConfigure = true;
+    dontBuild = true;
+    dontFixup = true;
+
+    # $out/<owner>/<repository> for every dependency in buf.lock
+    installPhase = ''
+      runHook preInstall
+      export HOME=$TMPDIR
+      yq '.deps[] | .remote + "/" + .owner + "/" + .repository + ":" + .commit' proto/buf.lock |
+        while read -r module; do
+          name=''${module%%:*}
+          buf export "$module" -o "$out/''${name#*/}"
+        done
+      runHook postInstall
+    '';
+
+    outputHashMode = "recursive";
+    outputHash = "sha256-rBC6YncTdLSnTlaYKCNPmEAjZYVEM0qogQo9xZdq3SY=";
+  };
+
+  # The proto workspace as a descriptor set, built offline: the exported
+  # dependencies become local workspace modules in place of the BSR ones.
+  #
+  # $out is the image file itself and carries no `.binpb` suffix, so every
+  # `buf generate` below has to name its format explicitly.
+  protoImage = stdenvNoCC.mkDerivation {
+    pname = "zitadel-proto-image";
+    inherit version;
+
+    src = zitadelRepo;
+
+    nativeBuildInputs = [
+      buf
+      yq-go
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+
+      cp -r --no-preserve=mode ${protoDeps} deps
+      yq -i 'del(.deps)' proto/buf.yaml
+      rm proto/buf.lock
+      {
+        echo 'version: v1'
+        echo 'directories:'
+        echo '  - proto'
+        for module in deps/*/*; do
+          echo "  - $module"
+        done
+      } > buf.work.yaml
+
+      HOME=$TMPDIR buf build proto -o image.binpb
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp image.binpb $out
+      runHook postInstall
+    '';
+  };
+
   generateProtobufCode =
     {
       pname,
@@ -60,67 +139,87 @@ let
       bufArgs ? "",
       workDir ? ".",
       outputPath,
-      hash,
     }:
     stdenv.mkDerivation {
       pname = "${pname}-buf-generated";
       inherit version;
 
       src = zitadelRepo;
-      patches = [ ./console-use-local-protobuf-plugins.patch ];
 
-      nativeBuildInputs = nativeBuildInputs ++ [
-        buf
-        cacert
-      ];
+      nativeBuildInputs = nativeBuildInputs ++ [ buf ];
 
       buildPhase = ''
+        runHook preBuild
         cd ${workDir}
-        HOME=$TMPDIR buf generate ${bufArgs}
+        HOME=$TMPDIR buf generate ${protoImage}#format=binpb ${bufArgs}
+        runHook postBuild
       '';
 
       installPhase = ''
+        runHook preInstall
         cp -r ${outputPath} $out
+        runHook postInstall
       '';
-
-      outputHashMode = "recursive";
-      outputHashAlgo = "sha256";
-      outputHash = hash;
     };
 
+  # pnpm store and the protobuf-es codegen for the console
+  jsDeps = callPackage ./javascript.nix { inherit protoImage version zitadelRepo; };
+
+  # Upstream runs `buf generate` from the repository root (the `generate-stubs`
+  # target in apps/api/project.json); here it runs against protoImage.
   protobufGenerated = generateProtobufCode {
     pname = "zitadel";
     inherit version;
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
   };
 in
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "zitadel";
   inherit version;
 
   src = zitadelRepo;
 
   nativeBuildInputs = [
-    sass
+    dart-sass
     statik
   ];
 
+  # The upstream //go:generate directive shells out to `pnpm sass`; we provide
+  # dart-sass directly instead of going through the JS toolchain.
+  postPatch = ''
+    substituteInPlace internal/api/ui/login/static/resources/generate.go \
+      --replace-fail "pnpm sass" "sass"
+  '';
+
   proxyVendor = true;
   vendorHash = goModulesHash;
-  ldflags = [ "-X 'github.com/zitadel/zitadel/cmd/build.version=${version}'" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X 'github.com/zitadel/zitadel/cmd/build.version=${version}'"
+  ];
 
-  # Adapted from Makefile in repo, with dependency fetching and protobuf codegen
-  # bits removed
+  # The repository also contains documentation snippets and test helpers that
+  # are not part of the main module; only the root package is the server.
+  subPackages = [ "." ];
+
+  # Adapted from apps/api/project.json (targets: generate-stubs, generate-statik,
+  # generate-assets, build-console), with dependency fetching and protobuf
+  # codegen bits removed.
   preBuild = ''
+    # ZITADEL warns on every invocation if the build date is unset, so derive a
+    # deterministic one from SOURCE_DATE_EPOCH.
+    ldflags+=" -X github.com/zitadel/zitadel/cmd/build.date=$(date -u -d "@$SOURCE_DATE_EPOCH" +%Y-%m-%dT%H:%M:%SZ)"
+
     mkdir -p pkg/grpc
     cp -r ${protobufGenerated}/grpc/github.com/zitadel/zitadel/pkg/grpc/* pkg/grpc
     mkdir -p openapi/v2/zitadel
@@ -131,23 +230,36 @@ buildGoModule rec {
     go generate internal/notification/statik/generate.go
     go generate internal/statik/generate.go
 
-    mkdir -p docs/apis/assets
-    go run internal/api/assets/generator/asset_generator.go -directory=internal/api/assets/generator/ -assets=docs/apis/assets/assets.md
+    mkdir -p apps/docs/content/apis/assets
+    go run internal/api/assets/generator/asset_generator.go \
+      -directory=internal/api/assets/generator/ \
+      -assets=apps/docs/content/apis/assets/assets.mdx
 
-    cp -r ${passthru.console}/* internal/api/ui/console/static
+    find internal/api/ui/console/static -mindepth 1 ! -name gitkeep -delete
+    cp -r ${finalAttrs.passthru.console}/* internal/api/ui/console/static
   '';
 
   doCheck = false;
 
   installPhase = ''
-    mkdir -p $out/bin
-    install -Dm755 $GOPATH/bin/zitadel $out/bin/
+    runHook preInstall
+    install -Dm755 $GOPATH/bin/zitadel $out/bin/zitadel
+    runHook postInstall
   '';
 
   passthru = {
     console = callPackage (import ./console.nix {
-      inherit generateProtobufCode version zitadelRepo;
+      inherit
+        generateProtobufCode
+        jsDeps
+        version
+        zitadelRepo
+        ;
     }) { };
+
+    # zitadel-login builds from the same source and needs the same generated
+    # packages/zitadel-proto, but neither the API server nor the console.
+    inherit (jsDeps) protoPackageGenerated;
   };
 
   meta = {
@@ -155,8 +267,14 @@ buildGoModule rec {
     homepage = "https://zitadel.com/";
     downloadPage = "https://github.com/zitadel/zitadel/releases";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    license = lib.licenses.asl20;
+    # v2.71.7 was Apache-2.0; v3.0.0 relicensed to AGPL-3.0-only
+    # (LICENSING.md, https://zitadel.com/blog/apache-to-agpl).
+    license = lib.licenses.agpl3Only;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
-    maintainers = [ lib.maintainers.nrabulinski ];
+    maintainers = with lib.maintainers; [
+      nrabulinski
+      byteflavour
+    ];
+    mainProgram = "zitadel";
   };
-}
+})
