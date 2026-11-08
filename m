From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper: clang's cpp preprocesses for the build platform when cross-compiling, breaking FreeBSD's libthr built on aarch64-linux
Date: Sun, 08 Nov 2026 01:12:25 +0000
Message-ID: <584780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11), at d357a2b54f0b6dc4aeb4e993190a52cf151b6f24

### Describe the bug

In a cross stdenv whose compiler is clang, `${targetPrefix}cpp` preprocesses for clang's default target, which is the build platform rather than the host.  `pkgs/build-support/cc-wrapper/add-clang-cc-cflags-before.sh` adds `-target @defaultTarget@ @machineFlags@` to every invocation except one whose name ends in `cpp`, a condition that #329584 added for #320436 (libX11's configure under `pkgsLLVM`).

FreeBSD's libraries write their symbol maps through that cpp: `pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix` sets `CPP = "${stdenv'.cc.targetPrefix}cpp"` (next to `# TODO should CC wrapper set this?`), and bmake writes `Version.map` with
```
cat lib/libthr/pthread.map | x86_64-unknown-freebsd-cpp <CFLAGS> - - | awk -v vfile=lib/libc/Versions.def -f version_gen.awk > Version.map
```
When `pkgsCross.x86_64-freebsd` builds on aarch64-linux, that cpp targets `aarch64-unknown-linux-gnu`, rejects the x86 flags among FreeBSD's CFLAGS, and prints nothing, so `Version.map` holds only empty version nodes.  `libthr.so.3` then exports 7 symbols (the `sem_*` ones that carry their own versions) where the one built on x86_64-linux exports 312, and `pthread_create` is missing, so anything that links `-lpthread` for x86_64-freebsd on aarch64-linux fails, coreutils and alsa-lib among them.  The broken libthr is the one that cache.nixos.org holds for the aarch64-linux build.

On x86_64-linux, the same cpp targets `x86_64-unknown-linux-gnu`, which happens to accept those flags, so the maps come out right by accident; so does libthr for aarch64-freebsd built on x86_64-linux, whose flags include nothing that x86_64 rejects.

### Steps to reproduce

On aarch64-linux:

1. `nix build nixpkgs#pkgsCross.x86_64-freebsd.freebsd.libthr`
2. `nix shell nixpkgs#llvmPackages.bintools -c llvm-nm -D --defined-only result/lib/libthr.so.3 | wc -l` prints 7; on x86_64-linux it prints 312.
3. `nix build nixpkgs#pkgsCross.x86_64-freebsd.coreutils` fails with `undefined symbol: pthread_create`.

### Minimal reproducer
```
nix build --impure --expr '(import <nixpkgs> { system = "aarch64-linux"; }).pkgsCross.x86_64-freebsd.freebsd.libthr'
```
### Expected behaviour

`x86_64-unknown-freebsd-cpp` preprocesses for `x86_64-unknown-freebsd`, as `x86_64-unknown-freebsd-cc -E` does, and libthr built on aarch64-linux exports the same symbols as the one built on x86_64-linux.

### Relevant log output

From a rebuild of libthr on aarch64-linux, with a `postBuild` that prints the tools and the map:
```
cpp: error: unsupported option '-mno-mmx' for target 'aarch64-unknown-linux-gnu'
cpp: error: unsupported option '-mno-sse' for target 'aarch64-unknown-linux-gnu'
cpp: error: unsupported option '-mno-avx' for target 'aarch64-unknown-linux-gnu'
cpp: error: unsupported option '-mno-avx2' for target 'aarch64-unknown-linux-gnu'
x86_64-unknown-freebsd-cpp is /nix/store/...-x86_64-unknown-freebsd-clang-wrapper-21.1.8/bin/x86_64-unknown-freebsd-cpp
32 Version.map
FBSD_1.0 {
};
FBSD_1.1 {
} FBSD_1.0;
...
```
coreutils for x86_64-freebsd on aarch64-linux:
```
x86_64-unknown-freebsd-ld: error: undefined symbol: pthread_create
>>> referenced by pthread-thread.c:122 (lib/pthread-thread.c:122)
```
### Additional context

Two ways out that I can see:

- Give cpp the target as well, perhaps without `@machineFlags@` and the ABI flag, provided that `pkgsLLVM.xorg.libX11` still configures (#320436).
- Or have FreeBSD's `mkDerivation.nix` give cpp the target.  `CPP` cannot simply carry `--target=...`, since bmake passes it to its sub-makes in a way that splits the flag off into an option of make's own, which then prints its usage, so the project that found this points `CPP` at a one-line script that runs `${targetPrefix}cpp --target=${hostPlatform.config} "$@"`, through `crossOverlays`.  With it, libthr built on aarch64-linux exports its 312 symbols.

The runs that found and narrowed this are public: https://github.com/yzhou216/runner-sandbox/actions/runs/42424765022 (libc and alsa-lib on both systems), 42425472510 (symbols and logs), 42425674224 (the map and the cpp), and 42427246421 (the workaround, with libthr at 312 symbols on both systems).

Per the automation/AI policy: I used an LLM to find and narrow this, and to draft this report, which I reviewed.

### System metadata

GitHub Actions' `ubuntu-24.04-arm` runner (aarch64-linux, Ubuntu 24.04), with Nix from `cachix/install-nix-action`; the same libthr comes from cache.nixos.org for aarch64-linux.

### Notify maintainers

FreeBSD in Nixpkgs: @rhelmot @artemist

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584780
