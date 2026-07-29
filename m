From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] nixos-vars: Fix up example nixos-vars: nixos-vars: Some of the comments were outdated, the flake example had typos, etc
Date: Wed, 29 Jul 2026 18:51:19 +0000
Message-ID: <547171.patch.31835e548723@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/31835e548723ca47c2b8ce0e6f0d01f24d986165
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 .../ni/nixos-vars/example/flake/flake.nix     |  6 ++--
 .../by-name/ni/nixos-vars/src/nix/jsonify.nix | 34 ++++++++-----------
 2 files changed, 17 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index 1edb23ea4156..265a3f226130 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -3,7 +3,7 @@
 
   outputs = inputs: {
     nixosConfigurations.example = inputs.nixpkgs.lib.nixosSystem {
-      system = "x86_64-linux";
+      system = "aarch64-linux";
 
       modules = [
         ../../src/nix/module.nix
@@ -11,9 +11,9 @@
       ];
     };
 
-    varsConfigurations.differentTargetArch = import ../../src/nix/jsonify.nix {
+    varsConfigurations.differentArch = import ../../src/nix/jsonify.nix {
       config = inputs.self.nixosConfigurations.example;
-      pkgsTarget = inputs.nixpks.legacyPackages.aarch64-linux;
+      pkgsHost = inputs.nixpkgs.legacyPackages.x86_64-linux;
     };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
index 49a5726b4f0e..f3de2729c40a 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
@@ -1,9 +1,10 @@
-# Takes an evaluated configuration and prepares it to be consumed by the Python
-# side.
-#
-# The given package set needs to be the one of the current host, not the one of
-# the target host! (the one of the target host is the one the config has been
-# built with!)
+# Takes a configuration and prepares it to be consumed by the Python side.
+# There's three kinds of supported configurations:
+# - unevaluated NixOS configurations (will be evaluated with the target Nixpkgs
+#   instance
+# - evaluated NixOS configurations (the options will be extracted from the
+#   respective NixOS module)
+# - evaluated vars configurations (the script will then be a NOOP)
 #
 # Note that this is *not* a NixOS module! This will be evaluated by the vars
 # CLI.
@@ -13,27 +14,20 @@
   pkgsTarget ? null,
 }:
 let
-  pkgsHost' =
-    if pkgsHost != null then
-      pkgsHost
+  pkgsTarget' =
+    if pkgsTarget != null then
+      pkgsTarget
     else if config._type or null == "configuration" then
       config.pkgs
     else
-      import <nixpkgs>;
+      import <nixpkgs> { };
 
-  pkgsTarget' = if pkgsTarget != null then pkgsTarget else pkgsHost';
+  pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
 
   inherit (pkgsHost') lib;
 
   # If the configuration has been evaluated already, simply keep it that way.
-  # Otherwise, evaluate it. The thing is, we need a target-host-compatible copy
-  # of nixpkgs, and I'm not sure where to get one... (the current code reading
-  # it from the nix path is a stub)
-  #
-  # We might additionally also want to support passing already-jsonified
-  # configs, so advanced flakes/npins users can do it at their own pace
-  # (nixos-rebuild supports this!). That's an easy change though, so it's not
-  # worth thinking about just yet.
+  # Otherwise, evaluate it.
   cfg =
     if config._type or null == "configuration" then
       config.config.vars
@@ -45,7 +39,7 @@ let
         ];
       }).config.vars;
 
-  evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgsTarget').drvPath;
+  evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgsHost').drvPath;
 in
 # Make this call idempotent
 if config._type or null == "vars-configuration" then
