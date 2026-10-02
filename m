From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ceph: fix compilation with newer gcc version
Date: Fri, 02 Oct 2026 02:13:19 +0000
Message-ID: <569264.patch.6c31598fe76d@nixpkgs.nixlore.dev>
In-Reply-To: <569264@nixpkgs.nixlore.dev>
References: <569264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569264/commits/6c31598fe76dc220e3e215b369953a9ceadc4db5
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picking just the first commit which would solve the immediate compiler error during compilation with the new *gcc* already causes a merge conflict.
The original upstream Ceph PR is not enough to fix compilation, instead resulting in linking failures when building the *radosgw* binaries.
Pulling in the patch from the Arch Linux repositories saves us from having to vendor a set of several patches.
However the AUR patches do include a snippet which causes a dependency cycle for the CMake calculations, so we have to tiptoe around that.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/ce/ceph/src.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index 4bf3475af3dd..b6e9c5f419e1 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -31,5 +31,24 @@ applyPatches (final: {
     # fixes issues when python3 is not on the PATH
     # See: https://github.com/ceph/ceph/pull/67904
     ./patches/0001-mgr-python-interpreter.patch
+    # fixes compilation on the gcc version present in nixos-unstable
+    # See: https://github.com/ceph/ceph/pull/67081
+    (fetchpatch2 {
+      name = "ceph-20.2.1-backport-gcc16-fixes.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/ceph-20.2.1-backport-gcc16-fixes.patch?h=ceph&id=b158fda8a3e3834a7aa362954dc17077dc46f609";
+      hash = "sha256-uLl20Sdd+JJFWqbMHIZRt53OpGRXlTaceajgpzYCaTM=";
+      excludes = [
+        # these cause CMake dependency cycles
+        "src/test/CMakeLists.txt"
+        "src/rgw/CMakeLists.txt"
+      ];
+    })
+    # fixes compilation on the gcc version present in nixos-unstable
+    # See: https://github.com/ceph/ceph/pull/69166
+    (fetchpatch2 {
+      name = "ceph-20.2.4-radosgw-gcc16-fixes.patch";
+      url = "https://github.com/ceph/ceph/pull/69166.patch?full_index=1";
+      hash = "sha256-yaqOrmw0ZItT2efzNfpDqjTRsva8VN0R+TLqbTX0snc=";
+    })
   ];
 })
