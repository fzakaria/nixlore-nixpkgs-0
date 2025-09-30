From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] emacsPackages.cask: replace install with installBin
Date: Tue, 30 Sep 2025 19:00:52 +0000
Message-ID: <447561.patch.56003004c96d@nixpkgs.nixlore.dev>
In-Reply-To: <447561@nixpkgs.nixlore.dev>
References: <447561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447561/commits/56003004c96dc87df4f4f8bad30a04794f811a3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ae67070d1c974a558f4498a2a82a0c5aaad8ee2)
---
 .../emacs/elisp-packages/manual-packages/cask/package.nix  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
index a344978ebf33..88c536062802 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -4,10 +4,10 @@
   cl-generic,
   cl-lib,
   commander,
-
   epl,
   f,
   fetchFromGitHub,
+  installShellFiles,
   git,
   melpaBuild,
   package-build,
@@ -27,6 +27,8 @@ melpaBuild (finalAttrs: {
     hash = "sha256-91rJFsp2SLk/JY+v6G5JmXH5bg9QnT+qhI8ccNJlI4A=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   patches = [
     # Uses LISPDIR substitution var
     ./0000-cask-lispdir.diff
@@ -51,9 +53,8 @@ melpaBuild (finalAttrs: {
       substituteAllInPlace bin/cask
   '';
 
-  # TODO: use installBin as soon as installBin arrives Master branch
   postInstall = ''
-    install -D -t $out/bin bin/cask
+    installBin bin/cask
   '';
 
   meta = {
