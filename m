From: "MySkeletonHurts" <MySkeletonHurts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nixos/luksroot:_LUKS_root_uses_slow_generic_AES_on_Linux_?= =?utf-8?q?=E2=89=A5_7.1_(aesni=5Fintel_no_longer_in_initrd)?=
Date: Wed, 21 Oct 2026 00:15:18 +0000
Message-ID: <576607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576607
X-GitHub-Login: MySkeletonHurts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On Linux 7.1+, `crypto/aes.ko` (driver `aes-lib`) became its own module and also provides the `aes` alias. The `"aes"` in `boot.initrd.luks.cryptoModules` now resolves to it rather than `aesni_intel`, so `aesni_intel` is no longer copied into the initrd. dm-crypt opens the root device in stage 1, binds to generic `xts(ecb(aes-lib))`, and stays bound to it after `aesni_intel` loads in stage 2.

- 7.0 initrd: `arch/x86/crypto/aesni-intel.ko`
- 7.1 / 7.2 initrd: `crypto/aes.ko`, no `aesni-intel.ko`

### Impact

LUKS2 aes-xts root on PCIe 5 NVMe (`fio` 1M seq, QD8, direct):

| kernel | read | write |
|---|---|---|
| 7.0 | 12.4 GB/s | 13.4 GB/s |
| 7.1 | 5.1 GB/s | 4.7 GB/s |
| 7.1 + `boot.initrd.kernelModules = [ "aesni_intel" ]` | 12.4 GB/s | 13.4 GB/s |

`perf` shows `crypto_ecb_decrypt2 → aes_decrypt_aesni` with `kernel_fpu_begin/end` per 16-byte block.

### Check

```
grep -A6 'name.*: xts(aes)' /proc/crypto | grep -E 'driver|refcnt'
```

Affected: the accelerated driver (`xts-aes-vaes-avx512`, `xts-aes-aesni`, …) shows `refcnt : 1` (unused) and a generic `xts(...)` driver from the `xts` module holds the references.

### Suggested fix

Add the arch-specific accelerated modules to the `cryptoModules` default, e.g. `aesni_intel` on x86 (and the arm64 equivalents, `aes_ce_blk` / `aes_neon_bs`).

### Workaround

```nix
boot.initrd.kernelModules = [ "aesni_intel" ];
```

### System

NixOS 26.11 (unstable 2026-10-17), x86_64, linuxPackages 7.1.0 and 7.2.11.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576607
