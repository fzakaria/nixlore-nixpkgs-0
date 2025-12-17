From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ty: ignore unstable releases
Date: Wed, 17 Dec 2025 00:17:34 +0000
Message-ID: <471500.patch.1bfe0c4fbca0@nixpkgs.nixlore.dev>
In-Reply-To: <471500@nixpkgs.nixlore.dev>
References: <471500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471500/commits/1bfe0c4fbca0d0990a1120b2ad6642dec68be3d6
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project is technically still in beta, as per https://astral.sh/blog/ty,
but the version number does not denote this.
---
 pkgs/by-name/ty/ty/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 2bf88883b4d6..d8329901eff8 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   );
 
   passthru = {
-    updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
+    updateScript = nix-update-script { };
   };
 
   meta = {
