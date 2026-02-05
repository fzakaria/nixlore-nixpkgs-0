From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] fetchPnpmDeps: Make defaults in the arg attrset
Date: Thu, 05 Feb 2026 22:16:39 +0000
Message-ID: <487443.patch.0950c398ceb5@nixpkgs.nixlore.dev>
In-Reply-To: <487443@nixpkgs.nixlore.dev>
References: <487443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487443/commits/0950c398ceb504f681a9faf33750448bbe901261
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-pnpm-deps/pnpm-fetch-deps.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
index d62647e090d2..bb7542091d41 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/pnpm-fetch-deps.nix
@@ -37,6 +37,9 @@ lib.extendMkDerivation {
       prePnpmInstall ? "",
       pnpmInstallFlags ? [ ],
       fetcherVersion ? null,
+      nativeBuildInputs ? [ ],
+      impureEnvVars ? [ ],
+      passthru ? { },
       ...
     }@args:
     let
@@ -75,10 +78,9 @@ lib.extendMkDerivation {
         yq
         zstd
       ]
-      ++ args.nativeBuildInputs or [ ];
+      ++ nativeBuildInputs;
 
-      impureEnvVars =
-        lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ args.impureEnvVars or [ ];
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ impureEnvVars;
 
       installPhase = ''
         runHook preInstall
@@ -176,7 +178,7 @@ lib.extendMkDerivation {
         runHook postFixup
       '';
 
-      passthru = args.passthru or { } // {
+      passthru = passthru // {
         inherit fetcherVersion;
         serve = callPackage ./serve.nix {
           inherit pnpm; # from args
