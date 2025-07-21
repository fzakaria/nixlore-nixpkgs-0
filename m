From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Release builds of Rust packages on x86_64-darwin exhibit incorrect behavior
Date: Mon, 21 Jul 2025 06:58:22 +0000
Message-ID: <427072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427072
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Quick Links

> [!NOTE]
> Please edit this issue to keep it up-to-date!

Upstream issues:

- https://github.com/rust-lang/rust/issues/140686
  - [Summary and repro](https://github.com/rust-lang/rust/issues/140686#issuecomment-2869525604)
  - [Regarding Apple response](https://github.com/rust-lang/rust/issues/140686#issuecomment-2878017401)
  - [Regarding affected setups](https://github.com/rust-lang/rust/issues/140686#issuecomment-2900521315)
- https://github.com/rust-lang/rust/issues/144163

Manifestations in Nix-related packages:

- https://github.com/nix-community/hydra-check/issues/79
- https://github.com/zhaofengli/attic/issues/264

Relevant links:

- https://github.com/llvm/llvm-project/pull/146068
  - LLVM 20 Backport: https://github.com/llvm/llvm-project/pull/146191

---

Opening a nixpkgs issue to track this in a more centralized manner. It affects both the Rust toolchain shipped by nixpkgs ~~as well as nightly toolchains repackaged via rust-overlay and fenix (more below)~~.[^2]

One common manifestation of this issue causes HTTP requests using the `hyper` crate to fail:
```
Error: error sending request for url (https://hydra.nixos.org/job/nixpkgs/trunk/hydra-check.x86_64-darwin)

Caused by:
    0: client error (SendRequest)
    1: invalid HTTP version parsed
```
<small>(for HTTPS requests)</small>
```
HTTP 400 Bad Request: 400 Bad Request
```
<small>(for HTTP requests)</small>

---

Overlays such as [rust-overlay](https://github.com/oxalica/rust-overlay) and [fenix](https://github.com/nix-community/fenix) repackage binary toolchains from `static.rust-lang.org`. The repackaged toolchains behave almost exactly like their upstream counterparts distributed via `rustup`, with the exception that the C toolchain and linker from nixpkgs are used.

The nixpkgs toolchain uses `ld64` (aka `ld-classic`) instead of the default `ld` (aka `ld-prime`) available in newer Xcode toolchains. The newer `ld` implementation is closed-source and cannot be included in nixpkgs.

The root of the problem is a linker bug in `ld-classic` and older versions of `ld-prime` [^1]. As a quick hack, I have tested that the issue does not appear when using the `rustc` (1.88.0) from nixpkgs (c87b95e25065c028d31a94f06a62927d18763fdf) with `ld` from Xcode beta (17A5241o). [An LLVM patch](https://github.com/llvm/llvm-project/pull/146068) to avoid triggering the bug has been merged upstream.

[^1]: https://github.com/rust-lang/rust/issues/140686#issuecomment-2900521315
[^2]: Strikethrough: After more careful testing, this turned out to not be true (stable toolchains are affected but not nightlies). My previous testing was confounded by unrelated changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427072
