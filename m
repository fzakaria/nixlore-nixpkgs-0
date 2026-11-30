From: "skifli" <skifli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: anytype-heart
Date: Mon, 30 Nov 2026 19:00:48 +0000
Message-ID: <595725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595725
X-GitHub-Login: skifli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Run `nix build --show-trace --print-build-logs 'github:NixOS/nixpkgs/78cc855faf4382e44b781c23bf9f456b924ef0e2#anytype-heart'`
2. Observe result - the build fails during Go/cgo linking with:
  > github.com/anyproto/anytype-heart/pkg/lib/localstore/ftsearch: disallowed LTO section ".llvmbc" in #cgo LDFLAGS: /build/source/deps/libs/linux-amd64-musl/libtantivy_go.a

or on aarch64-linux:

> github.com/anyproto/anytype-heart/pkg/lib/localstore/ftsearch: disallowed LTO section ".llvmbc" in #cgo LDFLAGS: /build/source/deps/libs/linux-arm64-musl/libtantivy_go.a

https://github.com/user-attachments/assets/62605408-8215-429f-b2a3-7b57ca6f2651

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
# fydetabduo (aarch64-linux)
building '/nix/store/zwl8spf81pr1xp2c6q7z4zx71im5gy2x-anytype-heart-0.51.7.drv'...
error: Cannot build '/nix/store/zwl8spf81pr1xp2c6q7z4zx71im5gy2x-anytype-heart-0.51.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8rfl0g03gj3jva2lrwpvr0iw22ybf78g-anytype-heart-0.51.7
       Last 25 log lines:
       > go: downloading github.com/quic-go/qpack v0.6.0
       > go: downloading github.com/dunglas/httpsfv v1.1.1
       > go: downloading go.yaml.in/yaml/v3 v3.0.5
       > go: downloading github.com/crackcomm/go-gitignore v0.0.0-20241020182519-7843d2ba8fdf
       > go: downloading github.com/ipfs/go-bitfield v1.1.0
       > go: downloading github.com/spaolacci/murmur3 v1.1.0
       > go: downloading github.com/gammazero/chanqueue v1.1.2
       > go: downloading github.com/ipfs/go-cidutil v0.1.2
       > go: downloading github.com/ipfs/go-dsqueue v0.2.0
       > go: downloading lukechampine.com/blake3 v1.4.1
       > go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
       > go: downloading github.com/go-playground/universal-translator v0.18.1
       > go: downloading github.com/leodido/go-urn v1.4.0
       > go: downloading github.com/go-logr/logr v1.4.4
       > go: downloading go.opentelemetry.io/otel/metric v1.46.0
       > go: downloading github.com/polydawn/refmt v0.90.0
       > go: downloading github.com/go-playground/locales v0.14.1
       > go: downloading github.com/go-logr/stdr v1.2.2
       > go: downloading go.opentelemetry.io/auto/sdk v1.2.1
       > github.com/anyproto/anytype-heart/pkg/lib/localstore/ftsearch: disallowed LTO section ".llvmbc" in #cgo LDFLAGS: /build/source/deps/libs/linux-arm64-musl/libtantivy_go.a
       > # github.com/mattn/go-sqlite3
       > sqlite3-binding.c: In function 'sqlite3ShadowTableName':
       > sqlite3-binding.c:123133:9: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
       > 123133 |   zTail = strrchr(zName, '_');
       >        |         ^
       For full logs, run:
         nix log /nix/store/zwl8spf81pr1xp2c6q7z4zx71im5gy2x-anytype-heart-0.51.7.drv
error: Cannot build '/nix/store/69f7jhiqzs01rnzxg6s36s7rd01lsn39-anytype-0.57.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nhxfk885fmx6mprla38lwnxv91vjr8ws-anytype-0.57.7

# lyra (x86_64-linux)
building '/nix/store/is372dwgchqq358x9sxfwa1b5bnkh9xv-anytype-heart-0.51.7.drv'...
error: Cannot build '/nix/store/is372dwgchqq358x9sxfwa1b5bnkh9xv-anytype-heart-0.51.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bgl9jhn2fs76lg5jz8w7dbkzfy7xr13q-anytype-heart-0.51.7
       Last 25 log lines:
       > go: downloading github.com/quic-go/qpack v0.6.0
       > go: downloading github.com/dunglas/httpsfv v1.1.1
       > go: downloading go.yaml.in/yaml/v3 v3.0.5
       > go: downloading github.com/crackcomm/go-gitignore v0.0.0-20241020182519-7843d2ba8fdf
       > go: downloading github.com/ipfs/go-bitfield v1.1.0
       > go: downloading github.com/spaolacci/murmur3 v1.1.0
       > go: downloading github.com/gammazero/chanqueue v1.1.2
       > go: downloading github.com/ipfs/go-cidutil v0.1.2
       > go: downloading github.com/ipfs/go-dsqueue v0.2.0
       > go: downloading lukechampine.com/blake3 v1.4.1
       > go: downloading github.com/remyoudompheng/bigfft v0.0.0-20230129092748-24d4a6f8daec
       > go: downloading github.com/go-playground/universal-translator v0.18.1
       > go: downloading github.com/leodido/go-urn v1.4.0
       > go: downloading github.com/go-logr/logr v1.4.4
       > go: downloading go.opentelemetry.io/otel/metric v1.46.0
       > go: downloading github.com/polydawn/refmt v0.90.0
       > go: downloading github.com/go-playground/locales v0.14.1
       > go: downloading github.com/go-logr/stdr v1.2.2
       > go: downloading go.opentelemetry.io/auto/sdk v1.2.1
       > github.com/anyproto/anytype-heart/pkg/lib/localstore/ftsearch: disallowed LTO section ".llvmbc" in #cgo LDFLAGS: /build/source/deps/libs/linux-amd64-musl/libtantivy_go.a
       > # github.com/mattn/go-sqlite3
       > sqlite3-binding.c: In function 'sqlite3ShadowTableName':
       > sqlite3-binding.c:123133:9: warning: assignment discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
       > 123133 |   zTail = strrchr(zName, '_');
       >        |         ^
       For full logs, run:
         nix log /nix/store/is372dwgchqq358x9sxfwa1b5bnkh9xv-anytype-heart-0.51.7.drv
error: Cannot build '/nix/store/q6dfp9ryrsxnv2hm6g729vhld19cz5ni-anytype-0.57.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8r3hvj6f2lz5bf858dd9m8c8cx0p19mg-anytype-0.57.7
```
### Additional context

As can be seen below in the **System metadata** section my host is on the stable `26.05` channel, however the failing packages indeed come from my flake's `nixpkgs-unstable` input.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.5-cachyos, NixOS, 26.05 (Yarara), 26.05.20261121.94c3211`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ami/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ami/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ami/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ami/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6n4axnhcm8wdc3y2wxarz3i17lba530r-lix-2.94.3/share`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/0j3mwnl5n7xfl45ar8nn4z08iq5l34qq-source`

### Notify maintainers

@autrimpo @adda0 @kira-bruneau

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595725
