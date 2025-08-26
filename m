From: "dkmnx" <dkmnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cargo-binutils
Date: Tue, 26 Aug 2025 12:13:40 +0000
Message-ID: <437101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437101
X-GitHub-Login: dkmnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Just add `cargo-binutils` to packages in your flakes or nixos config, then rebuild.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305736545

### Relevant log output
```console
error: builder for '/nix/store/nn9rqnjhgd542gw7rh2w2dm4bicl0hvg-cargo-binutils-0.3.6.drv' failed with exit code 101;
       last 25 log lines:
       >    |                        |
       >    |                        the lifetime is elided here
       >    |
       >    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
       > help: use `'_` for type paths
       >    |
       > 10 | pub fn demangle(bytes: &[u8]) -> Cow<'_, [u8]> {
       >    |                                      +++
       >
       > error: hiding a lifetime that's elided elsewhere is confusing
       >   --> src/postprocess.rs:26:20
       >    |
       > 26 | pub fn size(bytes: &[u8]) -> Cow<[u8]> {
       >    |                    ^^^^^     --------- the same lifetime is hidden here
       >    |                    |
       >    |                    the lifetime is elided here
       >    |
       >    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
       > help: use `'_` for type paths
       >    |
       > 26 | pub fn size(bytes: &[u8]) -> Cow<'_, [u8]> {
       >    |                                  +++
       >
       > error: could not compile `cargo-binutils` (lib) due to 3 previous errors
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/nn9rqnjhgd542gw7rh2w2dm4bicl0hvg-cargo-binutils-0.3.6.drv
error: 1 dependencies of derivation '/nix/store/0s6l1aq3252v9fcb0n6b7yf4ycxip2hy-cargo-binutils-0.3.6-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mdlah50j4dg96pcycf0cfl1d22x8n8di-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jmxfzgqg0dfixj1grn3slp3yn08mcqiy-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pvwkp7l35a2zb478nn3z05wkl3ijaymv-home-manager-generation.drv' failed to build
```
### Additional context

_No response_

### System metadata

 ```bash
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250825.3b9f00d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/r33xw4w5nmpmfac4g47h1lmrcl4qlz7k-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437101
