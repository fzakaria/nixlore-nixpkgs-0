From: "asiantuntija" <8327991+asiantuntija@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goose-desktop: 1.49.0 -> 1.55.0
Date: Sat, 03 Oct 2026 19:40:15 +0000
Message-ID: <569940.patch.985c457427fd@nixpkgs.nixlore.dev>
In-Reply-To: <569940@nixpkgs.nixlore.dev>
References: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940/commits/985c457427fd513482042c1d4c3b94097e8452de
X-GitHub-Login: asiantuntija
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aaif-goose/goose/releases/tag/v1.55.0

Depends on goose-cli update to 1.55.0: the version and src are
inherited from goose-cli, so the pnpmDeps hash is bumped for the new
ui/ tree.

The @aaif/goose-sdk UI workspace was replaced by @aaif/goose-acp-client
in 1.53.0: it is added to pnpmWorkspaces and the pre-packaging build
step now builds goose-acp-client instead of sdk. ui/pnpm-lock.yaml is
unchanged from 1.53.0 through 1.55.0, so no further changes were needed
for 1.54.0 or 1.55.0.

Assisted-by: goose (Qwen3.8 Flash Next)
---
 pkgs/by-name/go/goose-desktop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index 01680a6f7579..cf58ecbeb20e 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   pnpmWorkspaces = [
     "@aaif/goose-binary-linux-x64"
-    "@aaif/goose-sdk"
+    "@aaif/goose-acp-client"
     "goose-app"
   ];
   # Keep the fixed-output dependency fetch scoped to the only supported desktop platform.
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-FpnWCJsytxJ5w9yqWayU2ZNDCm7RgubU34ouIeNWqfA=";
+    hash = "sha256-zdWZTQ4l0ULsCDBIosAV/pBe5zFTYjLrTcNFq30C3F8=";
   };
 
   strictDeps = true;
@@ -128,9 +128,9 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 ${lib.getExe goose-cli} desktop/src/bin/goose
     patchShebangs desktop/node_modules desktop/src/bin
 
-    # @aaif/goose-sdk's package.json points at dist/, which must be built
-    # (schema generation + tsc) before vite can resolve the workspace dep
-    pnpm --dir sdk run build
+    # @aaif/goose-acp-client's package.json points at dist/, which must be
+    # built (schema generation + tsc) before vite can resolve the workspace dep
+    pnpm --dir goose-acp-client run build
 
     node desktop/scripts/prepare-platform-binaries.js
     pnpm --dir desktop run i18n:compile
