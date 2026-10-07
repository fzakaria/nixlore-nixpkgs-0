From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia.withPackages: fail the precompile when a transitive dependency fails
Date: Wed, 07 Oct 2026 19:07:50 +0000
Message-ID: <571467.patch.b1391734fc1d@nixpkgs.nixlore.dev>
In-Reply-To: <571467@nixpkgs.nixlore.dev>
References: <571467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571467/commits/b1391734fc1db76d3b4af58236c5029046d1fb97
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/depot.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/julia-modules/depot.nix b/pkgs/development/julia-modules/depot.nix
index bf461f3e3759..6667dba34421 100644
--- a/pkgs/development/julia-modules/depot.nix
+++ b/pkgs/development/julia-modules/depot.nix
@@ -120,7 +120,8 @@ runCommand "julia-depot"
             println("Precompiling with CPU_NAME = " * Sys.CPU_NAME)
           end
 
-          Pkg.precompile()
+          # strict=true so a transitive dependency that fails to precompile fails the build.
+          Pkg.precompile(strict=true)
         end
 
         # Remove the registry to save space
