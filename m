From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writers: remove very old aliases
Date: Tue, 28 Oct 2025 14:23:07 +0000
Message-ID: <456468.patch.01ab58d05deb@nixpkgs.nixlore.dev>
In-Reply-To: <456468@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468/commits/01ab58d05deb7d63748f6d421122ffe49d29e142
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/aliases.nix | 33 --------------------------
 pkgs/build-support/writers/default.nix | 10 ++------
 2 files changed, 2 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/build-support/writers/aliases.nix

diff --git a/pkgs/build-support/writers/aliases.nix b/pkgs/build-support/writers/aliases.nix
deleted file mode 100644
index cf369a34b828..000000000000
--- a/pkgs/build-support/writers/aliases.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-lib: prev:
-
-let
-  # Removing recurseForDerivation prevents derivations of aliased attribute
-  # set to appear while listing all the packages available.
-  removeRecurseForDerivations =
-    alias:
-    if alias.recurseForDerivations or false then
-      lib.removeAttrs alias [ "recurseForDerivations" ]
-    else
-      alias;
-
-  # Disabling distribution prevents top-level aliases for non-recursed package
-  # sets from building on Hydra.
-  removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
-
-  # Make sure that we are not shadowing something from
-  # writers.
-  checkInPkgs =
-    n: alias: if builtins.hasAttr n prev then throw "Alias ${n} is still in writers" else alias;
-
-  mapAliases =
-    aliases:
-    lib.mapAttrs (
-      n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
-    ) aliases;
-
-in
-mapAliases {
-  # Cleanup before 22.05, Added 2021-12-11
-  writePython2 = "Python 2 is EOL and the use of writers.writePython2 is deprecated.";
-  writePython2Bin = "Python 2 is EOL and the use of writers.writePython2Bin is deprecated.";
-}
diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
index ad2be96f4b0b..46423a060540 100644
--- a/pkgs/build-support/writers/default.nix
+++ b/pkgs/build-support/writers/default.nix
@@ -1,13 +1,7 @@
-{
-  config,
-  lib,
-  callPackages,
-}:
+{ callPackages }:
 
 # If you are reading this, you can test these writers by running: nix-build . -A tests.writers
 let
-  aliases = if config.allowAliases then (import ./aliases.nix lib) else prev: { };
-
   # Writers for JSON-like data structures
   dataWriters = callPackages ./data.nix { };
 
@@ -16,4 +10,4 @@ let
 
   writers = scriptWriters // dataWriters;
 in
-writers // (aliases writers)
+writers
