From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] coc-docker: add updateScript
Date: Mon, 24 Nov 2025 23:34:12 +0000
Message-ID: <464741.patch.3b392d8d8218@nixpkgs.nixlore.dev>
In-Reply-To: <464741@nixpkgs.nixlore.dev>
References: <464741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464741/commits/3b392d8d821838612a3b4e9fb3b1ac4b2c9cdb23
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-docker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coc-docker/package.nix b/pkgs/by-name/co/coc-docker/package.nix
index 5bc473f46974..4b16887b22f5 100644
--- a/pkgs/by-name/co/coc-docker/package.nix
+++ b/pkgs/by-name/co/coc-docker/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -17,6 +18,8 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-ow9viEFfyBUM2yDa63+pQCg6R5cAmznanqfI131fRxc=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Docker language server extension using dockerfile-language-server-nodejs for coc.nvim";
     homepage = "https://github.com/josa42/coc-docker";
