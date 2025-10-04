From: "Birdee" <85372418+BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Sat, 04 Oct 2025 05:14:00 +0000
Message-ID: <448444.patch.bc27b7ab1d9b@nixpkgs.nixlore.dev>
In-Reply-To: <448444@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444/commits/bc27b7ab1d9b4780f0c91d3a48f15e19cfe73550
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  2 ++
 .../lua-5/build-luarocks-package.nix          | 32 ++++++++-----------
 2 files changed, 15 insertions(+), 19 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index baa6daea1584..6f577290efb0 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -435,6 +435,8 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
 - `waydroid-nftables` is a new variant of `waydroid` that supports nftables instead of iptables.
   If your previous configuration included a secret reference like `server.secret_key = "@SEARX_SECRET_KEY@"`, you must migrate to the new envsubst syntax: `server.secret_key = "$SEARX_SECRET_KEY"`.
 
+- `buildLuarocksPackage` now builds the package in the `buildPhase` rather than the `installPhase` so that the tests in `checkPhase` are ran after the package is built. This is because `luarocks test` expects compiled modules to be built already in order for tests to `require` them.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
index 2c7450aa40d2..917d38f4db6e 100644
--- a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
+++ b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
@@ -184,6 +184,10 @@ let
           cp ${self.knownRockspec} "$rockspecFilename"
         ''
         + ''
+          LUAROCKS_EXTRA_ARGS=""
+          if (( ''${NIX_DEBUG:-0} >= 1 )); then
+              LUAROCKS_EXTRA_ARGS=" --verbose"
+          fi
           runHook postConfigure
         '';
 
@@ -193,10 +197,15 @@ let
           source ${lua}/nix-support/utils.sh
           nix_debug "Using LUAROCKS_CONFIG=$LUAROCKS_CONFIG"
 
-          LUAROCKS_EXTRA_ARGS=""
-          if (( ''${NIX_DEBUG:-0} >= 1 )); then
-              LUAROCKS_EXTRA_ARGS=" --verbose"
-          fi
+          # luarocks make assumes sources are available in cwd
+          # After the build is complete, it also installs the rock.
+          # If no argument is given, it looks for a rockspec in the current directory
+          # but some packages have several rockspecs in their source directory so
+          # we force the use of the upper level since it is
+          # the sole rockspec in that folder
+          # maybe we could reestablish dependency checking via passing --rock-trees
+          nix_debug "ROCKSPEC $rockspecFilename"
+          luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$out ''${rockspecFilename}
 
           runHook postBuild
         '';
@@ -209,21 +218,6 @@ let
 
         installPhase = ''
           runHook preInstall
-
-          # work around failing luarocks test for Write access
-          mkdir -p $out
-
-          # luarocks make assumes sources are available in cwd
-          # After the build is complete, it also installs the rock.
-          # If no argument is given, it looks for a rockspec in the current directory
-          # but some packages have several rockspecs in their source directory so
-          # we force the use of the upper level since it is
-          # the sole rockspec in that folder
-          # maybe we could reestablish dependency checking via passing --rock-trees
-
-          nix_debug "ROCKSPEC $rockspecFilename"
-          luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$out ''${rockspecFilename}
-
           runHook postInstall
         '';
 
