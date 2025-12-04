From: "benalleng" <benalleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cargo-llvm-cov
Date: Thu, 04 Dec 2025 17:45:03 +0000
Message-ID: <467882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467882
X-GitHub-Login: benalleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

build cargo-llvm-cov 0.6.20 with a flake utilizing nix 25.11

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314818597

### Relevant log output

```console
error: builder for '/nix/store/kc9kf4akqgcvwfzm57lzm5cp7p8wzyxv-cargo-llvm-cov-0.6.20.drv' failed with exit code 101;
       last 25 log lines:
       > warning: process didn't exit successfully: `/nix/store/742kq790y4nd92s4l4arg7ij8h7is5ar-cargo-1.91.1/bin/cargo clean --package build_dir --target x86_64-unknown-linux-gnu --color never --manifest-path /build/.tmp0I2mfr/Cargo.toml --target-dir /build/.tmp0I2mfr/target/llvm-cov-target` (exit status: 101)
       > --- stderr
       > error: failed to create directory `/homeless-shelter/.cargo/build/18/dc52edce127119`
       >
       > Caused by:
       >   Permission denied (os error 13)
       >
       > warning: /build/.tmp0I2mfr/Cargo.toml: no edition set: defaulting to the 2015 edition while the latest is 2024
       > error: failed to create directory `/homeless-shelter/.cargo/build/18/dc52edce127119`
       >
       > Caused by:
       >   Permission denied (os error 13)
       > error: process didn't exit successfully: `/nix/store/742kq790y4nd92s4l4arg7ij8h7is5ar-cargo-1.91.1/bin/cargo test --tests --target x86_64-unknown-linux-gnu --manifest-path /build/.tmp0I2mfr/Cargo.toml --target-dir /build/.tmp0I2mfr/target/llvm-cov-target --color never` (exit status: 101)
       >
       > ------------------------------------------------------------
       >
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     build_dir
       >
       > test result: FAILED. 16 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out; finished in 34.52s
       >
       > error: test failed, to rerun pass `--test test`
       For full logs, run:
         nix log /nix/store/kc9kf4akqgcvwfzm57lzm5cp7p8wzyxv-cargo-llvm-cov-0.6.20.drv error: 1 dependencies of derivation '/nix/store/rcbx2qdmbp7chpn0v8bvvfmkbb87xbb5-nix-shell-env.drv' failed to build
```

### Additional context

This package works when using both 25.05 or unstable, just not 25.11

Seems related to the tests failing again as in https://github.com/NixOS/nixpkgs/pull/197478.

After ignoring the checks with `doChecks = false` everything we use it for still functions properly.

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.05 (Warbler), 25.05.803882.fd4871834379`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/cc9rha628bz2qn0npk9rm474zc5x0iya-nixos-25.05/nixos`

### Notify maintainers

@wucke13 
@matthiasbeyer 
@CobaltCause 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/467882
