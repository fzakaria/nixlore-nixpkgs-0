From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/tests/os-prober: use Debian 12 disk image
Date: Wed, 07 Oct 2026 23:44:11 +0000
Message-ID: <571542.patch.f7eb4d9c4625@nixpkgs.nixlore.dev>
In-Reply-To: <571542@nixpkgs.nixlore.dev>
References: <571542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571542/commits/f7eb4d9c46251ede31f2a56dae4a6864defab1e5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian 11 is end of life and about to be removed from vmTools. Debian 13
no longer ships i386 kernels, so Debian 12 is the newest usable image.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/tests/os-prober.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index c1cb71dc75e4..8b03b307f918 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -2,7 +2,7 @@ import ./make-test-python.nix (
   { pkgs, lib, ... }:
   let
     # A filesystem image with a (presumably) bootable debian
-    debianImage = pkgs.vmTools.diskImageFuns.debian11i386 {
+    debianImage = pkgs.vmTools.diskImageFuns.debian12i386 {
       # os-prober cannot detect systems installed on disks without a partition table
       # so we create the disk ourselves
       createRootFS = with pkgs; ''
