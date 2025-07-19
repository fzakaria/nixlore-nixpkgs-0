From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flood: fix build failure
Date: Sat, 19 Jul 2025 10:49:43 +0000
Message-ID: <426633.patch.b21791994deb@nixpkgs.nixlore.dev>
In-Reply-To: <426633@nixpkgs.nixlore.dev>
References: <426633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426633/commits/b21791994debd066e520ca58a6e77cc4c9c61a48
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flood/package.nix b/pkgs/by-name/fl/flood/package.nix
index fd2cab7635d1..62da2fd3c343 100644
--- a/pkgs/by-name/fl/flood/package.nix
+++ b/pkgs/by-name/fl/flood/package.nix
@@ -20,6 +20,7 @@ buildNpmPackage rec {
 
   npmConfigHook = pnpm_9.configHook;
   npmDeps = pnpmDeps;
+  dontNpmPrune = true;
   pnpmDeps = pnpm_9.fetchDeps {
     inherit pname version src;
     fetcherVersion = 1;
