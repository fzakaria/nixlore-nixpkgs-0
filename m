From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: drop `x86_64-darwin` support
Date: Tue, 21 Jul 2026 05:55:58 +0000
Message-ID: <535511.rc3619780157@nixpkgs.nixlore.dev>
In-Reply-To: <535511.patch.77b50cc00fe8@nixpkgs.nixlore.dev>
References: <535511@nixpkgs.nixlore.dev> <535511.patch.77b50cc00fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535511#discussion_r3619780157
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
> @@ -46,15 +46,10 @@ rec {
> [...]
>          riscv32-linux = "${qemuPkg}/bin/qemu-system-riscv32 -machine virt";
>          riscv64-linux = "${qemuPkg}/bin/qemu-system-riscv64 -machine virt";
> -        x86_64-darwin = "${qemuPkg}/bin/qemu-system-x86_64 -machine accel=${accel "kvm"} -cpu max";
>        };
>        otherHostGuestMatrix = {
>          aarch64-darwin = {
>            aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=2,accel=${accel "hvf"} -cpu max";
> -          inherit (otherHostGuestMatrix.x86_64-darwin) x86_64-linux;

The line in question, as spotted by @Kiskae
