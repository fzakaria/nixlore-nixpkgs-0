From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] alcom: add name to npmDeps derivation
Date: Thu, 25 Jun 2026 16:08:55 +0000
Message-ID: <535321.patch.e60a48c2ea68@nixpkgs.nixlore.dev>
In-Reply-To: <535321@nixpkgs.nixlore.dev>
References: <535321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535321/commits/e60a48c2ea6819368d5425ccffc856952d009370
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d53a90818cae9413d94aebf5e5c007271a4e230)
---
 pkgs/by-name/al/alcom/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index 30268c8c0e23..eca1d1b51a5c 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -53,6 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildAndTestSubdir = subdir;
 
   npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/${subdir}";
     hash = "sha256-VyA2c2659Kg1DjLmmtvSAivltdraSBNArIu1XGENGmQ=";
