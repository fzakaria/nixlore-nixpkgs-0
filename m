From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu-vm: retain gcroots while qemu is running
Date: Sat, 06 Sep 2025 03:11:54 +0000
Message-ID: <440579.patch.e1fea19b1307@nixpkgs.nixlore.dev>
In-Reply-To: <440579@nixpkgs.nixlore.dev>
References: <440579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440579/commits/e1fea19b13073252e3bc83037ae622083dd5f5b9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will help nix to detect liveness for the toplevel while VM is
running.

Note: At the moment, NixCpp doesn't read envvars on Darwin; Lix does
since 2.90.0. On Linux, either implementation should work.
---
 nixos/modules/virtualisation/qemu-vm.nix | 45 ++++++++++++++----------
 1 file changed, 27 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index e1ea79fbf61d..c7908686cc8f 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -169,24 +169,33 @@ let
         TMPDIR=$(mktemp -d nix-vm.XXXXXXXXXX --tmpdir)
     fi
 
-    ${lib.optionalString (cfg.useNixStoreImage) ''
-      echo "Creating Nix store image..."
-
-      ${import ../../lib/erofs-store-image.nix {
-        inherit hostPkgs;
-        storePaths = "${
-          hostPkgs.closureInfo {
-            rootPaths = [
-              config.system.build.toplevel
-              regInfo
-            ];
-          }
-        }/store-paths";
-        label = nixStoreFilesystemLabel;
-        destination = ''"$TMPDIR"/store.img'';
-      }}
-      echo "Created Nix store image."
-    ''}
+    ${
+      if cfg.useNixStoreImage then
+        ''
+          echo "Creating Nix store image..."
+
+          ${import ../../lib/erofs-store-image.nix {
+            inherit hostPkgs;
+            storePaths = "${
+              hostPkgs.closureInfo {
+                rootPaths = [
+                  config.system.build.toplevel
+                  regInfo
+                ];
+              }
+            }/store-paths";
+            label = nixStoreFilesystemLabel;
+            destination = ''"$TMPDIR"/store.img'';
+          }}
+
+          echo "Created Nix store image."
+        ''
+      else
+        ''
+          # Retain gcroots in the host Nix store while the VM is running.
+          export NIX_GCROOTS="${concatStringsSep ":" config.virtualisation.additionalPaths}"
+        ''
+    }
 
     # Create a directory for exchanging data with the VM.
     mkdir -p "$TMPDIR/xchg"
