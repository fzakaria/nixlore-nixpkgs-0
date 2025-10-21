From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hsqml: fix eval
Date: Tue, 21 Oct 2025 08:25:55 +0000
Message-ID: <454136.patch.186273c7b716@nixpkgs.nixlore.dev>
In-Reply-To: <454136@nixpkgs.nixlore.dev>
References: <454136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454136/commits/186273c7b7160160654428144cd8f5367e76b40a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qt5Full has been removed, but the package is not built on hydra, so GHA
eval didn't catch it.

This package is marked as "doesn't build because of deprecated webkit
version" in `main.yaml`, so there's not much to do right now, despite
removing the broken reference.
---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 77aa797f0ff5..bac1bf0a28de 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -580,7 +580,7 @@ builtins.intersectAttrs super {
   gi-gtk-declarative = dontCheck super.gi-gtk-declarative;
   gi-gtk-declarative-app-simple = dontCheck super.gi-gtk-declarative-app-simple;
   hsqml = dontCheck (
-    addExtraLibraries [ pkgs.libGLU pkgs.libGL ] (super.hsqml.override { qt5 = pkgs.qt5Full; })
+    addExtraLibraries [ pkgs.libGLU pkgs.libGL ] super.hsqml
   );
   monomer = dontCheck super.monomer;
 
