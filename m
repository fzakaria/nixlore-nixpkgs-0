From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/45] nixos/stage-2: add x-initrd.mount to nixStoreMountOpts
Date: Fri, 11 Sep 2026 10:53:26 +0000
Message-ID: <562242.patch.380fdc10ac3e@nixpkgs.nixlore.dev>
In-Reply-To: <562242@nixpkgs.nixlore.dev>
References: <562242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562242/commits/380fdc10ac3ecb4ec7e7829980c83aad90dbc8d8
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the x-initrd.mount flag here ensures that systemd keeps this
mount around until the very end of the shutdown procedure and thus
avoids the error message that it was unable to unmount the Nix Store.

This was first reported here: https://github.com/NixOS/nixos/issues/126

We always carried a patch to systemd to avoid this message.#
The patch 0001-Don-t-try-to-unmount-nix-or-nix-store.patch becomes
unnecessary with this commit and can be removed.
---
 nixos/modules/system/boot/stage-2.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
index 9b72391c20ac..08d78ade44ea 100644
--- a/nixos/modules/system/boot/stage-2.nix
+++ b/nixos/modules/system/boot/stage-2.nix
@@ -63,6 +63,7 @@ in
       nixStoreMountOpts = mkOption {
         type = types.listOf types.nonEmptyStr;
         default = [
+          "x-initrd.mount"
           "ro"
           "nodev"
           "nosuid"
