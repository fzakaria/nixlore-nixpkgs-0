From: "raphaelvigee" <raphaelvigee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_21 (21.1.8) built with gcc 16.2: clang emits undefined STT_SECTION symbols, lld fails with empty-name `undefined symbol`
Date: Mon, 19 Oct 2026 04:47:25 +0000
Message-ID: <575843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575843
X-GitHub-Login: raphaelvigee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`clang` from `llvmPackages_21` (21.1.8) on `x86_64-linux` emits ELF relocatable objects in which some `STT_SECTION` symbols have `st_shndx = SHN_UNDEF`. Relocations that go through those section symbols then fail to link with lld, which prints the nameless section symbol as an empty undefined symbol:
```
ld.lld: error: undefined symbol: 
>>> referenced by obj.c:208 (aws-lc/crypto/obj/obj.c:208)
>>>               7ac4c9359514b807-obj.o:(aws_lc_0_46_0_OBJ_sn2nid) in archive .../libaws_lc_sys-b474c0aa794f516b.rlib
```
`llvm-readelf -W -s` on the object (`aws-lc/crypto/obj/obj.c` from the `aws-lc-sys` 0.46.0 crate, 53 section symbols, 12 of them undefined, interleaved with the healthy `.text.*`/`.bss.*`/`.rodata.*` ones):
```
    44: 0000000000000000     0 SECTION LOCAL  DEFAULT    29 .text.create_object_with_text_oid
    45: 0000000000000000     0 SECTION LOCAL  DEFAULT   UND <?>
    46: 0000000000000000     0 SECTION LOCAL  DEFAULT    33 .text.aws_lc_0_46_0_OBJ_create
    47: 0000000000000000     0 SECTION LOCAL  DEFAULT    35 .text.obj_next_nid
    48: 0000000000000000     0 SECTION LOCAL  DEFAULT   UND <?>
    ... (45, 48, 51, 54, 57, 60, 63, 66, 69, 72, 76, 79 are UND)
llvm-readelf: warning: unable to get section index for symbol with st_shndx = 0x0 (SHN_UNDEF)
```
403 relocations reference those symbols: 336 from `.rela.debug_info`, 17 `.rela.debug_loc`, 14 `.rela.debug_ranges`, 5 `.rela.eh_frame`, 5 `.rela.debug_line`, and the ones in code that lld trips on, e.g. 10 in `.rela.text.aws_lc_0_46_0_OBJ_create`, 4 in `.rela.text.aws_lc_0_46_0_OBJ_sn2nid`, 4 in `.rela.text.aws_lc_0_46_0_OBJ_ln2nid`:
```
0000000000000028  0000004200000002 R_X86_64_PC32          0000000000000000 <?> - 4
000000000000005e  0000004200000002 R_X86_64_PC32          0000000000000000 <?> - 4
```
The same LLVM 21.1.8 from an earlier nixpkgs-unstable, Debian's clang 21.1.5, gcc 16.2 from the same nixpkgs revision, and the darwin `clang` of the same revision all emit a correct object for the same source and flags. `zig cc` (zig 0.16.0, which links nixpkgs' `libclang`) emits the same defect for `aarch64-linux` (2 of 53 section symbols undefined, 32 relocations against them, `R_AARCH64_ADR_PREL_PG_HI21`/`R_AARCH64_ADD_ABS_LO12_NC` in `OBJ_create`/`OBJ_sn2nid`/`OBJ_obj2nid` and the `.debug_*` sections), so cross builds through zig are affected too.

### Steps To Reproduce

This is the invocation that produced the broken object, captured from the failing build with `CC_ENABLE_DEBUG_OUTPUT=1 cargo build --release -vv` (the `cc` crate compiling AWS-LC for `aws-lc-sys` 0.46.0; `-gdwarf-4 -fno-omit-frame-pointer` come from a Cargo release profile with `debug = "line-tables-only"` and `-Cforce-frame-pointers=yes`), rewritten to run by hand:
```sh
bad=github:NixOS/nixpkgs/8edc0c72e3a38faf5434e40d1f19431125fe4b30
nix shell "$bad#llvmPackages_21.clang" "$bad#llvmPackages_21.llvm"
curl -sL https://static.crates.io/crates/aws-lc-sys/aws-lc-sys-0.46.0.crate | tar xz
d=$PWD/aws-lc-sys-0.46.0
clang -O3 -ffunction-sections -fdata-sections -fPIC -gdwarf-4 -fno-omit-frame-pointer -m64 \
  --target=x86_64-unknown-linux-gnu -std=c11 \
  -I"$d/generated-include" -I"$d/include" -I"$d/aws-lc/include" \
  -Wall -Wextra -Wno-unused-parameter -pthread -ffile-prefix-map="$d=" \
  -D_XOPEN_SOURCE=700 -DBORINGSSL_IMPLEMENTATION=1 -DBORINGSSL_PREFIX=aws_lc_0_46_0 \
  -DAWS_LC_STDALIGN_AVAILABLE=1 -DAWS_LC_BUILTIN_SWAP_SUPPORTED=1 -DHAVE_LINUX_RANDOM_H=1 \
  -c "$d/aws-lc/crypto/obj/obj.c" -o obj.o
llvm-readelf -W -s obj.o | grep -c 'SECTION.*UND'
```
On the object the failing CI build produced this is 12 (of 53 section symbols). At the good revision (`b3da656039dc7a6240f27b2ef8cc6a3ef3bccae7` in place of the hash above) the build emits a clean object and the count is 0.

**Caveat: I have not managed to reproduce this standalone, and I only have a GitHub Actions runner to try it on.** In the one attempt I could make at the bad revision, in the same devenv shell the failing build runs in:

