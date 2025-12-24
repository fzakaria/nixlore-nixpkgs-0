From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] fetchPnpmDeps: allow passing existing derivation args
Date: Wed, 24 Dec 2025 02:04:21 +0000
Message-ID: <473739.patch.953a9dce6bff@nixpkgs.nixlore.dev>
In-Reply-To: <473739@nixpkgs.nixlore.dev>
References: <473739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473739/commits/953a9dce6bfff79e0b5d0397518fba8824aee634
X-GitHub-Login: ngaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, users had to add hacks to add additional nativeBuildInputs
entries to the fetcher. This way we allow users to append
nativeBuildInputs, impureEnvVars and also merge potential passthru
attributes.

This might cause rebuilds.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 63cdea53595d89771ea544783ef89dbeb414094b)
---
 pkgs/build-support/node/fetch-pnpm-deps/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index d3ce1787aac4..c55b9091b622 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -74,9 +74,11 @@ in
             pnpm # from args
             yq
             zstd
-          ];
+          ]
+          ++ args.nativeBuildInputs or [ ];
 
-          impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ];
+          impureEnvVars =
+            lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ args.impureEnvVars or [ ];
 
           installPhase = ''
             runHook preInstall
@@ -172,7 +174,7 @@ in
             runHook postFixup
           '';
 
-          passthru = {
+          passthru = args.passthru or { } // {
             inherit fetcherVersion;
             serve = callPackage ./serve.nix {
               inherit pnpm; # from args
