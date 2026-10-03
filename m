From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] julia.withPackages: symlink the registry for resolution instead of copying it
Date: Sat, 03 Oct 2026 21:49:47 +0000
Message-ID: <569972.patch.02a999df5663@nixpkgs.nixlore.dev>
In-Reply-To: <569972@nixpkgs.nixlore.dev>
References: <569972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569972/commits/02a999df56632bcfc068ad2afcd23a7762d1c7b1
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/package-closure.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/package-closure.nix b/pkgs/development/julia-modules/package-closure.nix
index f0095366455f..20bdf5432564 100644
--- a/pkgs/development/julia-modules/package-closure.nix
+++ b/pkgs/development/julia-modules/package-closure.nix
@@ -13,7 +13,6 @@
 let
   juliaExpression = packageNames: ''
     import Pkg
-    Pkg.Registry.add(Pkg.RegistrySpec(path="${augmentedRegistry}"))
 
     import Pkg.Types: Context, PackageSpec
 
@@ -74,6 +73,10 @@ runCommand "julia-package-closure.yml"
     mkdir home
     export HOME=$(pwd)/home
 
+    # Symlink the augmented registry so Julia doesn't copy it to the depot
+    mkdir -p "$HOME/.julia/registries"
+    ln -s "${augmentedRegistry}" "$HOME/.julia/registries/General"
+
     echo "Resolving Julia packages with the following inputs"
     echo "Julia: ${julia}"
     echo "Registry: ${augmentedRegistry}"
