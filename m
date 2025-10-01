From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing: Override kernel target for VM tests on 64-bit POWER
Date: Wed, 01 Oct 2025 14:37:08 +0000
Message-ID: <447751.patch.8cda4072a1a3@nixpkgs.nixlore.dev>
In-Reply-To: <447751@nixpkgs.nixlore.dev>
References: <447751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447751/commits/8cda4072a1a36dccfe503b747869d075051ebb30
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/testing/nodes.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 1f562a5f4f26..801f548a4745 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -24,9 +24,16 @@ let
 
   inherit (hostPkgs.stdenv) hostPlatform;
 
-  guestSystem =
+  guestPlatform =
     if hostPlatform.isLinux then
-      hostPlatform.system
+      hostPlatform
+      // lib.optionalAttrs (hostPlatform.isPower64) {
+        # QEMU PowerNV emuation has a 128MiB size limit on loadable kernel, but we default to an uncompressed one (>300MiB).
+        # Build a compressed one for VM testing.
+        linux-kernel = hostPlatform.linux-kernel // {
+          target = "zImage";
+        };
+      }
     else
       let
         hostToGuest = {
@@ -38,7 +45,9 @@ let
 
         message = "NixOS Test: don't know which VM guest system to pair with VM host system: ${hostPlatform.system}. Perhaps you intended to run the tests on a Linux host, or one of the following systems that may run NixOS tests: ${supportedHosts}";
       in
-      hostToGuest.${hostPlatform.system} or (throw message);
+      {
+        system = hostToGuest.${hostPlatform.system} or (throw message);
+      };
 
   baseOS = import ../eval-config.nix {
     inherit lib;
@@ -64,8 +73,7 @@ let
           key = "nodes.nix-pkgs";
           config = optionalAttrs (!config.node.pkgsReadOnly) (
             mkIf (!options.nixpkgs.pkgs.isDefined) {
-              # TODO: switch to nixpkgs.hostPlatform and make sure containers-imperative test still evaluates.
-              nixpkgs.system = guestSystem;
+              nixpkgs.hostPlatform = guestPlatform;
             }
           );
         }