- the command above, minus `-D_XOPEN_SOURCE=700` and `-pthread` (my mistake), did not compile (`pthread_rwlock_t` undeclared), so the exact flag set went untested;
- `clang -O3 -fPIC -ffunction-sections -fdata-sections -g` (DWARF 5 instead of 4), the same without `-g`, `-O3 -fPIC -g`, and `-O0 -fPIC -ffunction-sections -fdata-sections -g` on the same `obj.c` each gave 0 undefined section symbols (of 51, 43, 14 and 66), once each;
- a throwaway `cargo init && cargo add aws-lc-sys@0.46.0 && cargo build --release` (no debug info, so no `-gdwarf-4`) gave 0 of 43 for `obj.o` — and only that one of the crate's objects was checked;
- a 10-line C file with `static` data and a `switch` gave 0 in every variant; gcc 16.2 on `obj.c` gave 0 of 55.

The sibling lld bug (#571232, below) was nondeterministic — a different count on every run — so a single clean compile proves little; the next things to try are the command above in a loop, and checking every `*.o` of a full `cargo build` under a profile with debug info. The reproduction I do have is the project build itself: hephbuild/heph#502 fails on every Linux CI run at this nixpkgs revision (`x86_64-linux` natively and `aarch64-linux` through zig), and passes on the earlier revision with no other change (bisected in hephbuild/heph#503–#507, with the compiler cache bypassed). I have kept the two broken objects (x86_64 and aarch64, 268 KB each, `.comment` = `clang version 21.1.8`) and can attach them here.

### Expected behavior

Every `STT_SECTION` symbol in the emitted object is defined (`st_shndx` is its section's index), so lld can resolve relocations against it.

### Additional context

- Good: nixpkgs-unstable b3da656039dc7a6240f27b2ef8cc6a3ef3bccae7 (2026-05-08) — `llvmPackages_21` 21.1.8 built with gcc 15.2.0, glibc 2.42.
- Bad: nixpkgs-unstable 8edc0c72e3a38faf5434e40d1f19431125fe4b30 (2026-10-08) — `llvmPackages_21` 21.1.8 built with gcc 16.2.0, glibc 2.44. (Both reached through cachix/devenv-nixpkgs `rolling`, which is nixpkgs-unstable plus devenv patches that do not touch LLVM.)
- Between the two, `clang`, `lld`, `binutils` (2.46), `zig` (0.16.0) and the cc-wrapper hardening flag set are identical, and LLVM's source did not change; what changed is the compiler that builds LLVM (gcc 15.2 → 16.2) and glibc (2.42 → 2.44).
- This looks like the clang-side twin of #571232 (`lld_21` built with gcc 16 writes `STT_SECTION` symbols with `st_shndx = SHN_UNDEF` into `ld -r` output, same empty-name `undefined symbol` at the final link). That one was traced in ClangBuiltLinux/linux#2162 to lld zeroing `Symbol` storage with `memset` and then placement-`new`ing into it, which gcc 16's lifetime DSE (r16-3962-g12975b8aa2dc38) is entitled to drop — LLVM stopped passing `-fno-lifetime-dse` to its own build in llvm/llvm-project@e3ef26df85c3, and `-fno-lifetime-dse` was confirmed to avoid the lld bug. It was fixed by #568680 (backport of llvm/llvm-project#198129, merged to `staging` 2026-10-07; on `master`, not yet in the `nixpkgs-unstable` channel as of today). That patch only touches `lld/ELF/Symbols.h`/`InputFiles.cpp`, so it cannot reach this case: here the object comes straight out of `clang -c` (the `.a` member is byte-identical to the rlib member; no `ld -r` anywhere), so the uninitialised state would be in LLVM's MC/ELF object writer rather than in lld. Building `llvmPackages_21` with `-fno-lifetime-dse` under gcc 16 may be a cheap check of that theory.
- Hit through the Rust crate `aws-lc-sys` (0.44, 0.45 and 0.46 alike; AWS-LC compiled by the `cc` crate with the flags above). Any link that pulls the crate in (cdylibs and executables) fails; the `-O0` debug build of the same workspace links fine.
- Found while bumping a devenv project (hephbuild/heph#502, bisected in hephbuild/heph#503–#507); the project holds its nixpkgs input at the good revision for now.

### Metadata

- system: `x86_64-linux` (and `aarch64-linux`, cross-compiled through `zig cc` 0.16.0, which links the same nixpkgs `libclang`)
- bad: nixpkgs-unstable `8edc0c72e3a38faf5434e40d1f19431125fe4b30` (2026-10-08) — `llvmPackages_21.clang` 21.1.8, LLVM built with gcc 16.2.0 against glibc 2.44 (`/nix/store/jmgw1yz3xm3bpgrk9r84jkcynskdbd40-clang-21.1.8`, wrapper `/nix/store/2msw5nclhpsm80z65dqmjiv8kkras989-clang-wrapper-21.1.8`, `glibc-2.44-25`, `gcc-16.2.0-lib`)
- good: nixpkgs-unstable `b3da656039dc7a6240f27b2ef8cc6a3ef3bccae7` (2026-05-08) — the same `llvmPackages_21.clang` 21.1.8, LLVM built with gcc 15.2.0 against glibc 2.42
- host: GitHub Actions `ubuntu-latest` runner with Nix (single-user install), inside a devenv shell. `nix-info -m` was not run there, so there is no host block; nothing about the host is believed to matter, the two revisions were tested on identical runners.

### Notify maintainers

@NixOS/llvm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575843
