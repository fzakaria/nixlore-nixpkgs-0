From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] json-server: fix updateScript
Date: Sat, 08 Nov 2025 05:06:39 +0000
Message-ID: <459666.patch.30bd6d8273b5@nixpkgs.nixlore.dev>
In-Reply-To: <459666@nixpkgs.nixlore.dev>
References: <459666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459666/commits/30bd6d8273b54ce6663b901452863b21e6394114
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/json-server/package.nix b/pkgs/by-name/js/json-server/package.nix
index 1ae45a94041b..01e8ed63c6e4 100644
--- a/pkgs/by-name/js/json-server/package.nix
+++ b/pkgs/by-name/js/json-server/package.nix
@@ -18,7 +18,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-HZmCxMKgxJ+ZiRDXh/iVmytNMbPoYzSuI0F8YmkcfZI=";
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
 
   meta = {
     description = "Get a full fake REST API with zero coding in less than 30 seconds";
