From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] svelte-check: to pnpmBuildHook
Date: Sun, 09 Aug 2026 19:06:46 +0000
Message-ID: <550875.patch.fd3bbd75723f@nixpkgs.nixlore.dev>
In-Reply-To: <550875@nixpkgs.nixlore.dev>
References: <550875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550875/commits/fd3bbd75723f559470d08a0cdc815c5fa001d735
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svelte-check/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index 74b8de3644d4..9806cbdd312a 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpmConfigHook,
+  pnpmBuildHook,
   pnpm_10,
   nodejs,
   makeBinaryWrapper,
@@ -40,18 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
+    pnpmBuildHook
     pnpm
     makeBinaryWrapper
   ];
 
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm run --filter=svelte-check... build
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
