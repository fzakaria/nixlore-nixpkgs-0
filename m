From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] git-run: add updateScript
Date: Mon, 24 Nov 2025 23:39:19 +0000
Message-ID: <464747.patch.67d97d883a2e@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/67d97d883a2e39d07fe48e59240b2d61d60818ee
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-run/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gi/git-run/package.nix b/pkgs/by-name/gi/git-run/package.nix
index 5522da1ade2e..0c82b1c6dff4 100644
--- a/pkgs/by-name/gi/git-run/package.nix
+++ b/pkgs/by-name/gi/git-run/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
@@ -29,6 +30,8 @@ buildNpmPackage rec {
     rm -f $out/lib/node_modules/${pname}/node_modules/.bin/rimraf
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Multiple git repository management tool";
     homepage = "https://mixu.net/gr/";
