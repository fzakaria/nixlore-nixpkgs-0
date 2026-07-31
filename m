From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetch-pnpm-deps: add support for pnpm 12
Date: Fri, 31 Jul 2026 02:21:43 +0000
Message-ID: <547612.patch.3795763b4239@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612/commits/3795763b4239449942610d3aa2d92397d51d193f
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-pnpm-deps/default.nix          | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 7d06e4074207..cc48f2b57e5f 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -59,7 +59,7 @@ in
 
     assert
       !(fetcherVersion == 1 || fetcherVersion == 2)
-      || throw "fetchPnpmDeps: `fetcherVersion = ${toString fetcherVersion}` was removed in the 26.11 release. Please migrate `${pname}` to `fetcherVersion = 3` and regenerate the hash. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
+      || throw "fetchPnpmDeps: `fetcherVersion = ${toString fetcherVersion}` was removed in the 26.11 release. Please migrate `${pname}` to `fetcherVersion = 4` and regenerate the hash. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
 
     assert
       builtins.elem fetcherVersion supportedFetcherVersions
@@ -67,7 +67,7 @@ in
 
     assert
       !(fetcherVersion == 3 && lib.versionAtLeast pnpm.version "11.0.0")
-      || throw "fetchPnpmDeps `fetcherVersion = 3` is no longer supported for `pnpm_11`. Please upgrade to the latest, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
+      || throw "fetchPnpmDeps `fetcherVersion = 3` is no longer supported for `pnpm_11` or newer. Please upgrade to the latest, see https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion.";
 
     stdenvNoCC.mkDerivation (
       finalAttrs:
@@ -81,6 +81,7 @@ in
             jq
             moreutils
             pnpm # from args
+            pnpm.nodejs-slim
             pnpm-fixup-state-db'
             sqlite
             writableTmpDirAsHomeHook
@@ -141,13 +142,20 @@ in
 
             # pnpm is going to warn us about using --force
             # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
+            local installFlagsArray=(
+              "--force"
+              "--ignore-scripts"
+              "--frozen-lockfile"
+            )
+
+            if [[ -n "$NIX_NPM_REGISTRY" ]]; then
+              installFlagsArray+=("--registry=$NIX_NPM_REGISTRY")
+            fi
+
             pnpm install \
-                --force \
-                --ignore-scripts \
                 ${lib.escapeShellArgs filterFlags} \
                 ${lib.escapeShellArgs pnpmInstallFlags} \
-                --registry="$NIX_NPM_REGISTRY" \
-                --frozen-lockfile
+                "''${installFlagsArray[@]}"
 
             # Record the fetcherVersion in the output for introspection.
             echo ${toString fetcherVersion} > $out/.fetcher-version
