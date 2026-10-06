From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs: link zed against libudev
Date: Tue, 06 Oct 2026 13:09:27 +0000
Message-ID: <570873.patch.eb9a1e56e011@nixpkgs.nixlore.dev>
In-Reply-To: <570873@nixpkgs.nixlore.dev>
References: <570873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570873/commits/eb9a1e56e0118f7d32507baa463c968485d17e90
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZED's vdev auto-online and auto-replace support is only built when libudev is
available, so add systemdMinimal to the userspace build inputs. The kernel
module is unaffected.

https://openzfs.github.io/openzfs-docs/Developer%20Resources/Building%20ZFS.html
---
 pkgs/os-specific/linux/zfs/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 83c01d226727..2fd5460be9a7 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -180,6 +180,7 @@ let
           attr
           libtirpc
           pam
+          systemdMinimal
         ]
         ++ optional buildUser openssl
         ++ optional buildUser curl
