From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: 3.3.0 -> 3.8.0
Date: Sat, 13 Jun 2026 03:22:55 +0000
Message-ID: <531221.patch.08d9a6e288e3@nixpkgs.nixlore.dev>
In-Reply-To: <531221@nixpkgs.nixlore.dev>
References: <531221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531221/commits/08d9a6e288e3c345f2afb692cb257be340641a7e
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostfolio/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index 04d19f30a190..8bb4f952379c 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -8,17 +8,18 @@
   prisma_7,
   prisma-engines_7,
   runtimeShell,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.3.0";
+  version = "3.8.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-74CqCDyLrn3//FiTfo6xR5jLyo4jU+daBF9ES/uQE3E=";
+    hash = "sha256-mQdrc9oNZ3l0lrnAV5U6zUz1Q5+ciCiVa9zrJRNOGuw=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -28,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-klWmB6LYf6h1WPi3AasDrdVdaPCyb5ePWuO9zqMcXys=";
+  npmDepsHash = "sha256-++ICsYnaK0gFxGiFyZ2m+p/8zeI0y+zS172E6I1bQEw=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
@@ -119,6 +120,8 @@ buildNpmPackage (finalAttrs: {
       "$apiModules"/.{bin,cache} \
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open Source Wealth Management Software";
     homepage = "https://github.com/ghostfolio/ghostfolio";
