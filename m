From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustinel: init at 1.8.0
Date: Wed, 23 Sep 2026 12:19:58 +0000
Message-ID: <565978.c5794686979@nixpkgs.nixlore.dev>
In-Reply-To: <565978@nixpkgs.nixlore.dev>
References: <565978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565978#issuecomment-5794686979
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565978`
Commit: [`08dcf774a8b9a9c2319edd140e762f068ecbe504`](https://github.com/NixOS/nixpkgs/commit/08dcf774a8b9a9c2319edd140e762f068ecbe504) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08dcf774a8b9a9c2319edd140e762f068ecbe504..pull/565978/head))
Merge: [`718406fd0e41a7c50e1884016519fccd4186045b`](https://github.com/NixOS/nixpkgs/commit/718406fd0e41a7c50e1884016519fccd4186045b)

Logs: https://github.com/rhousand/nixpkgs-review-gha/actions/runs/35898294268/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustinel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustinel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rustinel

It builds everywhere, but I think the Linux build has a problem worth resolving before this
lands. The latest push changed this from a darwin-only package (`platforms =
lib.platforms.darwin` was dropped) into one that also builds on Linux, and added
`RUSTINEL_EBPF_STUB = 1` plus a Linux test skip to make that work.

### `RUSTINEL_EBPF_STUB = 1` ships a Linux binary with no eBPF programs

Upstream's `build.rs` only touches eBPF on Linux:
```rust
// Only build/embed eBPF programs when compiling for Linux.
if target_os == "linux" { build_ebpf(); }
```
so on darwin the flag is inert and a darwin-only build cannot surface this.

`build_ebpf()` resolves the object in three steps: use `ebpf/rustinel-ebpf.o` if present,
else honour `RUSTINEL_EBPF_STUB`, else compile with nightly. That prebuilt artifact is
gitignored and is not in the v1.8.0 tag (`ebpf/` there contains only `.cargo`, `Cargo.lock`,
`Cargo.toml`, `deny.toml`, `src`), so the stub branch is the one taken. Removing the flag and
rebuilding confirms it, the build falls through to the nightly path:
```
error: no such command: `+nightly`
thread 'main' panicked at build.rs:67:5:
eBPF program build failed
```
Upstream is explicit about what the stub is for:
```rust
// Use this for cargo check / clippy / unit tests in environments where the
// nightly toolchain is unavailable.
/// The resulting file satisfies `aya::include_bytes_aligned!` at compile time
/// but contains no programs, it must never be loaded by a live kernel.
```
Since this is an EDR agent whose Linux telemetry is eBPF, the packaged Linux binary would be
a sensor with no kernel collection. It also fails quietly. `rustinel doctor` on the built
Linux binary reports:
```
[PASS] linux_btf: Kernel BTF is available
[PASS] telemetry_prerequisites: Linux eBPF telemetry prerequisites were inspected
```
Nothing tells the operator the programs are missing.

### The skipped Linux test is the guard for exactly this

The same change adds:
```nix
++ lib.optionals stdenv.hostPlatform.isLinux [
  "--skip=sensor::linux::abi::tests::embedded_object_declares_expected_abi"
]
```
That test is:
```rust
#[test]
fn embedded_object_declares_expected_abi() {
    validate_object_abi(super::super::EBPF_BYTES).unwrap();
}
```
It validates the ABI of the embedded eBPF object, so it is the check that would
otherwise fail when the embedded object is the empty stub. Skipping it removes the one
signal that would have surfaced the problem at build time.

### Suggestion

`cardwire` is in-tree precedent for building real aya eBPF programs: `bpf-linker` in
`nativeBuildInputs`, `RUSTC_BOOTSTRAP = 1`, and a `postPatch` that flips `aya-build`'s
`use_build_std` so the crate builds without a nightly toolchain. See
`pkgs/by-name/ca/cardwire/package.nix`. If that approach works here, it would give a Linux
build with working telemetry.

If it does not, then shipping darwin only (`meta.platforms = lib.platforms.darwin`) seems
better than shipping a Linux EDR that collects nothing, and either way the reason deserves a
comment in the file.

Happy to be wrong if the stub is more functional than upstream's comments suggest.

### Minor

`RUSTC_BOOTSTRAP = 1` has plenty of precedent (39 packages under `pkgs/by-name`), but those
usually say which nightly feature needs it, for example `# swc depends on nightly features`
in `pkgs/by-name/sw/swc/package.nix`. A one line comment here would help, especially since
it may only be required by the eBPF path that the stub currently bypasses.

The rest looks good: `__structuredAttrs` set, `__darwinAllowLocalNetworking` is doing real
work, `mainProgram` matches the binary, license matches upstream, and the changelog link
resolves.
