From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libguestfs-with-appliance: use nixos-based instead of upstream fedora appliance
Date: Thu, 04 Dec 2025 23:50:52 +0000
Message-ID: <467947.patch.0a2cf97b86ab@nixpkgs.nixlore.dev>
In-Reply-To: <467947@nixpkgs.nixlore.dev>
References: <467947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467947/commits/0a2cf97b86ab01663cf0abf2a804aa9c4f992dde
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs-with-appliance/package.nix | 4 ++--
 pkgs/by-name/li/libguestfs/package.nix                | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-with-appliance/package.nix b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
index 255177a193ba..8a03397a961c 100644
--- a/pkgs/by-name/li/libguestfs-with-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-with-appliance/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   libguestfs,
-  libguestfs-appliance,
+  libguestfs-appliance-nixos,
 }:
 
 let
-  appliance = libguestfs-appliance;
+  appliance = libguestfs-appliance-nixos;
   # check explicit forward compatibility declaration:
   # then do not warn if older appliance if known to work fine with newer libguestfs
   libguestfsCompatible =
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 3639c982d35f..5b9ca7320a18 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -169,7 +169,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${qemu}/bin/qemu-img create -f qcow2 disk1.img 10G
 
-    $out/bin/guestfish <<'EOF'
+    # set `LIBGUESTFS_DEBUG` and `LIBGUESTFS_TRACE` to debug any
+    # potential issues caused by updates/changes to/in the appliance
+    LIBGUESTFS_DEBUG=1 LIBGUESTFS_TRACE=1 $out/bin/guestfish <<'EOF'
     add-drive disk1.img
     run
     list-filesystems
