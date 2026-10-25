From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afew: fix documentation build with sphinx in postInstall
Date: Sun, 25 Oct 2026 10:36:41 +0000
Message-ID: <578744.patch.23de7d57cf47@nixpkgs.nixlore.dev>
In-Reply-To: <578744@nixpkgs.nixlore.dev>
References: <578744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578744/commits/23de7d57cf47344cd53724b680c788ae54340396
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only a workaound until #573479 hits master.
---
 pkgs/by-name/af/afew/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
index 4a73e3afecd7..7d677f205bbd 100644
--- a/pkgs/by-name/af/afew/package.nix
+++ b/pkgs/by-name/af/afew/package.nix
@@ -25,6 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.sphinxHook
   ];
 
+  sphinxRoot = "docs";
   sphinxBuilders = [
     "html"
     "man"
@@ -58,6 +59,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "man"
   ];
 
+  # Workaround for upstream packaging paths, can be removed once #573479 is resolved
+  postInstall = ''
+    sphinx-build -b man docs docs/build/man
+    install -Dm644 docs/build/man/*.1 -t $man/share/man/man1/
+  '';
+
   meta = {
     homepage = "https://github.com/afewmail/afew";
     description = "Initial tagging script for notmuch mail";
