From: "flip111" <flip111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghc9124: GHC shared libraries built with gold 2.46 fail to link with mold
Date: Fri, 28 Aug 2026 13:29:17 +0000
Message-ID: <557382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557382
X-GitHub-Login: flip111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`haskell.compiler.ghc9124` on `x86_64-linux` is built/configured to use GNU gold from binutils 2.46. Its installed GHC shared libraries, for example `libHSghc-bignum-1.3-80e0-ghc9.12.4.so`, contain `.gnu.version` entries with version index 0 (`VER_NDX_LOCAL`) for symbols that are defined, `GLOBAL DEFAULT`, and present in `.dynsym`.

When a downstream Haskell package is linked with mold, mold refuses to consume those GHC shared libraries:
```text
mold: fatal: ...libHSghc-bignum-1.3-80e0-ghc9.12.4.so: invalid version index 0 for defined symbol ghczmbignum_GHCziNumziBackendziGMP_czumpnzutdivzuq_closure
collect2: error: ld returned 1 exit status
```
The same minimal module links successfully when the final linker is gold or bfd. So this is not specific to one Haskell package; it is a compatibility problem between GHC 9.12.4 shared libraries produced by gold 2.46 and stricter linkers such as mold.

The relevant Nixpkgs GHC expression appears to be `pkgs/development/compilers/ghc/common-hadrian.nix`: when `useLdGold` is true it exports `LD=.../ld.gold`, passes `-fuse-ld=gold` to the configure/build, and rewrites installed GHC settings so future GHC links also use `ld.gold`.

### Steps to reproduce

1. Enter a shell with GHC 9.12.4 and mold from nixpkgs unstable:
```console
nix shell github:NixOS/nixpkgs/b7c2ada94fe99c15b0dbcf4d11fd7850b957a436#haskell.compiler.ghc9124 github:NixOS/nixpkgs/b7c2ada94fe99c15b0dbcf4d11fd7850b957a436#mold
```
2. Create a minimal Haskell module:
```console
mkdir -p /tmp/ghc9124-gold-mold-repro
cd /tmp/ghc9124-gold-mold-repro
cat > M.hs <<'EOF'
module M where

x :: Integer
x = 2 ^ (100 :: Int)
EOF
```
3. Link it as a shared library with mold:
```console
ghc -dynamic -shared M.hs -o libM.so -optl-fuse-ld=mold
```
4. Compare with gold and bfd:
```console
rm -f M.o M.hi M.dyn_o M.dyn_hi libM.so
ghc -dynamic -shared M.hs -o libM.so -optl-fuse-ld=gold

rm -f M.o M.hi M.dyn_o M.dyn_hi libM.so
ghc -dynamic -shared M.hs -o libM.so -optl-fuse-ld=bfd
```
5. Inspect the GHC bignum shared library named in the mold error:
```console
L="$(ghc --print-libdir)"/lib/x86_64-linux-ghc-9.12.4-*/libHSghc-bignum-1.3-*-ghc9.12.4.so
readelf -V $L
readelf --dyn-syms --wide $L | grep -E 'GLOBAL +DEFAULT' | grep -v ' UND ' | head
```
### Expected behaviour

`haskell.compiler.ghc9124` should install shared libraries that can be linked against by supported downstream linkers, including mold/lld-style stricter consumers of ELF symbol version tables.

In practice, either GHC's shared libraries should not be produced with the affected gold 2.46 behavior, or Nixpkgs should carry a fix/patch/workaround so defined exported dynamic symbols do not appear with `.gnu.version` index 0 (`VER_NDX_LOCAL`).

The downstream link should succeed, as it does with `-optl-fuse-ld=gold` and `-optl-fuse-ld=bfd`.

### Screenshots

_No response_

### Relevant log output
```console
GHC:
The Glorious Glasgow Haskell Compilation System, version 9.12.4

gold used by the GHC 9.12.4 toolchain:
GNU gold (GNU Binutils 2.46) 1.16

mold:
mold 2.42.0 (compatible with GNU ld)

Minimal repro result:

=== -fuse-ld=mold ===
[2 of 2] Linking libM.so
mold: fatal: /nix/store/n85jxikvyln14bs75lv4i5idgzjgnw34-ghc-9.12.4/lib/ghc-9.12.4/lib/x86_64-linux-ghc-9.12.4-19b1/libHSghc-bignum-1.3-80e0-ghc9.12.4.so: invalid version index 0 for defined symbol ghczmbignum_GHCziNumziBackendziGMP_czumpnzutdivzuq_closure
collect2: error: ld returned 1 exit status

=== -fuse-ld=gold ===
[2 of 2] Linking libM.so

=== -fuse-ld=bfd ===
[2 of 2] Linking libM.so

The affected GHC shared library has a base version definition:

Version definition section '.gnu.version_d' contains 1 entry:
  000000: Rev: 1  Flags: BASE  Index: 1  Cnt: 1  Name: libHSghc-bignum-1.3-80e0-ghc9.12.4.so

But defined GLOBAL DEFAULT dynamic symbols have version index 0 in `.gnu.version`. The symbol mold reports is one of those defined exported dynamic symbols:

   109: 0000000000055ec0     0 OBJECT  GLOBAL DEFAULT   24 ghczmbignum_GHCziNumziBackendziGMP_czumpnzutdivzuq_closure
```
### Additional context

Local investigation points to gold 2.46 as the producer of the problematic version table:

- GHC 9.12.4 from nixpkgs unstable was built/configured with `-fuse-ld=gold` and `ld.gold` from `binutils-wrapper-2.46`.
- A tiny C shared library linked with the same GHC 9.12.4 toolchain's gold 2.46 gets `.gnu.version` index 0 for defined exported dynamic symbols and is rejected by mold.
- The same tiny C shared library linked with the GHC 9.12.3 toolchain's gold 2.44 gets index 1 for defined exported symbols and is accepted by mold.
- The same tiny C shared library linked with bfd 2.46 gets index 1 and is accepted by mold.
- gold and bfd can consume the gold-2.46-produced shared object; mold rejects it.

This appears related to upstream binutils PR33577 behavior in gold:

https://sourceware.org/pipermail/binutils/2025-November/145676.html

mold's rejection is intentional:

https://github.com/rui314/mold/commit/1fb2901b194981f2a8b299cfcfb6cd83daaf3bc1

Related Nixpkgs issue:

https://github.com/NixOS/nixpkgs/issues/450815

Related Nixpkgs PR:

https://github.com/NixOS/nixpkgs/pull/416089

The pinned nixpkgs revision where I reproduced this is:
```text
b7c2ada94fe99c15b0dbcf4d11fd7850b957a436
```
I compared `pkgs/development/compilers/ghc/common-hadrian.nix` against current `master` on 2026-08-28. The gold-selection logic was still present:

- `"ld.gold" = cc.bintools`
- `useLdGold = targetPlatform.linker == "gold" || (targetPlatform.linker == "bfd" && (targetCC.bintools.bintools.hasGold or false) && !targetPlatform.isMusl)`
- `export LD="${toolPath "ld${lib.optionalString useLdGold ".gold"}" targetCC}"`
- configure flags include `CFLAGS=-fuse-ld=gold`, `CONF_GCC_LINKER_OPTS_STAGE1=-fuse-ld=gold`, and `CONF_GCC_LINKER_OPTS_STAGE2=-fuse-ld=gold`
- installed GHC settings rewrite `ld command` and `Merge objects command` to `ld.gold` when `useLdGold` is true

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260823.56c02bc`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@guibou @sternenseemann @maralorn @wolfgangwalther

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557382
