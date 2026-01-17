From: "novenary" <novenary@kwak.zip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/documentation: use config.nix.package
Date: Sat, 17 Jan 2026 18:38:47 +0000
Message-ID: <481114.patch.644b2e55f7ae@nixpkgs.nixlore.dev>
In-Reply-To: <481114@nixpkgs.nixlore.dev>
References: <481114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481114/commits/644b2e55f7aef0469267daf77bf51c1fbf625bd4
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation builder's inputs are not overridable without patching
the module.
When selecting a different version or implementation of Nix for the
system, this still ends up consuming pkgs.nix, thus requiring an extra
package at build time (especially in the non-cross case).

Follow the trend set by various other modules and use the relevant
option.
---
 nixos/modules/misc/documentation.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
index d0017d57e868..803ff6f997e5 100644
--- a/nixos/modules/misc/documentation.nix
+++ b/nixos/modules/misc/documentation.nix
@@ -18,6 +18,7 @@ let
     concatMapStringsSep
     evalModules
     functionArgs
+    getBin
     hasSuffix
     isAttrs
     isDerivation
@@ -130,6 +131,7 @@ let
       in
       pkgs.runCommand "lazy-options.json"
         rec {
+          nativeBuildInputs = [ (getBin config.nix.package) ];
           # `lib` shares the `filteredModules` tree, so that `declarations` pointing
           # into it are stripped by the `extraSources` of `../../doc/manual`, just
           # like the ones pointing into `modules` and `nixos`.
@@ -152,7 +154,7 @@ let
           printf "%s" "$modules" > "$modulesPath"
           export NIX_STORE_DIR=$TMPDIR/store
           export NIX_STATE_DIR=$TMPDIR/state
-          ${pkgs.buildPackages.nix}/bin/nix-instantiate \
+          nix-instantiate \
             --show-trace \
             --eval --json --strict \
             --argstr libPath "$libPath" \
