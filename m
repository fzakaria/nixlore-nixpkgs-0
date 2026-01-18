From: "JyJyJcr" <JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc: incorrect ABI on aarch64-darwin
Date: Sun, 18 Jan 2026 11:26:49 +0000
Message-ID: <481285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481285
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Although gcc package applies Iain's patches (see [gcc/patches/default.nix](https://github.com/NixOS/nixpkgs/blob/2c3e5ec5df46d3aeee2a1da0bfedd74e21f4bf3a/pkgs/development/compilers/gcc/patches/default.nix#L193-L227)), gcc still use wrong ABI; it seems using AAPCS64, not DarwinPCS.

### Steps to reproduce

Run the test with:
```
nix flake check 'github:JyJyJcr/nix-gcc-aarch64-darwin-test?rev=9f8ebbf89429de6efdf1159ed153382ccfb859cd'
```
See [JyJyJcr/nix-gcc-aarch64-darwin-test/README.md](https://github.com/JyJyJcr/nix-gcc-aarch64-darwin-test/blob/9f8ebbf89429de6efdf1159ed153382ccfb859cd/README.md) for a description of the test.

### Expected behaviour

The test should pass.

### Screenshots

_No response_

### Relevant log output
```console
Result of `nix flake check ...`:


error: Cannot build '/nix/store/nmqgkb7dj9iv0zm5jjbc36nc3bqadqjc-stack-test-1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8brv7skizf6y59k2lbglmjm8vwnybvdj-stack-test-1.0
       Last 21 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/afy46j0smbxww6678f8xhbi0xyhwmr7d-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Running phase: checkPhase
       > 3,4c3,4
       > < ccg 5
       > < cgc 5
       > ---
       > > ccg 0
       > > cgc 0
       > 7,8c7,8
       > < gcg 5
       > < ggc 5
       > ---
       > > gcg 0
       > > ggc 0
       For full logs, run:
         nix log /nix/store/nmqgkb7dj9iv0zm5jjbc36nc3bqadqjc-stack-test-1.0.drv
```
### Additional context

Since `stdenv` on the Darwin platform uses Clang, this bug rarely manifests.

The most likely problematic case is when `gfortran` is used to build code that links against C libraries built within `stdenv`, i.e., C libraries compiled with Clang.

In practice, I noticed this issue while working on the aarch64-darwin port of [Quantum ESPRESSO](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/applications/science/chemistry/quantum-espresso/default.nix), and ultimately confirmed via `lldb` that there is indeed an ABI mismatch when linking to FFTW.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/rcmh3pyadyy2rrv2xalgw9pcbfnw06j7-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481285
