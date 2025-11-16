From: "Mayeu" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tealdeer 1.8.1: Test faillure on macOS
Date: Sun, 16 Nov 2025 09:48:13 +0000
Message-ID: <462177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462177
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hello 👋

The update of tealdeer to 1.8.1 (#460820) broke the build on macOS. One of the test doesn't work ([full log on Hydra](https://hydra.nixos.org/build/313530127/nixlog/2))

### Steps to reproduce

Try to run tealdeer from the current unstable version of nixpkgs:

`nix run 'flake:nixpkgs/nixpkgs-unstable#tealdeer'`

### Expected behaviour

tealdeer compile and can be run on macOS

### Screenshots

_No response_

### Relevant log output
```console
test test_warn_invalid_tls_backend ... FAILED(B

failures:

---- test_warn_invalid_tls_backend stdout ----

thread 'test_warn_invalid_tls_backend' panicked at /private/tmp/nix-build-rustc-1.90.0.drv-1/rustc-1.90.0-src/library/core/src/ops/function.rs:253:5:
Unexpected stderr, failed var.contains(unknown variant `invalid-tls-backend`, expected one of `native-tls`, `rustls-with-webpki-roots`, `rustls-with-native-roots`)
├── var: 
└── var as str: 

command=`env -u EDITOR -u LANG -u LANGUAGE -u NO_COLOR -u TEALDEER_CACHE_DIR TEALDEER_CONFIG_DIR="/private/tmp/nix-build-tealdeer-1.8.1.drv-0/.tldr.testb7AQ9A/.config" "/private/tmp/nix-build-tealdeer-1.8.1.drv-0/source/target/aarch64-apple-darwin/release/tldr" "sl"`
code=<interrupted>
stdout=""
stderr=""



failures:
    test_warn_invalid_tls_backend

test result: FAILED(B. 37 passed; 1 failed; 0 ignored; 0 measured; 11 filtered out; finished in 117.42s

error: test failed, to rerun pass `--test lib`
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - channels(m): `"darwin, nixpkgs-22.11-darwin, unstable"`
 - nixpkgs: `/nix/store/iy809l9rvmh7868m88i270d7nrlvrz2q-nixpkgs/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@davidak @newAM @mfrw @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/462177
