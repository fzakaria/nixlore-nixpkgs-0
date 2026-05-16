From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel: 6.18 + PREEMPT_RT produces $out/vmlinuz instead of $out/bzImage
Date: Sat, 16 May 2026 22:52:21 +0000
Message-ID: <521113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521113
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building a kernel with `pkgs.linuxPackages.kernel.override { ... }` on current `nixos-unstable`, where the override sets `PREEMPT_RT = yes` (plus the related `EXPERT` / `PREEMPT_VOLUNTARY` / `RT_GROUP_SCHED` options) and `ignoreConfigErrors = true`, produces a kernel derivation whose `$out` contains `vmlinuz` + `System.map` only — no `$out/bzImage`. The file at `$out/vmlinuz` is a valid x86 bzImage by content (`file` confirms), but it's placed under the wrong filename, so NixOS's toplevel sanity check fails:
```
The bootloader cannot find the proper kernel image.
(Expecting /nix/store/…-linux-6.18.31/bzImage)
```
This breaks any NixOS system build that turns on PREEMPT_RT through the standard kernel-override mechanism (e.g. via musnix on kernels ≥ 6.12).

The `modules` output is built correctly and populated. `CONFIG_MODULES=y` and `CONFIG_PREEMPT_RT=y` are both present in the generated config. The only thing wrong is the kernel image filename in `$out`.

### Controls

The repro script below runs three builds against the same nixpkgs revision:

| label    | kernel                  | RT override | result                |
|----------|-------------------------|-------------|-----------------------|
| FAILING  | `linuxPackages` (6.18)  | yes         | `$out/vmlinuz` (bug)  |
| CONTROL  | `linuxPackages` (6.18)  | no          | `$out/bzImage` (good) |
| CONTROL  | `linuxPackages_6_12`    | yes         | `$out/bzImage` (good) |

So the bug is specific to the combination of (a) linux 6.18.x and (b) PREEMPT_RT enabled through `kernel.override` + `ignoreConfigErrors = true`.

### Steps to reproduce

Save the script below as `diag.sh`, `chmod +x diag.sh`, and run `./diag.sh` from anywhere.

diag.sh
```bash
#!/usr/bin/env bash
set -euo pipefail

WORKDIR=$(mktemp -d -t kernel-rt-repro.XXXXXX)
echo "=== Repro flake in: $WORKDIR"
trap 'echo; echo "Repro files left in: $WORKDIR (delete manually when done)"' EXIT

cat > "$WORKDIR/flake.nix" <<'FLAKE'
{
  description = "Repro: linux 6.18 + PREEMPT_RT via kernel.override";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs   = import nixpkgs { inherit system; };
    inherit (pkgs) lib;
    rtConfig = with lib.kernel; {
      EXPERT             = yes;
      PREEMPT_RT         = yes;
      RT_GROUP_SCHED     = no;
      PREEMPT_VOLUNTARY  = lib.mkForce no;
    };
    rtOverride = k: k.override {
      structuredExtraConfig = rtConfig;
      ignoreConfigErrors = true;
    };
  in {
    packages.${system} = {
      kernel-rt-6_18    = rtOverride pkgs.linuxPackages.kernel;
      kernel-plain-6_18 = pkgs.linuxPackages.kernel;
      kernel-rt-6_12    = rtOverride pkgs.linuxPackages_6_12.kernel;
    };
  };
}
FLAKE

run_one() {
    local label="$1" attr="$2"
    local kref="path:${WORKDIR}#packages.x86_64-linux.${attr}"
    echo
    echo "============================================"
    echo "=== $label"
    echo "============================================"
    local out
    out=$(nix build --no-link --print-out-paths "$kref")
    echo "out: $out"
    ls -la "$out"
    file "$out"/vmlinuz "$out"/bzImage 2>/dev/null || true
    echo
    local conf
    conf=$(nix build --no-link --print-out-paths "${kref}.configfile")
    echo "configfile: $conf"
    grep -E '^CONFIG_MODULES=|^CONFIG_PREEMPT_RT|^CONFIG_PREEMPT_DYNAMIC|^CONFIG_PREEMPT_VOLUNTARY' "$conf" || true
}

run_one "FAILING:  6.18 + RT      (attr: kernel-rt-6_18)"    kernel-rt-6_18
run_one "CONTROL:  6.18 + no RT   (attr: kernel-plain-6_18)" kernel-plain-6_18
run_one "CONTROL:  6.12 + RT      (attr: kernel-rt-6_12)"    kernel-rt-6_12
```
### Output

