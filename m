From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pika-backup
Date: Mon, 26 Jan 2026 10:14:50 +0000
Message-ID: <483933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483933
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build `github:NixOS/nixpkgs/16036e94014363dd8e12a26a38b071bcc1e41b41#pika-backup`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/320008630

### Relevant log output
```console
error: this function depends on never type fallback being `()`
   --> src/borg/functions.rs:101:5
    |
101 |     async fn run(self) -> Result<PruneInfo> {
    |     ^^^^^
    |
    = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in Rust 2024 and in a future release in all editions!
    = note: for more information, see <https://doc.rust-lang.org/edition-guide/rust-2024/never-type-fallback.html>
    = help: specify the types explicitly
note: in edition 2024, the requirement `for<'de> !: Deserialize<'de>` will fail
   --> src/borg/functions.rs:105:19
    |
105 |         borg_call.output(&self.communication).await?;
    |                   ^^^^^^
    = note: `#[deny(dependency_on_unit_never_type_fallback)]` (part of `#[deny(rust_2024_compatibility)]`) on by default
help: use `()` annotations to avoid fallback changes
    |
105 |         borg_call.output::<_, ()>(&self.communication).await?;
    |                         +++++++++

error: could not compile `pika-backup` (lib) due to 2 previous errors
warning: build failed, waiting for other jobs to finish...
[63/66] Building translation po/zh_CN/LC_MESSAGES/pika-backup-zh_CN.mo
FAILED: [code=101] src/release 
env CARGO_HOME=/build/source/build/cargo LOCALEDIR=/nix/store/wwd9ff7rxgmxixaw58cdbm7m7b2pcci1-pika-backup-0.7.5/share/locale APPLICATION_ID_SUFFIX= GIT_DESCRIBE= /nix/store/yqcsaywfvcyy9wmbzb5fawp29icgi7cb-cargo-1.92.0/bin/cargo build --target-dir /build/source/build/src --profile release
ninja: build stopped: subcommand failed.
```
### Additional context

Upstream issue: https://gitlab.gnome.org/World/pika-backup/-/issues/643

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260120.80e4adb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/nwl155y14v16b74j1fbc61ryq2dbk5hg-source`

### Notify maintainers

@dotlambda @Aleksanaa @getchoo @michaelgrahamevans

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483933
