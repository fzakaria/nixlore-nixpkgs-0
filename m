From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fetchPnpmDeps: add support for npm mirror
Date: Sat, 25 Apr 2026 20:25:15 +0000
Message-ID: <513452.patch.fb60ab062492@nixpkgs.nixlore.dev>
In-Reply-To: <513452@nixpkgs.nixlore.dev>
References: <513452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513452/commits/fb60ab06249256441fe3f4f4dd50641e3718f6a0
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This deprecated NIX_NPM_REGISTRY as it's only used in fetchPnpmDeps.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../build-support/node/fetch-pnpm-deps/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 529370d302d9..5b7b6d5f2624 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -79,11 +79,21 @@ in
           ++ args.nativeBuildInputs or [ ];
 
           impureEnvVars =
-            lib.fetchers.proxyImpureEnvVars ++ [ "NIX_NPM_REGISTRY" ] ++ args.impureEnvVars or [ ];
+            lib.fetchers.proxyImpureEnvVars
+            ++ [
+              "NIX_NPM_REGISTRY"
+              "NIX_MIRRORS_npm"
+            ]
+            ++ args.impureEnvVars or [ ];
 
           installPhase = ''
             runHook preInstall
 
+            if [ -n "$NIX_NPM_REGISTRY" ]; then
+              echo "WARNING: Setting NIX_NPM_REGISTRY is deprecated. Please use NIX_MIRRORS_npm="https://my-npm.mirror.tld/" instead"
+              [ -z "$NIX_MIRRORS_npm" ] && export NIX_MIRRORS_npm="$NIX_NPM_REGISTRY"
+            fi
+
             lockfileVersion="$(yq -r .lockfileVersion pnpm-lock.yaml)"
             if [[ ''${lockfileVersion:0:1} -gt ${lib.versions.major pnpm.version} ]]; then
               echo "ERROR: lockfileVersion $lockfileVersion in pnpm-lock.yaml is too new for the provided pnpm version ${lib.versions.major pnpm.version}!"
@@ -122,7 +132,7 @@ in
                 --ignore-scripts \
                 ${lib.escapeShellArgs filterFlags} \
                 ${lib.escapeShellArgs pnpmInstallFlags} \
-                --registry="$NIX_NPM_REGISTRY" \
+                --registry "$NIX_MIRRORS_npm" \
                 --frozen-lockfile
 
             # Store newer fetcherVersion in case pnpmConfigHook also needs it
