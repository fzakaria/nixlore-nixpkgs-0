From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: limo
Date: Sat, 20 Sep 2025 07:30:35 +0000
Message-ID: <444554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444554
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -E 'with import <nixpkgs> {}; callPackage pkgs/by-name/li/limo/package.nix {}'`

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/307684418

### Relevant log output
```console
these 3 derivations will be built:
  /nix/store/m20bx5jyi8y6sq7zij2gqfq7zm55vdng-yaml-cpp-0.8.0+merge-key-support.2.drv
  /nix/store/j642nzgcfyfdiq017xmkvi29rzhs3p5c-libloot-0.25.5.drv
  /nix/store/vs9ksg8x81rd10sxnnvs7rna9yxj44hi-limo-1.2.2.drv
building '/nix/store/m20bx5jyi8y6sq7zij2gqfq7zm55vdng-yaml-cpp-0.8.0+merge-key-support.2.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/2h8pksh0lm6rspxbw51f0bp8p5sfh5mf-source
source root is source
Running phase: patchPhase
applying patch /nix/store/5j6scbjiymjka895bqbz1f747sy64rpv-yaml-cpp-fix-cmake-4.patch
patching file CMakeLists.txt
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file CMakeLists.txt.rej
error: builder for '/nix/store/m20bx5jyi8y6sq7zij2gqfq7zm55vdng-yaml-cpp-0.8.0+merge-key-support.2.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2h8pksh0lm6rspxbw51f0bp8p5sfh5mf-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/5j6scbjiymjka895bqbz1f747sy64rpv-yaml-cpp-fix-cmake-4.patch
       > patching file CMakeLists.txt
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file CMakeLists.txt.rej
       For full logs, run:
         nix log /nix/store/m20bx5jyi8y6sq7zij2gqfq7zm55vdng-yaml-cpp-0.8.0+merge-key-support.2.drv
error: 1 dependencies of derivation '/nix/store/j642nzgcfyfdiq017xmkvi29rzhs3p5c-libloot-0.25.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vs9ksg8x81rd10sxnnvs7rna9yxj44hi-limo-1.2.2.drv' failed to build
```
### Additional context

Likely related to this commit: https://github.com/NixOS/nixpkgs/commit/798a52c35c680c65fa509091da68da7c8a036e55 by @emilazy.

If I revert `yaml-cpp` to https://github.com/NixOS/nixpkgs/commit/b214834cb4356d56964a6e822cd1b89de63731f3, then the package builds fine.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.6, NixOS, 25.11 (Xantusia), 25.11.20250918.0147c2f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/wn3wblni1cm7plb1dvakqcmr31szqdgn-source`

### Notify maintainers

@TomaSajt @MattSturgeon

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444554
