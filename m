From: "DavSanchez" <DavSanchez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: v11.0.0 breaks linux-builder under darwin
Date: Sun, 07 Jun 2026 01:01:13 +0000
Message-ID: <528299.c4640966196@nixpkgs.nixlore.dev>
In-Reply-To: <528299@nixpkgs.nixlore.dev>
References: <528299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528299#issuecomment-4640966196
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just additional data that you can reproduce:

```console
$ nix build github:nixos/nixpkgs/nixpkgs-unstable#qemu
$ result/bin/qemu-system-aarch64 -M virt -cpu host -accel hvf -m 1G -monitor stdio -display none
QEMU 11.0.0 monitor - type 'help' for more information
**
ERROR:../target/arm/hvf/sysreg.c.inc:149:hvf_arch_init_vcpu: assertion failed: (HV_SYS_REG_SMCR_EL1 == KVMID_TO_HVF(KVMID_AA64_SYS_REG64(3, 0, 1, 2, 6)))
Bail out! ERROR:../target/arm/hvf/sysreg.c.inc:149:hvf_arch_init_vcpu: assertion failed: (HV_SYS_REG_SMCR_EL1 == KVMID_TO_HVF(KVMID_AA64_SYS_REG64(3, 0, 1, 2, 6)))
fish: Job 1, 'result/bin/qemu-system-aarch64 …' terminated by signal SIGABRT (Abort)

$ nix build github:nixos/nixpkgs/nixos-26.05#qemu
$ result/bin/qemu-system-aarch64 -M virt -cpu host -accel hvf -m 1G -monitor stdio -display none
QEMU 10.2.2 monitor - type 'help' for more information
(qemu) 
```
