From: "Kyle Sferrazza" <git@kylesferrazza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memos: remove unnecessary protobuf generation
Date: Thu, 22 Jan 2026 15:48:15 +0000
Message-ID: <482723.patch.2a8041ca5a5b@nixpkgs.nixlore.dev>
In-Reply-To: <482723@nixpkgs.nixlore.dev>
References: <482723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482723/commits/2a8041ca5a5bc1fe3103b4a3f6d96f580e1a9fac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5af53f1b4145dd9c759f7336c012f7143fd4a70f)
---
 pkgs/by-name/me/memos/package.nix | 46 -------------------------------
 1 file changed, 46 deletions(-)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index e4203ee45fbc..b8ac005f212b 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -8,12 +8,6 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm,
-  buf,
-  cacert,
-  grpc-gateway,
-  protoc-gen-go,
-  protoc-gen-go-grpc,
-  protoc-gen-validate,
 }:
 let
   version = "0.25.3";
@@ -24,39 +18,6 @@ let
     hash = "sha256-lAKzPteGjGa7fnbB0Pm3oWId5DJekbVWI9dnPEGbiBo=";
   };
 
-  memos-protobuf-gen = stdenvNoCC.mkDerivation {
-    pname = "memos-protobuf-gen";
-    inherit version src;
-
-    nativeBuildInputs = [
-      buf
-      cacert
-      grpc-gateway
-      protoc-gen-go
-      protoc-gen-go-grpc
-      protoc-gen-validate
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-      pushd proto
-      HOME=$TMPDIR buf generate
-      popd
-      runHook postBuild
-    '';
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out/{proto,web/src/types}
-      cp -r {.,$out}/proto/gen
-      cp -r {.,$out}/web/src/types/proto
-      runHook postInstall
-    '';
-
-    outputHashMode = "recursive";
-    outputHashAlgo = "sha256";
-    outputHash = "sha256-im9eVhsJ7sIxdYPugUP5Gi/ugr4I1c8aa3UzuArOxp8=";
-  };
-
   memos-web = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "memos-web";
     inherit version src;
@@ -72,9 +33,6 @@ let
       pnpmConfigHook
       pnpm
     ];
-    preBuild = ''
-      cp -r {${memos-protobuf-gen},.}/web/src/types/proto
-    '';
     buildPhase = ''
       runHook preBuild
       pnpm -C web build
@@ -93,7 +51,6 @@ buildGoModule {
     version
     src
     memos-web
-    memos-protobuf-gen
     ;
 
   vendorHash = "sha256-BoJxFpfKS/LByvK4AlTNc4gA/aNIvgLzoFOgyal+aF8=";
@@ -101,15 +58,12 @@ buildGoModule {
   preBuild = ''
     rm -rf server/router/frontend/dist
     cp -r ${memos-web} server/router/frontend/dist
-    cp -r {${memos-protobuf-gen},.}/proto/gen
   '';
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
       "--subpackage"
       "memos-web"
-      "--subpackage"
-      "memos-protobuf-gen"
     ];
   };
 
