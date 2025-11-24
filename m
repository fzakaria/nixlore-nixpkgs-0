From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] coc-git: add updateScript
Date: Mon, 24 Nov 2025 23:34:13 +0000
Message-ID: <464741.patch.b5f8fa72904a@nixpkgs.nixlore.dev>
In-Reply-To: <464741@nixpkgs.nixlore.dev>
References: <464741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464741/commits/b5f8fa72904ad2b08729689e67eb10e2f0198b0f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-git/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coc-git/package.nix b/pkgs/by-name/co/coc-git/package.nix
index bfe5a4445631..f8bf1eda801f 100644
--- a/pkgs/by-name/co/coc-git/package.nix
+++ b/pkgs/by-name/co/coc-git/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -23,6 +24,8 @@ buildNpmPackage (finalAttrs: {
 
   npmBuildScript = "prepare";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Git integration of coc.nvim";
     homepage = "https://github.com/neoclide/coc-git";
