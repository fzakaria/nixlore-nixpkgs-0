From: "Aroshold" <Aroshold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: winboat: _cgo_stub_export not defined
Date: Mon, 30 Mar 2026 16:00:39 +0000
Message-ID: <505035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505035
X-GitHub-Login: Aroshold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Building the final version of winboat on nixOS throws an error that traces back to the version of go winboat depends on. Builder fails with exit code 2 and the following log:
`/nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not defined`

### Steps to reproduce

1. Install winboat on a nixOS machine with latest unstable revision
2. Rebuild the system

### Expected behaviour

System should've rebuilt successfully without nix throwing errors

### Screenshots

_No response_

### Relevant log output

```console
❯ rebuild
warning: updating lock file "/etc/nixos/flake.lock":
• Updated input 'home-manager':
    'github:nix-community/home-manager/293490e1c1bf3bc46d7a1f2763052f0230d12e0c?narHash=sha256-DHeILNrZRmOQ8dj0MGHpjnGN%2BRfEoo5pHDwF%2BxekIl0%3D' (2026-03-3
  → 'github:nix-community/home-manager/9340f51314713c83360bf72d75c8b404778ab5b1?narHash=sha256-PzqwM4njoB3aznqwPZUawD4uOcJeu7N6GBTJKg81EQ4%3D' (2026-03-30)
building the system configuration...
evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
evaluation warning: nixfmt-classic is deprecated and unmaintained. We recommend switching to nixfmt.
evaluation warning: nixfmt-classic is deprecated and unmaintained. We recommend switching to nixfmt.
evaluation warning: The option `services.resolved.dnsovertls' defined in `/nix/store/64p2w4ss1k8s0aq924gh5jwrw01hxxsj-source/configuration.nix' has been rena
evaluation warning: The option `services.resolved.dnssec' defined in `/nix/store/64p2w4ss1k8s0aq924gh5jwrw01hxxsj-source/configuration.nix' has been renamed
evaluation warning: The option `services.resolved.domains' defined in `/nix/store/64p2w4ss1k8s0aq924gh5jwrw01hxxsj-source/configuration.nix' has been renamed
evaluation warning: The option `services.resolved.fallbackDns' defined in `/nix/store/64p2w4ss1k8s0aq924gh5jwrw01hxxsj-source/configuration.nix' has been ren
evaluation warning: nixfmt-classic is deprecated and unmaintained. We recommend switching to nixfmt.
error: Cannot build '/nix/store/8pxj4fwgahxryf9chpi1bbw4rmwmzbmd-go-1.26.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/pm0rpaqfn0nvxdp7k6yh4srydksw2zfz-go-1.26.1
       Last 25 log lines:
       > /nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not d
       > collect2: error: ld returned 1 exit status
       >
       > # cmd/go
       > loadinternal: cannot find runtime/cgo
       > /build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
       > /nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl
       > /nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not d
       > collect2: error: ld returned 1 exit status
       >
       > # cmd/vet
       > loadinternal: cannot find runtime/cgo
       > /build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
       > /nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl
       > /nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not d
       > collect2: error: ld returned 1 exit status
       >
       > # cmd/compile
       > loadinternal: cannot find runtime/cgo
       > /build/go/pkg/tool/linux_amd64/link: running x86_64-w64-mingw32-gcc failed: exit status 1
       > /nix/store/3y1nfkx8q009pkhz89w6mvkad76m7rw4-x86_64-w64-mingw32-gcc-wrapper-15.2.0/bin/x86_64-w64-mingw32-gcc -m64 -Wl,-S -mconsole -Wl,--tsaware -Wl
       > /nix/store/76ayrcgqj4430szvd9wgbgq6znnxsvc0-x86_64-w64-mingw32-binutils-2.44/bin/x86_64-w64-mingw32-ld: cannot export _cgo_stub_export: symbol not d
       > collect2: error: ld returned 1 exit status
       >
       > go tool dist: FAILED: /build/go/pkg/tool/linux_amd64/go_bootstrap install cmd/go cmd/gofmt cmd/asm cmd/cgo cmd/compile cmd/cover cmd/fix cmd/link cm
       For full logs, run:
         nix log /nix/store/8pxj4fwgahxryf9chpi1bbw4rmwmzbmd-go-1.26.1.drv
error: Cannot build '/nix/store/cl7b6h5b38j2cf6cj90kjvhzac8s74qn-winboat-guest-server-x86_64-w64-mingw32-0.9.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bdyviii0m5k3gyd2ld6qnp0d331312ip-winboat-guest-server-x86_64-w64-mingw32-0.9.0
error: Cannot build '/nix/store/j2wznrb41z338q788m6jin6pz607skm9-winboat-0.9.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nfp36kf5ff0qx8p4g0jkyf2v9mpzqayx-winboat-0.9.0
error: Cannot build '/nix/store/7lgw6ia4kksbfih5b6bwykg114zizxxm-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/63rqm6qi9bq1lbfnscs51iawkdh1rlr3-man-paths
error: Cannot build '/nix/store/hmdkjin160nmd0rmca5g0icllgqys1w2-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5anlrq3apv5ag3fmvlfc2zq2m091gkcf-system-path
error: Cannot build '/nix/store/r6kaysp47pxsdnvnqq4aff1l1iykrz81-winboat-0.9.0_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/73b6a3x8vmm7jafzv2jlyfcpm1idyd3v-winboat-0.9.0_fish-completions
error: Cannot build '/nix/store/j4hfv7yvvag8r49kjnglviagfy8ky52v-nixos-system-aroshold-pc-26.05.20260328.8110df5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ivlih3c44dh81lcl5i8nsqhzvx24xc0r-nixos-system-aroshold-pc-26.05.20260328.8110df5
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."aroshold-pc".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.8, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ap9dpkyzikzzh04259wlsvha2mw455x4-source`

### Notify maintainers

@Rexcrazy804 @ppom0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505035
