From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] top-level/impure: simplify argument handling
Date: Sun, 19 Jul 2026 00:16:32 +0000
Message-ID: <543362.patch.ce82fbead78d@nixpkgs.nixlore.dev>
In-Reply-To: <543362@nixpkgs.nixlore.dev>
References: <543362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543362/commits/ce82fbead78d17840a9ceea1b3c1441434a8e19c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system and crossSystem must be named, but their pattern defaults are not included in args. Use null to make these dummy defaults explicit.
---
 pkgs/top-level/impure.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
index b1371e5fef8e..504e79619c24 100644
--- a/pkgs/top-level/impure.nix
+++ b/pkgs/top-level/impure.nix
@@ -3,12 +3,6 @@
   for the meaning of each argument.
 */
 
-let
-
-  homeDir = builtins.getEnv "HOME";
-
-in
-
 {
   # We put legacy `system` into `localSystem`, if `localSystem` was not passed.
   # If neither is passed, assume we are building packages on the current
@@ -19,14 +13,15 @@ in
 
   # These are needed only because nix's `--arg` command-line logic doesn't work
   # with unnamed parameters allowed by ...
-  system ? localSystem.system,
-  crossSystem ? localSystem,
+  system ? null,
+  crossSystem ? null,
 
   # Fallback: The contents of the configuration file found at $NIXPKGS_CONFIG or
   # $HOME/.config/nixpkgs/config.nix.
   config ?
     let
       configFile = builtins.getEnv "NIXPKGS_CONFIG";
+      homeDir = builtins.getEnv "HOME";
       configFile2 = homeDir + "/.config/nixpkgs/config.nix";
       configFile3 = homeDir + "/.nixpkgs/config.nix"; # obsolete
     in
@@ -49,8 +44,7 @@ in
 
 # If `localSystem` was explicitly passed, legacy `system` should
 # not be passed, and vice-versa.
-assert args ? localSystem -> !(args ? system);
-assert args ? system -> !(args ? localSystem);
+assert !(args ? localSystem && args ? system);
 
 import ./. (
   removeAttrs args [ "system" ]
