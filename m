From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: Make EFI_ZBOOT and rebuildImage work on riscv64
Date: Mon, 30 Nov 2026 13:18:43 +0000
Message-ID: <594828.c7279660310@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828#issuecomment-7279660310
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dramforever ah right, was tired and did not checked that log thanks, here's a more precise error (somehow solved by this PR):
```
  SORTTAB vmlinux
  OBJCOPY arch/riscv/boot/Image
  AS      arch/riscv/boot/zboot-header.o
/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash: -c: line 1: syntax error near unexpected token `;'
/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash: -c: line 1: `set -e;     trap 'rm -f arch/riscv/boot/vmlinuz; trap - HUP; kill -s HUP $$' HUP;  trap 'rm -f arch/riscv/boot/vmlinuz; trap - INT; kill -s INT $$' INT;  trap 'rm -f arch/riscv/boot/vmlinuz; tr>
make[2]: *** [/nix/store/ybr075nkwcbpcnznk494r1zk1cwqc31y-linux-riscv64-unknown-linux-gnu-6.1.193-dev/lib/modules/6.1.193/source/drivers/firmware/efi/libstub/Makefile.zboot:24: arch/riscv/boot/vmlinuz] Error 2
make[1]: *** [/nix/store/ybr075nkwcbpcnznk494r1zk1cwqc31y-linux-riscv64-unknown-linux-gnu-6.1.193-dev/lib/modules/6.1.193/source/arch/riscv/Makefile:165: vmlinuz.efi] Error 2
make[1]: *** Waiting for unfinished jobs....
```
