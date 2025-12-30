From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] beamPackages.mixRelease: fix mixNixDeps building
Date: Tue, 30 Dec 2025 05:17:29 +0000
Message-ID: <475224.patch.6a187b67638f@nixpkgs.nixlore.dev>
In-Reply-To: <475224@nixpkgs.nixlore.dev>
References: <475224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475224/commits/6a187b67638f85cec51ee0a2024e367ae3c27ef2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 7204c03bf567..bbbca0625b44 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -16,6 +16,7 @@
   gnused,
   gnugrep,
   gawk,
+  mixBuildDirHook,
 }@inputs:
 
 {
@@ -108,6 +109,7 @@ stdenv.mkDerivation (
           elixir
           hex
           git
+          mixBuildDirHook
         ]
       ++
         # Mix deps
@@ -184,13 +186,12 @@ stdenv.mkDerivation (
         ${lib.optionalString (mixNixDeps != { }) ''
           mkdir -p deps
 
-          ${lib.concatMapStringsSep "\n" (dep: ''
-            dep_name=$(basename ${dep} | cut -d '-' -f2)
-            dep_path="deps/$dep_name"
+          ${lib.concatMapAttrsStringSep "\n" (name: dep: ''
+            dep_path="deps/${name}"
             if [ -d "${dep}/src" ]; then
-              ln -s ${dep}/src $dep_path
+              ln -sv ${dep}/src $dep_path
             fi
-          '') (builtins.attrValues mixNixDeps)}
+          '') mixNixDeps}
         ''}
 
         # Symlink deps to build root. Similar to above, but allows for mixFodDeps
