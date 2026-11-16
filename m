From: "Kostas Chatzikokolakis" <kostas@chatzi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/qemu-common: disable the HPET on x86_64-linux guests
Date: Mon, 16 Nov 2026 21:01:20 +0000
Message-ID: <589172.patch.5cea2566a61e@nixpkgs.nixlore.dev>
In-Reply-To: <589172@nixpkgs.nixlore.dev>
References: <589172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589172/commits/5cea2566a61e6fe47515f685a709f6e3d964eab0
X-GitHub-Login: chatziko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/lib/qemu-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
index da0113fb5d6c..4c7b7387f735 100644
--- a/nixos/lib/qemu-common.nix
+++ b/nixos/lib/qemu-common.nix
@@ -39,7 +39,7 @@ rec {
       accel = accelName: if forceAccel then accelName else "${accelName}:tcg";
 
       linuxHostGuestMatrix = {
-        x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine accel=${accel "kvm"} -cpu max";
+        x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine accel=${accel "kvm"},hpet=off -cpu max";
         armv7l-linux = "${qemuPkg}/bin/qemu-system-arm -machine virt,accel=${accel "kvm"} -cpu max";
         aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=max,accel=${accel "kvm"} -cpu max";
         powerpc64le-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
