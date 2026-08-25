From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: 4.94.0 -> 4.125.0
Date: Tue, 25 Aug 2026 13:50:34 +0000
Message-ID: <556410.patch.f6f9a7b776ab@nixpkgs.nixlore.dev>
In-Reply-To: <556410@nixpkgs.nixlore.dev>
References: <556410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556410/commits/f6f9a7b776abf1111e9499d66e5f6601c829b979
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cloudflare/workers-sdk/compare/wrangler@4.94.0...wrangler@4.125.0
---
 pkgs/by-name/wr/wrangler/package.nix | 31 +++++++---------------------
 1 file changed, 8 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index a736aaacb7d9..6f12e0d19e2e 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wrangler";
-  version = "4.94.0";
+  version = "4.125.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "workers-sdk";
     rev = "wrangler@${finalAttrs.version}";
-    hash = "sha256-GW/esuGs7EdIDAUfx4ieTyZ8I84MnnZFW04LucGmbDI=";
+    hash = "sha256-4waGrQngRu4YTufvGJDoxP5pqXFwtJJ2IRSru3+R82w=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-FLbECanDqNZ05K2JHXv8lIgNM6oUtYxWrUw54IeEf5A=";
+    hash = "sha256-3Ma7zMlFtOKYgEKCS0eZM9+lKiVH7tnTsbjzQIJN7OI=";
   };
   # pnpm packageManager version in workers-sdk root package.json may not match nixpkgs
   postPatch = ''
@@ -72,27 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
     autoPatchelfHook
   ];
 
-  # @cloudflare/vitest-pool-workers wanted to run a server as part of the build process
-  # so I simply removed it
-  postBuild =
-    let
-      extraDeps = [
-        "unenv-preset"
-        "workers-utils"
-        "local-explorer-ui"
-        "codemod"
-        "cli-shared-helpers"
-        "miniflare"
-        "wrangler"
-      ];
-    in
-    ''
-      mv packages/vitest-pool-workers packages/~vitest-pool-workers
+  # Avoid V8 heap exhaustion on aarch64-darwin.
+  env.NODE_OPTIONS = "--max-old-space-size=4096";
 
-      for pkg in ${toString extraDeps}; do
-        NODE_ENV="production" pnpm --filter "$pkg" run build
-      done
-    '';
+  postBuild = ''
+    NODE_ENV="production" pnpm --filter wrangler... run build
+  '';
 
   installPhase = ''
     runHook preInstall
