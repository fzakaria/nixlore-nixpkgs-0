From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/qemu-vm: skip virtiofs runner without shares
Date: Thu, 05 Nov 2026 12:59:11 +0000
Message-ID: <583605.patch.f6eda126d35a@nixpkgs.nixlore.dev>
In-Reply-To: <583605@nixpkgs.nixlore.dev>
References: <583605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583605/commits/f6eda126d35a893ba435a2e22a73aa11a6ef2836
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes nixosTests.hibernate that resets the shared directories and
crashes inside the runner script:

for defin in args.virtiofs_paths:
             ^^^^^^^^^^^^^^^^^^^
TypeError: 'NoneType' object is not iterable
---
 nixos/modules/virtualisation/qemu-vm.nix | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 54b6c3568c4a..e62202c57065 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -25,6 +25,7 @@ let
   hostPkgs = cfg.host.pkgs;
 
   useVirtiofs = hostPkgs.stdenv.hostPlatform.isLinux;
+  needsVirtiofs = useVirtiofs && cfg.sharedDirectories != { };
 
   consoles = lib.concatMapStringsSep " " (c: "console=${c}") cfg.qemu.consoles;
 
@@ -328,23 +329,20 @@ let
         ''
     )}
 
-    ${lib.optionalString useVirtiofs ''
+    ${lib.optionalString needsVirtiofs ''
       export NIX_VIRTIOFS_DIR=$(mktemp -d)
     ''}
 
     # Start QEMU.
-    exec ${lib.optionalString useVirtiofs ''
+    exec ${lib.optionalString needsVirtiofs ''
       ${lib.getExe runScript} \
-      ${
-        lib.optionalString (cfg.sharedDirectories != { })
-          "--virtiofs-paths ${
-            lib.concatStringsSep " " (
-              lib.mapAttrsToList (
-                tag: share:
-                "${tag}:${share.source}:${share.cache}:${if share.writable then "writeback" else "readonly"}"
-              ) cfg.sharedDirectories
-            )
-          }"
+      --virtiofs-paths ${
+        lib.concatStringsSep " " (
+          lib.mapAttrsToList (
+            tag: share:
+            "${tag}:${share.source}:${share.cache}:${if share.writable then "writeback" else "readonly"}"
+          ) cfg.sharedDirectories
+        )
       } \
       -- \
     ''} \
