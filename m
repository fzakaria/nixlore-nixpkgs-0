From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: weave
Date: Mon, 09 Nov 2026 13:24:29 +0000
Message-ID: <585454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585454
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. On x86_64-linux, check out nixpkgs `f4a03c008967841f2a0b3cb7c436fc6fc31671f6` (nixos-unstable as of 2026-11-07). The same `weave` expression is still on `nixos-unstable-small` (`41691813`, 2026-11-09): `buildInputs = [ openssl ]`, and `cargo-setup-hook.sh` still exports `LIBGIT2_NO_VENDOR=1`.
2. Build the package:
```bash
nix build github:NixOS/nixpkgs/f4a03c008967841f2a0b3cb7c436fc6fc31671f6#weave
```
3. The build fails in `libgit2-sys` 0.18.8+1.9.7.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/350442928

That job is green, but it is a cache hit from 2026-10-23 (`starttime`/`stoptime` 1792776551), before `cargoSetupHook` started forcing system libraries. It does not rebuild the current expression.

### Relevant log output
```console
error: failed to run custom build command for `libgit2-sys v0.18.8+1.9.7`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/libgit2-sys-d03426fdf03c3d4d/build-script-build` (exit status: 101)

  cargo:warning=failed to probe system libgit2:
  pkg-config exited with status code 1
  > PKG_CONFIG_PATH=/nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig \
      pkg-config --libs --cflags libgit2 'libgit2 >= 1.9.7' 'libgit2 < 1.10.0'

  The system library `libgit2` required by crate `libgit2-sys` was not found.
  The file `libgit2.pc` needs to be installed and the PKG_CONFIG_PATH environment variable must contain its parent directory.
  PKG_CONFIG_PATH contains the following:
      - /nix/store/i4q9xzcvnk6gn3ga90j3n37616x11q9d-openssl-3.5.9-dev/lib/pkgconfig

  thread 'main' panicked at /build/weave-0.5.4-vendor/source-registry-0/libgit2-sys-0.18.8+1.9.7/build.rs:100:13:
  The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
  The build is now aborting. To disable, unset the variable or use `LIBGIT2_NO_VENDOR=0`.
```
Local drv: `/nix/store/q32b20zwf13zk9snmqzd1mblwcm1icwd-weave-0.5.4.drv`.

### Additional context

`pkgs/build-support/rust/hooks/cargo-setup-hook.sh` exports `LIBGIT2_NO_VENDOR=1` for every `buildRustPackage` since #537108 (`44cddf92c4`, merged 2026-10-14). `libgit2-sys` then refuses to compile its bundled copy and requires a system `libgit2` in `1.9.7 <= version < 1.10.0`.

`pkgs/by-name/we/weave/package.nix` only has `openssl` in `buildInputs`. nixpkgs `libgit2` is 1.9.7, which satisfies that range, but it is not in the build environment, so `PKG_CONFIG_PATH` contains only the OpenSSL dev output.

`defaultCrateOverrides.libgit2-sys` already adds `libgit2`, but that override is applied by `buildRustCrate`, not by `buildRustPackage`. The dependency has to be declared on the package itself. Same fix as #583764 (`gitui: add libgit2 buildinput`):
```nix
buildInputs = [
  openssl
  libgit2
];
```
`weave` is still unchecked on the tracking list in #570939. There is no `Build failure: weave` issue and no PR that adds `libgit2` to this package.

### System metadata
```text
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1-cachyos-lto, NixOS, 26.11 (Zokor), 26.11.20261105.f9a75f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - nixpkgs: `f4a03c008967841f2a0b3cb7c436fc6fc31671f6` (the input that produced the failing drv; `nix-info -m` reports the older system channel)
```
### Notify maintainers

@Malix-Labs

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/585454
