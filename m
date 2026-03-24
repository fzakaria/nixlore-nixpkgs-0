From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gotosocial: build web assets from source
Date: Tue, 24 Mar 2026 12:50:33 +0000
Message-ID: <503041.patch.710de3200bbe@nixpkgs.nixlore.dev>
In-Reply-To: <503041@nixpkgs.nixlore.dev>
References: <503041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503041/commits/710de3200bbe627e7e7f6578d740044680ad04e7
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2310c808dc8ad1ad401480726fde87764d7e4d77)
---
 pkgs/by-name/go/gotosocial/package.nix | 68 +++++++++++++++++---------
 1 file changed, 45 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/go/gotosocial/package.nix b/pkgs/by-name/go/gotosocial/package.nix
index c9df25d418eb..f9a9fb2f0b25 100644
--- a/pkgs/by-name/go/gotosocial/package.nix
+++ b/pkgs/by-name/go/gotosocial/package.nix
@@ -1,28 +1,21 @@
 {
   lib,
-  fetchurl,
-  fetchFromCodeberg,
   buildGo124Module,
+  fetchFromCodeberg,
+  fetchYarnDeps,
+  nodejs,
+  yarn,
+  yarnConfigHook,
   nixosTests,
 }:
-let
-  owner = "superseriousbusiness";
-  repo = "gotosocial";
-
+buildGo124Module (finalAttrs: {
+  pname = "gotosocial";
   version = "0.21.0";
 
-  web-assets = fetchurl {
-    url = "https://codeberg.org/${owner}/${repo}/releases/download/v${version}/${repo}_${version}_web-assets.tar.gz";
-    hash = "sha256-eExVquNTXkvxg0SAR60kXi5mnROp+tHNO3os1K+rWzU=";
-  };
-in
-buildGo124Module rec {
-  inherit version;
-  pname = repo;
-
   src = fetchFromCodeberg {
-    inherit owner repo;
-    tag = "v${version}";
+    owner = "superseriousbusiness";
+    repo = "gotosocial";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ifSm3tV8P435v7WUS2BYXfVS3FHu9Axz3IQWGdTw3Bg=";
   };
 
@@ -31,17 +24,46 @@ buildGo124Module rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.Version=${version}"
+    "-X main.Version=${finalAttrs.version}"
   ];
 
   tags = [
     "kvformat"
   ];
 
+  nativeBuildInputs = [
+    nodejs
+    yarn
+    yarnConfigHook
+  ];
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/web/source/yarn.lock";
+    hash = "sha256-rfZxslIEoOTufENIvk8Eq5wzdD3rUpUP3wrMjmLH44k=";
+  };
+
+  # manually calling yarnConfigHook in sub-directory
+  dontYarnInstallDeps = true;
+
+  postConfigure = ''
+    pushd ./web/source
+    runHook yarnConfigHook
+    popd
+  '';
+
+  # preparing assets
+  # https://codeberg.org/superseriousbusiness/gotosocial/src/branch/main/.goreleaser.yml#L12
+  preBuild = ''
+    go run ./vendor/github.com/go-swagger/go-swagger/cmd/swagger generate spec --scan-models --exclude-deps -o web/assets/swagger.yaml
+    substituteInPlace web/assets/swagger.yaml --replace-fail "REPLACE_ME" "${finalAttrs.version}"
+    yarn --offline --cwd ./web/source ts-patch install
+    yarn --offline --cwd ./web/source build
+    ./scripts/bundle_licenses.sh
+  '';
+
   postInstall = ''
-    tar xf ${web-assets}
-    mkdir -p $out/share/gotosocial
-    mv web $out/share/gotosocial/
+    mkdir -p $out/share/gotosocial/web
+    mv web/{assets,template} $out/share/gotosocial/web
   '';
 
   # tests are working only on x86_64-linux
@@ -63,7 +85,7 @@ buildGo124Module rec {
 
   meta = {
     homepage = "https://gotosocial.org";
-    changelog = "https://codeberg.org/superseriousbusiness/gotosocial/releases/tag/v${version}";
+    changelog = "https://codeberg.org/superseriousbusiness/gotosocial/releases/tag/v${finalAttrs.version}";
     description = "Fast, fun, ActivityPub server, powered by Go";
     longDescription = ''
       ActivityPub social network server, written in Golang.
@@ -78,4 +100,4 @@ buildGo124Module rec {
     ];
     license = lib.licenses.agpl3Only;
   };
-}
+})