diag.sh transcript
```
=== Repro flake in: /tmp/kernel-rt-repro.o6oHWw
============================================
=== FAILING:  6.18 + RT      (attr: kernel-rt-6_18)
============================================
warning: creating lock file "/tmp/kernel-rt-repro.o6oHWw/flake.lock":
• Added input 'nixpkgs':
    'github:NixOS/nixpkgs/d233902339c02a9c334e7e593de68855ad26c4cb?narHash=sha256-30sZNZoA1cqF5JNO9fVX%2BwgiQYjB7HJqqJ4ztCDeBZE%3D' (2026-05-15)
out: /nix/store/va4qc1lbkpyzr2gbglsyx539c0j6ypwc-linux-6.18.31
total 99660
dr-xr-xr-x     2 root root          4 Jan  1  1970 .
drwxrwxr-t 45564 root nixbld   218056 May 17 00:37 ..
-r--r--r--     2 root root    8909216 Jan  1  1970 System.map
-r--r--r--     2 root root   13410816 Jan  1  1970 vmlinuz
/nix/store/va4qc1lbkpyzr2gbglsyx539c0j6ypwc-linux-6.18.31/vmlinuz: Linux kernel x86 boot executable bzImage, version 6.18.31 (nixbld@localhost) #1-NixOS SMP PREEMPT_RT Fri May 15 12:52:18 UTC 2026, RO-rootFS, swap_dev 0XC, Normal VGA
/nix/store/va4qc1lbkpyzr2gbglsyx539c0j6ypwc-linux-6.18.31/bzImage: cannot open `/nix/store/va4qc1lbkpyzr2gbglsyx539c0j6ypwc-linux-6.18.31/bzImage' (No such file or directory)
configfile: /nix/store/0dvvinb6in30ia62kfhqsb0rbz1vixdf-linux-config-6.18.31
CONFIG_PREEMPT_RT=y
CONFIG_PREEMPT_DYNAMIC=y
CONFIG_MODULES=y
============================================
=== CONTROL:  6.18 + no RT   (attr: kernel-plain-6_18)
============================================
out: /nix/store/vsg3034lcbqbsn1zp8k7m4pvzvjzg8zh-linux-6.18.31
total 99740
dr-xr-xr-x     2 root root          4 Jan  1  1970 .
drwxrwxr-t 45564 root nixbld   218056 May 17 00:37 ..
-r--r--r--     2 root root    8958941 Jan  1  1970 System.map
-r--r--r--     2 root root   13492736 Jan  1  1970 bzImage
/nix/store/vsg3034lcbqbsn1zp8k7m4pvzvjzg8zh-linux-6.18.31/vmlinuz: cannot open `/nix/store/vsg3034lcbqbsn1zp8k7m4pvzvjzg8zh-linux-6.18.31/vmlinuz' (No such file or directory)
/nix/store/vsg3034lcbqbsn1zp8k7m4pvzvjzg8zh-linux-6.18.31/bzImage: Linux kernel x86 boot executable bzImage, version 6.18.31 (nixbld@localhost) #1-NixOS SMP PREEMPT_DYNAMIC Fri May 15 12:52:18 UTC 2026, RO-rootFS, swap_dev 0XC, Normal VGA
configfile: /nix/store/8jg40v2g2r2qpfgv6b9qqf1ypn2w9myc-linux-config-6.18.31
CONFIG_PREEMPT_VOLUNTARY=y
CONFIG_PREEMPT_DYNAMIC=y
CONFIG_MODULES=y
============================================
=== CONTROL:  6.12 + RT      (attr: kernel-rt-6_12)
============================================
out: /nix/store/hfsff8m0hl5lwxg5b341z2jif51510lz-linux-6.12.89
total 98868
dr-xr-xr-x     2 root root          4 Jan  1  1970 .
drwxrwxr-t 45564 root nixbld   218057 May 17 00:39 ..
-r--r--r--     2 root root    8472247 Jan  1  1970 System.map
-r--r--r--     2 root root   12661248 Jan  1  1970 bzImage
/nix/store/hfsff8m0hl5lwxg5b341z2jif51510lz-linux-6.12.89/vmlinuz: cannot open `/nix/store/hfsff8m0hl5lwxg5b341z2jif51510lz-linux-6.12.89/vmlinuz' (No such file or directory)
/nix/store/hfsff8m0hl5lwxg5b341z2jif51510lz-linux-6.12.89/bzImage: Linux kernel x86 boot executable bzImage, version 6.12.89 (nixbld@localhost) #1-NixOS SMP PREEMPT_RT Fri May 15 12:51:08 UTC 2026, RO-rootFS, swap_dev 0XC, Normal VGA
configfile: /nix/store/8kncvc532psdj0iapfpmwwaxxk5lsxsz-linux-config-6.12.89
CONFIG_PREEMPT_RT=y
CONFIG_MODULES=y
```
### Expected behavior

`$out/bzImage` exists (whether as the real file or a symlink to `$out/vmlinuz`), matching the contract NixOS's toplevel build expects via `config.system.boot.loader.kernelFile`.

### Workaround

Symlinking `bzImage → vmlinuz` in the kernel's `$out` is enough to unblock the toplevel build, since the file at `vmlinuz` really is a bzImage:
```nix
nixpkgs.overlays = [
  (final: prev: {
    linuxPackages = prev.linuxPackages.extend (_: ksuper: {
      kernel = ksuper.kernel.overrideAttrs (old: {
        postInstall = (old.postInstall or "") + ''
          if [ -f "$out/vmlinuz" ] && [ ! -e "$out/bzImage" ]; then
            ln -s vmlinuz "$out/bzImage"
          fi
        '';
      });
    });
  })
];
```
### Notes for maintainers

The image being deposited at `$out/vmlinuz` rather than `$out/bzImage` strongly suggests the `installkernel` shim at `$HOME/bin/installkernel` (set up in `pkgs/os-specific/linux/kernel/build.nix`'s `preInstall`) is not being picked up by `arch/x86/boot/install.sh` during `make install` on this kernel+config combination, so the kernel falls through to its default action (which uses `vmlinuz` as the basename). What's unclear is why the RT kconfig set on 6.18 specifically alters this path when non-RT 6.18 and RT 6.12 both work.

Possibly relevant config diff between the three cases:

| case            | PREEMPT_RT | PREEMPT_DYNAMIC | PREEMPT_VOLUNTARY |
|-----------------|------------|-----------------|-------------------|
| FAILING 6.18 RT | y          | y               | (unset)           |
| CONTROL 6.18    | (unset)    | y               | y                 |
| CONTROL 6.12 RT | y          | (unset)         | (unset)           |

The unique combination in the failing case is `PREEMPT_RT=y` *together with* `PREEMPT_DYNAMIC=y`. The working 6.12 RT case has `PREEMPT_RT=y` without `PREEMPT_DYNAMIC=y`. The working non-RT 6.18 case has `PREEMPT_DYNAMIC=y` without `PREEMPT_RT=y`. So the trigger is likely a kconfig dependency around `PREEMPT_RT` + `PREEMPT_DYNAMIC` coexistence on 6.18 that `ignoreConfigErrors = true` is masking, and which alters the install rule path.

### Metadata

- nixpkgs: `github:NixOS/nixpkgs/d233902339c02a9c334e7e593de68855ad26c4cb` (`nixos-unstable`, 2026-05-15)
- system: `x86_64-linux`
- kernel under test: linux 6.18.31

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521113
