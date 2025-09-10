From: "Zack Weinberg" <zack@owlfolio.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stage-1: make "testing patched programs" build output more useful
Date: Wed, 10 Sep 2025 23:31:28 +0000
Message-ID: <441915.patch.dac30f5f49b4@nixpkgs.nixlore.dev>
In-Reply-To: <441915@nixpkgs.nixlore.dev>
References: <441915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441915/commits/dac30f5f49b4db567b24d2985ed80c8248f7f6ac
X-GitHub-Login: zackw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the commands executed during the "testing patched programs"
phase of the extra-utils build don't produce any output whatsoever.
Therefore, if something goes wrong in that phase, the build log is
uninformative.  Mitigate this by adding a `set -x` immediately after the
"testing patched programs" message is printed, causing the shell to print
an execution trace.  This way we'll at least know _which command_ failed.
---
 nixos/modules/system/boot/stage-1.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 08ab6bec05a1..ea395f307647 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -206,6 +206,7 @@ let
         if [ -z "${toString (pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform)}" ]; then
         # Make sure that the patchelf'ed binaries still work.
         echo "testing patched programs..."
+        set -x
         $out/bin/ash -c 'echo hello world' | grep "hello world"
         $out/bin/mount -V 2>&1 | grep -q "mount from util-linux"
         $out/bin/blkid -V 2>&1 | grep -q 'libblkid'
@@ -218,6 +219,7 @@ let
         ''}
 
         ${config.boot.initrd.extraUtilsCommandsTest}
+        set +x
         fi
       ''; # */
 
