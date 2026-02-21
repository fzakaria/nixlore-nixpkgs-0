From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opensnitch-ebpf: fails to build against kernel 6.19.2
Date: Sat, 21 Feb 2026 13:09:36 +0000
Message-ID: <492766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492766
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Having `boot.kernelPackages = pkgs.linuxPackages_latest;` causes `opensnitchd` > `opensnitch_ebpf` to fail.

### Steps to reproduce
```nix
{
  services.opensnitch.enable = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
```
### Expected behaviour

No errors.

### Screenshots

_No response_

### Relevant log output

logs
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1c6jzsjbwv121wkvrpgbbnds1pvzhn7q-source
source root is source/ebpf_prog
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash
clang -I. -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/build/arch/x86/include/generated/ -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/build/include -include /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/kconfig.h -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/uapi -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/generated/uapi -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/generated -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/uapi -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/generated/uapi -I/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/tools/testing/selftests/bpf/ -D__KERNEL__ -D__BPF_TRACING__ -Wno-unused-value -Wno-pointer-sign -D__TARGET_ARCH_x86 -Wno-compare-distinct-pointer-types  -Wunused -Wno-unused-value -Wno-gnu-variable-sized-type-not-at-end -Wno-address-of-packed-member -Wno-tautological-compare -Wno-unknown-warning-option -fno-stack-protector -g -O2 -emit-llvm -c opensnitch-dns.c
In file included from opensnitch-dns.c:23:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/in.h:19:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/uapi/linux/in.h:25:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/socket.h:8:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/uio.h:8:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/kernel.h:18:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/linkage.h:8:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/linkage.h:6:
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/ibt.h:77:8: warning: 'nocf_check' attribute ignored; use -fcf-protection to enable the attribute [-Wignored-attributes]
   77 | extern __noendbr bool is_endbr(u32 *val);
      |        ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/ibt.h:32:34: note: expanded from macro '__noendbr'
   32 | #define __noendbr       __attribute__((nocf_check))
      |                                        ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/ibt.h:78:8: warning: 'nocf_check' attribute ignored; use -fcf-protection to enable the attribute [-Wignored-attributes]
   78 | extern __noendbr u64 ibt_save(bool disable);
      |        ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/ibt.h:32:34: note: expanded from macro '__noendbr'
   32 | #define __noendbr       __attribute__((nocf_check))
      |                                        ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/ibt.h:79:8: warning: 'nocf_check' attribute ignored; use -fcf-protection to enable the attribute [-Wignored-attributes]
   79 | extern __noendbr void ibt_restore(u64 save);
      |        ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/ibt.h:32:34: note: expanded from macro '__noendbr'
   32 | #define __noendbr       __attribute__((nocf_check))
      |                                        ^
In file included from opensnitch-dns.c:23:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/in.h:19:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/uapi/linux/in.h:25:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/socket.h:8:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/uio.h:9:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/mm_types.h:8:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/kref.h:16:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/spinlock.h:60:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/thread_info.h:23:
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/current.h:17:1: warning: multiple identical address spaces specified for type [-Wduplicate-decl-specifier]
   17 | DECLARE_PER_CPU_CACHE_HOT(struct task_struct * const __percpu_seg_override,
      | ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/percpu-defs.h:124:2: note: expanded from macro 'DECLARE_PER_CPU_CACHE_HOT'
  124 |         DECLARE_PER_CPU_SECTION(type, name, "..hot.." #name)
      |         ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/percpu-defs.h:100:9: note: expanded from macro 'DECLARE_PER_CPU_SECTION'
  100 |         extern __PCPU_ATTRS(sec) __typeof__(type) name
      |                ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/percpu-defs.h:48:2: note: expanded from macro '__PCPU_ATTRS'
   48 |         __percpu __attribute__((section(PER_CPU_BASE_SECTION sec)))     \
      |         ^
note: (skipping 4 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/args.h:25:24: note: expanded from macro '__CONCAT'
   25 | #define __CONCAT(a, b) a ## b
      |                        ^
<scratch space>:38:1: note: expanded from here
   38 | __seg_gs
      | ^
<built-in>:374:33: note: expanded from macro '__seg_gs'
  374 | #define __seg_gs __attribute__((address_space(256)))
      |                                 ^
In file included from opensnitch-dns.c:23:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/in.h:19:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/uapi/linux/in.h:25:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/socket.h:8:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/uio.h:9:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/mm_types.h:8:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/kref.h:16:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/spinlock.h:60:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/thread_info.h:60:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/thread_info.h:59:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/cpufeature.h:5:
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/arch/x86/include/asm/processor.h:427:1: warning: multiple identical address spaces specified for type [-Wduplicate-decl-specifier]
  427 | DECLARE_PER_CPU_CACHE_HOT(const unsigned long __percpu_seg_override,
      | ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/percpu-defs.h:124:2: note: expanded from macro 'DECLARE_PER_CPU_CACHE_HOT'
  124 |         DECLARE_PER_CPU_SECTION(type, name, "..hot.." #name)
      |         ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/percpu-defs.h:100:9: note: expanded from macro 'DECLARE_PER_CPU_SECTION'
  100 |         extern __PCPU_ATTRS(sec) __typeof__(type) name
      |                ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/percpu-defs.h:48:2: note: expanded from macro '__PCPU_ATTRS'
   48 |         __percpu __attribute__((section(PER_CPU_BASE_SECTION sec)))     \
      |         ^
note: (skipping 4 expansions in backtrace; use -fmacro-backtrace-limit=0 to see all)
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/args.h:25:24: note: expanded from macro '__CONCAT'
   25 | #define __CONCAT(a, b) a ## b
      |                        ^
<scratch space>:115:1: note: expanded from here
  115 | __seg_gs
      | ^
<built-in>:374:33: note: expanded from macro '__seg_gs'
  374 | #define __seg_gs __attribute__((address_space(256)))
      |                                 ^
In file included from opensnitch-dns.c:25:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/ptrace.h:10:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/pid_namespace.h:11:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/ns_common.h:5:
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/ns/ns_common_types.h:117:3: warning: declaration does not declare anything [-Wmissing-declarations]
  117 |                 struct ns_tree;
      |                 ^~~~~~~~~~~~~~
In file included from opensnitch-dns.c:25:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/ptrace.h:10:
In file included from /nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/pid_namespace.h:11:
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/ns_common.h:25:23: error: no member named 'ns_id' in 'struct ns_common'
   25 |         VFS_WARN_ON_ONCE(ns->ns_id == 0);
      |                          ~~  ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/ns_common.h:26:13: error: no member named 'ns_id' in 'struct ns_common'
   26 |         return ns->ns_id <= NS_LAST_INIT_ID;
      |                ~~  ^
/nix/store/jm1r8xwcalll7b85h9gippv50w7ixwzb-linux-6.19.2-dev/lib/modules/6.19.2/source/include/linux/ns_common.h:60:26: error: no member named '__ns_ref_active' in 'struct ns_common'
   60 |         return atomic_read(&ns->__ns_ref_active);
      |                             ~~  ^
6 warnings and 3 errors generated.
make: *** [Makefile:67: opensnitch-dns.bc] Error 1
```
### Additional context

This worked just fine with Nixpkgs from 2026-01-30, but not with 2026-02-17. I'm running GNOME 49.3.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260130.62c8382`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.31.3`
- nixpkgs: `/nix/store/9ddbmv9s0h6092m1fi85rv2vv32165lp-source`

### Notify maintainers

@onny @LordGrimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492766
