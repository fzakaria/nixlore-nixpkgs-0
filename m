From: "OCharnyshevich" <OCharnyshevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildGoModule infinite-recurses on x86_64-freebsd via bmake/rsync chain
Date: Sat, 23 May 2026 09:38:36 +0000
Message-ID: <523290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523290
X-GitHub-Login: OCharnyshevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`buildGoModule` infinite-recurses at evaluation time on `x86_64-freebsd`. Reproduces with a no-op call (no real source, no module deps), so it's not specific to any package being built. The chain runs through Go's `iana-etc` patch → `unzip` → `bzip2` → `autoreconf-hook` → `autoconf` → `texinfo` → `gettext` → `libc-iconv` → `libc` → `include` → `rpcgen` → `bmake` → `bmake-filtered-src` → `rsync`'s `buildInputs`, where it loops.

### Steps To Reproduce
```sh
nix eval --impure --expr '
  (import <nixpkgs> { system = "x86_64-freebsd"; }).buildGoModule {
    pname       = "x";
    version     = "0";
    src         = builtins.toFile "x" "";
    vendorHash  = null;
  }
'
# «error: infinite recursion encountered»
```
`hello` and `go` themselves evaluate cleanly on `x86_64-freebsd`, so it's not a generic stdenv break — it's specifically `buildGoModule`'s pull-in chain.

### Expected behavior

Derivation evaluates (it would fail at build time on a non-FreeBSD builder, but eval should not recurse).

### Stack trace (key frames)
```
… while evaluating derivation 'x-0'
  … attribute 'disallowedReferences'
… while evaluating derivation 'go-1.25.9'
  … attribute 'patches'
… while evaluating derivation 'iana-etc-1.25.patch'
  … attribute 'buildPhase'
… while evaluating derivation 'iana-etc-20250505'
  … attribute 'src' → 'source' (unzip-6.0 → bzip2-1.0.8 → autoreconf-hook
  → autoconf-2.72 → texinfo-7.2 → gettext-0.25.1 → libc-iconv-14.2.0
  → libc-14.2.0 → include-14.2.0 → rpcgen-14.2.0)
… while evaluating derivation 'bmake-14.2.0'
  … attribute 'src'
… while evaluating derivation 'bmake-filtered-src'
  … attribute 'nativeBuildInputs'
… while evaluating derivation 'rsync-3.4.1'
  … attribute 'buildInputs'

error: infinite recursion encountered
```
### Additional context

Reproduces on `nixos-unstable` HEAD as of 2026-05-23. Tested via both a flake-pinned commit (`d233902339c02a9c334e7e593de68855ad26c4cb`) and a fresh `fetchTarball` of `nixos-unstable`. #344131 (closed) is unrelated — that one was about `pkgsCross.x86_64-freebsd.hello` cross-evaluation; this is `legacyPackages.x86_64-freebsd` with `buildGoModule` and persists today.

Discovered while running `nix flake check --all-systems` on a Go-toolchain mirror flake. Workaround: gate any `buildGoModule`-using derivation on `!pkgs.stdenv.hostPlatform.isFreeBSD` — see https://github.com/openserbia/go-flake/blob/main/flake.nix (`sourceBuiltSupported`).

### Metadata

- system: `"x86_64-linux"` (eval host) targeting `"x86_64-freebsd"` via `legacyPackages`
- nix version: 2.31.5
- nixpkgs: `nixos-unstable`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523290
