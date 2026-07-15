From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.nixos-functions: check that toplevel assertions are lazy
Date: Wed, 15 Jul 2026 17:48:54 +0000
Message-ID: <542309.patch.348a40d1f78e@nixpkgs.nixlore.dev>
In-Reply-To: <542309@nixpkgs.nixlore.dev>
References: <542309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542309/commits/348a40d1f78e6e06e42da6746440a6a098d80a4d
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evaluating cheap attributes of config.system.build.toplevel, such as
its name (which `nix flake show` does), must not force the module
system assertions, since those can instantiate thousands of
derivations. The assertions must still fail the evaluation when the
toplevel derivation itself is instantiated.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/test/nixos-functions/default.nix | 40 +++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
index f6c73a712607..8bac6406cba4 100644
--- a/pkgs/test/nixos-functions/default.nix
+++ b/pkgs/test/nixos-functions/default.nix
@@ -20,11 +20,11 @@ let
     versionSuffix = "test";
     label = "test";
   };
-in
-lib.optionalAttrs (stdenv.hostPlatform.isLinux) (
-  lib.recurseIntoAttrs {
-    nixos-test =
-      (pkgs.nixos {
+
+  minimalSystem =
+    module:
+    pkgs.nixos [
+      {
         system.nixos = dummyVersioning;
         boot.loader.grub.enable = false;
         fileSystems."/" = {
@@ -32,6 +32,34 @@ lib.optionalAttrs (stdenv.hostPlatform.isLinux) (
           fsType = "none";
         };
         system.stateVersion = lib.trivial.release;
-      }).toplevel;
+      }
+      module
+    ];
+in
+lib.optionalAttrs (stdenv.hostPlatform.isLinux) (
+  lib.recurseIntoAttrs {
+    nixos-test = (minimalSystem { }).toplevel;
+
+    # Cheap attributes of the toplevel derivation, such as its name (which
+    # `nix flake show` evaluates), must be accessible without checking
+    # assertions, since those force large parts of the configuration and can
+    # instantiate thousands of derivations. The assertions must still be
+    # checked when the derivation itself is instantiated.
+    nixos-toplevel-assertions-are-lazy =
+      let
+        toplevel =
+          (minimalSystem {
+            assertions = [
+              {
+                assertion = false;
+                message = "failed assertions must not block evaluation of the system name";
+              }
+            ];
+          }).toplevel;
+      in
+      assert (builtins.tryEval toplevel.name).success;
+      assert lib.hasPrefix "nixos-system-" toplevel.name;
+      assert !(builtins.tryEval toplevel.drvPath).success;
+      pkgs.emptyFile;
   }
 )
