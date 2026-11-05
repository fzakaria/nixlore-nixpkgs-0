From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/qemu-vm: only use virtiofs wrapper on Linux
Date: Thu, 05 Nov 2026 12:59:10 +0000
Message-ID: <583605.patch.e714cb9a72b6@nixpkgs.nixlore.dev>
In-Reply-To: <583605@nixpkgs.nixlore.dev>
References: <583605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583605/commits/e714cb9a72b6069d56b42af2625001d0e3d5a170
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes darwin.linux-builder and NixOS tests on Darwin.
---
 nixos/modules/virtualisation/qemu-vm.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index 3a5914f5a6c7..54b6c3568c4a 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -328,12 +328,15 @@ let
         ''
     )}
 
-    export NIX_VIRTIOFS_DIR=$(mktemp -d)
+    ${lib.optionalString useVirtiofs ''
+      export NIX_VIRTIOFS_DIR=$(mktemp -d)
+    ''}
 
     # Start QEMU.
-    exec ${lib.getExe runScript} \
+    exec ${lib.optionalString useVirtiofs ''
+      ${lib.getExe runScript} \
       ${
-        lib.optionalString (useVirtiofs && cfg.sharedDirectories != { })
+        lib.optionalString (cfg.sharedDirectories != { })
           "--virtiofs-paths ${
             lib.concatStringsSep " " (
               lib.mapAttrsToList (
@@ -344,6 +347,7 @@ let
           }"
       } \
       -- \
+    ''} \
       ${
         qemu-common.qemuBinaryWith {
           qemuPkg = qemu;
