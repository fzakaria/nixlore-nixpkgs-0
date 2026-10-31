From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "afew: fix documentation build with sphinx in postInstall"
Date: Sat, 31 Oct 2026 16:07:58 +0000
Message-ID: <581460.patch.eb95a79db6ef@nixpkgs.nixlore.dev>
In-Reply-To: <581460@nixpkgs.nixlore.dev>
References: <581460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581460/commits/eb95a79db6ef3c060d75621cc224ae88bca6ae45
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 23de7d57cf47344cd53724b680c788ae54340396.

With https://github.com/NixOS/nixpkgs/pull/573479 in-tree we don't need
this anymore.
---
 pkgs/by-name/af/afew/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
index 7d677f205bbd..4a73e3afecd7 100644
--- a/pkgs/by-name/af/afew/package.nix
+++ b/pkgs/by-name/af/afew/package.nix
@@ -25,7 +25,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.sphinxHook
   ];
 
-  sphinxRoot = "docs";
   sphinxBuilders = [
     "html"
     "man"
@@ -59,12 +58,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "man"
   ];
 
-  # Workaround for upstream packaging paths, can be removed once #573479 is resolved
-  postInstall = ''
-    sphinx-build -b man docs docs/build/man
-    install -Dm644 docs/build/man/*.1 -t $man/share/man/man1/
-  '';
-
   meta = {
     homepage = "https://github.com/afewmail/afew";
     description = "Initial tagging script for notmuch mail";
