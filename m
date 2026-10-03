From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] julia.withPackages: reuse Julia's bundled precompiled stdlib caches
Date: Sat, 03 Oct 2026 21:49:48 +0000
Message-ID: <569972.patch.a052bfe56767@nixpkgs.nixlore.dev>
In-Reply-To: <569972@nixpkgs.nixlore.dev>
References: <569972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569972/commits/a052bfe56767e9d50603c51912d9f0cd8914ae69
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/default.nix | 13 ++++++++-----
 pkgs/development/julia-modules/default.nix   |  3 ++-
 pkgs/development/julia-modules/depot.nix     |  5 ++++-
 3 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/julia/default.nix b/pkgs/development/compilers/julia/default.nix
index 8a1b81955715..e6a0d339d642 100644
--- a/pkgs/development/compilers/julia/default.nix
+++ b/pkgs/development/compilers/julia/default.nix
@@ -12,11 +12,14 @@ let
 
   wrapJulia =
     julia:
-    julia.overrideAttrs (oldAttrs: {
-      passthru = (oldAttrs.passthru or { }) // {
-        withPackages = juliaWithPackages.override { inherit julia; };
-      };
-    });
+    julia.overrideAttrs (
+      finalAttrs: oldAttrs: {
+        passthru = (oldAttrs.passthru or { }) // {
+          bundledDepot = "${finalAttrs.finalPackage}/share/julia";
+          withPackages = juliaWithPackages.override { julia = finalAttrs.finalPackage; };
+        };
+      }
+    );
 
 in
 
diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
index 5cd490c543be..85ba1c5eb7eb 100644
--- a/pkgs/development/julia-modules/default.nix
+++ b/pkgs/development/julia-modules/default.nix
@@ -60,6 +60,7 @@ let
       {
         nativeBuildInputs = [ makeWrapper ];
         inherit makeWrapperArgs;
+        passthru = { inherit (julia) bundledDepot; };
       }
       ''
         mkdir -p $out/bin
@@ -312,7 +313,7 @@ runCommand "julia-${julia.version}-env"
     ''
       mkdir -p $out/bin
       makeWrapper ${juliaWrapped}/bin/julia $out/bin/julia \
-        --suffix JULIA_DEPOT_PATH : "${projectAndDepot}/depot" \
+        --suffix JULIA_DEPOT_PATH : "${projectAndDepot}/depot:${julia.bundledDepot}" \
         --set-default JULIA_PROJECT "${projectAndDepot}/project" \
         --set-default JULIA_LOAD_PATH '@:${projectAndDepot}/project/Project.toml:@v#.#:@stdlib'
     ''
diff --git a/pkgs/development/julia-modules/depot.nix b/pkgs/development/julia-modules/depot.nix
index bf461f3e3759..5bfc75fabfa6 100644
--- a/pkgs/development/julia-modules/depot.nix
+++ b/pkgs/development/julia-modules/depot.nix
@@ -62,7 +62,10 @@ runCommand "julia-depot"
       cp "$project/Project.toml" "$JULIA_PROJECT/Project.toml"
 
       mkdir -p $out/depot/artifacts
-      export JULIA_DEPOT_PATH="$out/depot"
+
+      # Keep Julia's bundled depot on the path, to avoid recompiling stdlibs
+      export JULIA_DEPOT_PATH="$out/depot:${julia.bundledDepot}"
+
       cp ${overridesToml} $out/depot/artifacts/Overrides.toml
 
       # These can be useful to debug problems
