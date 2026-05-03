From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flood: refactor
Date: Sun, 03 May 2026 00:47:01 +0000
Message-ID: <516006.patch.cb762b7ce76d@nixpkgs.nixlore.dev>
In-Reply-To: <516006@nixpkgs.nixlore.dev>
References: <516006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516006/commits/cb762b7ce76de0e075289602d7bf6b1bc9805514
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flood/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flood/package.nix b/pkgs/by-name/fl/flood/package.nix
index 73d1e6215247..df630fb8d66a 100644
--- a/pkgs/by-name/fl/flood/package.nix
+++ b/pkgs/by-name/fl/flood/package.nix
@@ -8,23 +8,23 @@
   pnpmConfigHook,
   nix-update-script,
 }:
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "flood";
   version = "4.13.10";
 
   src = fetchFromGitHub {
     owner = "jesec";
     repo = "flood";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-b2Va/t1yiIo1cmxSXfFd74z7pc3NjRCktioqEKxzUJI=";
   };
 
   nativeBuildInputs = [ pnpm_9 ];
   npmConfigHook = pnpmConfigHook;
-  npmDeps = pnpmDeps;
+  npmDeps = finalAttrs.pnpmDeps;
   dontNpmPrune = true;
   pnpmDeps = fetchPnpmDeps {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
@@ -44,6 +44,7 @@ buildNpmPackage rec {
   meta = {
     description = "Modern web UI for various torrent clients with a Node.js backend and React frontend";
     homepage = "https://flood.js.org";
+    changelog = "https://github.com/jesec/flood/releases/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       azahi
@@ -53,4 +54,4 @@ buildNpmPackage rec {
     ];
     mainProgram = "flood";
   };
-}
+})
