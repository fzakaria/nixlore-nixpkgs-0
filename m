From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lua-modules: remove old throwing aliases
Date: Tue, 28 Oct 2025 14:23:08 +0000
Message-ID: <456468.patch.aeea2cf596aa@nixpkgs.nixlore.dev>
In-Reply-To: <456468@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468/commits/aeea2cf596aa71c03281ef7fade69c1bc2107bf3
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/lua-5/default.nix            |  7 ---
 pkgs/development/lua-modules/aliases.nix      | 46 -------------------
 2 files changed, 53 deletions(-)
 delete mode 100644 pkgs/development/lua-modules/aliases.nix

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 276b33c0defc..fd6ed6d800e1 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -1,11 +1,9 @@
 # similar to interpreters/python/default.nix
 {
   stdenv,
-  config,
   lib,
   callPackage,
   fetchFromGitHub,
-  fetchurl,
   makeBinaryWrapper,
 }:
 
@@ -62,12 +60,7 @@ let
                 selfTargetTarget = luaOnTargetForTarget.pkgs or { };
               };
 
-              aliases =
-                final: prev:
-                lib.optionalAttrs config.allowAliases (import ../../lua-modules/aliases.nix lib final prev);
-
               extensions = lib.composeManyExtensions [
-                aliases
                 generatedPackages
                 overriddenPackages
                 overrides
diff --git a/pkgs/development/lua-modules/aliases.nix b/pkgs/development/lua-modules/aliases.nix
deleted file mode 100644
index 5045f4ac165f..000000000000
--- a/pkgs/development/lua-modules/aliases.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-lib: self: super:
-
-### Deprecated aliases - for backward compatibility
-###
-### !!! NOTE !!!
-### Use `./remove-attr.py [attrname]` in this directory to remove your alias
-### from the `luaPackages` set without regenerating the entire file.
-
-let
-  inherit (lib)
-    dontDistribute
-    hasAttr
-    isDerivation
-    mapAttrs
-    ;
-
-  # Removing recurseForDerivation prevents derivations of aliased attribute
-  # set to appear while listing all the packages available.
-  removeRecurseForDerivations =
-    alias:
-    if alias.recurseForDerivations or false then
-      removeAttrs alias [ "recurseForDerivations" ]
-    else
-      alias;
-
-  # Disabling distribution prevents top-level aliases for non-recursed package
-  # sets from building on Hydra.
-  removeDistribute = alias: if isDerivation alias then dontDistribute alias else alias;
-
-  # Make sure that we are not shadowing something from node-packages.nix.
-  checkInPkgs =
-    n: alias: if hasAttr n super then throw "Alias ${n} is still in generated.nix" else alias;
-
-  mapAliases =
-    aliases:
-    mapAttrs (n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))) aliases;
-in
-
-mapAliases {
-  lpty = throw "lpy was removed because broken and unmaintained "; # added 2023-10-14
-  cyrussasl = throw "cyrussasl was removed because broken and unmaintained "; # added 2023-10-18
-  nlua-nvim = throw "nlua-nvim was removed, use neodev-nvim instead"; # added 2023-12-16
-  nvim-client = throw "nvim-client was removed because it is now part of neovim"; # added 2023-12-17
-  toml = throw "toml was removed because broken. You can use toml-edit instead"; # added 2024-06-25
-  nvim-dbee = throw "nvim-dbee was removed because broken. You can use vimPlugins.nvim-dbee instead"; # added 2024-06-25
-}
