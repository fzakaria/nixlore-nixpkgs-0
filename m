From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib/qemu-common.nix: pin qemu machine to virt-11.0 on darwin
Date: Mon, 24 Aug 2026 03:13:47 +0000
Message-ID: <555928.patch.d3a7a0c4afa7@nixpkgs.nixlore.dev>
In-Reply-To: <555928@nixpkgs.nixlore.dev>
References: <555928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555928/commits/d3a7a0c4afa7121cf50635162721ee8c50dd353c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In qemu 11.1, vGIC was enabled by default for `virt-11.1` machine type:

https://gitlab.com/qemu-project/qemu/-/commit/37863fff59e0b2c71989f2de906a52935f11ce7b

On modern MacOS versions (15+), it makes gic-version=2 invalid: only
version 3 is allowed:

https://gitlab.com/qemu-project/qemu/-/blob/v11.1.0/hw/arm/virt.c#L2717-2724

Because of this, darwin qemu driver broke after qemu 11.1 adoption. When
a VM is started, it exits with: `HVF does not support GICv2 emulation`.

(NixOS test driver just hangs at `machine: starting vm` until timeout
because the driver swallows the error... Probably something to improve.)

We could bump `gic-version` to 3, which would work. But this has a
similar risk of being bitten by changed defaults in future qemu
versions.

We could remove `gic-version` and stick to default `virt` config (which
is 3 in qemu 11.1), which would also work, and has the benefit of not
hardcoding a setting.

Regardless, gic-version=3 means we no longer support MacOS versions
below 15. Officially, nixpkgs still supports them, and while there are
plans and aspirations to move the minimal version to 15+ in 26.11, it's
not done until it's actually done.

Hence, this patch pins the machine version to `virt-11.0` and sticks to
software irq implementation. It may be not as optimal as vGIC but it
works everywhere.

While not required, this patch also removes the hardcoded gic-version
and lets qemu pick the right setting that matches the machine. This will
come handy when we move back to default `virt`.
---
 nixos/lib/qemu-common.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
index 346d3ffcef5a..91bd426c57dd 100644
--- a/nixos/lib/qemu-common.nix
+++ b/nixos/lib/qemu-common.nix
@@ -49,7 +49,9 @@ rec {
       };
       otherHostGuestMatrix = {
         aarch64-darwin = {
-          aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=2,accel=${accel "hvf"} -cpu max";
+          # Pin virt-11.0 to avoid gic-version=3 that works on MacOS 15+ only.
+          # FIXME: Revert to `virt` after minimal supported macos is 15+.
+          aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt-11.0,accel=${accel "hvf"} -cpu max";
         };
       };
 
