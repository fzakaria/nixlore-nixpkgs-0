From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] coc-sh: add updateScript
Date: Mon, 24 Nov 2025 23:34:15 +0000
Message-ID: <464741.patch.e20f3512a1bd@nixpkgs.nixlore.dev>
In-Reply-To: <464741@nixpkgs.nixlore.dev>
References: <464741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464741/commits/e20f3512a1bd64e80b98d2f63ed841bcfd7d6dd5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coc-sh/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coc-sh/package.nix b/pkgs/by-name/co/coc-sh/package.nix
index ab800f279348..657391ca6b6a 100644
--- a/pkgs/by-name/co/coc-sh/package.nix
+++ b/pkgs/by-name/co/coc-sh/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -22,6 +23,8 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsHash = "sha256-N8bXRtTEKu9yuUnfv4oIokM74KWnqfTLVh5EvS0b1sw=";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "bash-language-server for coc.nvim";
     homepage = "https://github.com/josa42/coc-sh";
