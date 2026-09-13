From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetch-pnpm-deps: add support for pnpm 12
Date: Sun, 13 Sep 2026 15:44:24 +0000
Message-ID: <562923.patch.03c5d2ad52c1@nixpkgs.nixlore.dev>
In-Reply-To: <562923@nixpkgs.nixlore.dev>
References: <562923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562923/commits/03c5d2ad52c1022554505b9b50256a3f89ff1ca4
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3795763b4239449942610d3aa2d92397d51d193f)
---
 .../node/fetch-pnpm-deps/default.nix           | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/node/fetch-pnpm-deps/default.nix b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
index 3f6f517c58d4..eae7a575928e 100644
--- a/pkgs/build-support/node/fetch-pnpm-deps/default.nix
+++ b/pkgs/build-support/node/fetch-pnpm-deps/default.nix
@@ -69,7 +69,7 @@ in
     ) true;
 
     lib.warnIf (fetcherVersion < 3)
-      "fetchPnpmDeps: `fetcherVersion = ${toString fetcherVersion}` is deprecated and scheduled for removal in the 26.11 release. Please migrate `${pname}` to `fetcherVersion = 3` and regenerate the hash. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
+      "fetchPnpmDeps: `fetcherVersion = ${toString fetcherVersion}` is deprecated and scheduled for removal in the 26.11 release. Please migrate `${pname}` to `fetcherVersion = 4` and regenerate the hash. See https://nixos.org/manual/nixpkgs/stable/#javascript-pnpm-fetcherVersion."
 
       stdenvNoCC.mkDerivation
       (
@@ -84,6 +84,7 @@ in
               jq
               moreutils
               pnpm # from args
+              pnpm.nodejs-slim
               pnpm-fixup-state-db'
               sqlite
               writableTmpDirAsHomeHook
@@ -148,13 +149,20 @@ in
 
               # pnpm is going to warn us about using --force
               # --force allows us to fetch all dependencies including ones that aren't meant for our host platform
+              local installFlagsArray=(
+                "--force"
+                "--ignore-scripts"
+                "--frozen-lockfile"
+              )
+
+              if [[ -n "$NIX_NPM_REGISTRY" ]]; then
+                installFlagsArray+=("--registry=$NIX_NPM_REGISTRY")
+              fi
+
               pnpm install \
-                  --force \
-                  --ignore-scripts \
                   ${lib.escapeShellArgs filterFlags} \
                   ${lib.escapeShellArgs pnpmInstallFlags} \
-                  --registry="$NIX_NPM_REGISTRY" \
-                  --frozen-lockfile
+                  "''${installFlagsArray[@]}"
 
               # Store newer fetcherVersion in case pnpmConfigHook also needs it
               if [[ ${toString fetcherVersion} -gt 1 ]]; then
