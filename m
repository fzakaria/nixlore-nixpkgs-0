From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/45] nixos/tests/qemu-vm-store: check for virtiofs instead of 9p
Date: Fri, 11 Sep 2026 10:53:23 +0000
Message-ID: <562242.patch.97ec03a35edd@nixpkgs.nixlore.dev>
In-Reply-To: <562242@nixpkgs.nixlore.dev>
References: <562242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562242/commits/97ec03a35edd482b9ef688811e6fea1f6878cb29
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/qemu-vm-store.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/tests/qemu-vm-store.nix b/nixos/tests/qemu-vm-store.nix
index 1824ef559159..00301b6185be 100644
--- a/nixos/tests/qemu-vm-store.nix
+++ b/nixos/tests/qemu-vm-store.nix
@@ -51,17 +51,16 @@
       sharedReadOnly.fail(build_derivation)
       imageReadOnly.fail(build_derivation)
 
-    # Checking whether the fs type is 9P is just a proxy to test whether the
-    # Nix Store is shared. If we switch to a different technology (e.g.
-    # virtiofs) for sharing, we need to adjust these tests.
+    # Checking whether the fs type is virtiofs is just a proxy to test whether the
+    # Nix Store is shared.
 
-    with subtest("Nix store is shared from the host via 9P"):
-      sharedWritable.succeed("findmnt --kernel --type 9P /nix/.ro-store")
-      sharedReadOnly.succeed("findmnt --kernel --type 9P /nix/.ro-store")
+    with subtest("Nix store is shared from the host via virtiofs"):
+      sharedWritable.succeed("findmnt --kernel --type virtiofs /nix/.ro-store")
+      sharedReadOnly.succeed("findmnt --kernel --type virtiofs /nix/.ro-store")
 
-    with subtest("Nix store is not shared via 9P"):
-      imageWritable.fail("findmnt --kernel --type 9P /nix/.ro-store")
-      imageReadOnly.fail("findmnt --kernel --type 9P /nix/.ro-store")
+    with subtest("Nix store is not shared via virtiofs"):
+      imageWritable.fail("findmnt --kernel --type virtiofs /nix/.ro-store")
+      imageReadOnly.fail("findmnt --kernel --type virtiofs /nix/.ro-store")
 
     with subtest("Nix store is not mounted separately"):
       rootDevice = fullDisk.succeed("stat -c %d /")
