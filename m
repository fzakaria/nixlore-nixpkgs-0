From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: turbo-unwrapped
Date: Wed, 25 Feb 2026 13:11:52 +0000
Message-ID: <494026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494026
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#turbo-unwrapped

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

https://hydra.nixos.org/build/322508808

### Relevant log output
```console
❯ nix build .#turbo-unwrapped
error: builder for '/nix/store/fv2lx3kh3511m5lyibvi2krlvrnd7lx6-turbo-unwrapped-2.7.6.drv' failed with exit code 101;
       last 25 log lines:
       >   |
       >   = note: ts-rs failed to parse this attribute. It will be ignored.
       >    Compiling turborepo-config v0.1.0 (/build/source/crates/turborepo-config)
       >    Compiling turborepo-devtools v0.1.0 (/build/source/crates/turborepo-devtools)
       >    Compiling turborepo-run-cache v0.1.0 (/build/source/crates/turborepo-run-cache)
       >    Compiling turborepo-diagnostics v0.1.0 (/build/source/crates/turborepo-diagnostics)
       >    Compiling turborepo-task-executor v0.1.0 (/build/source/crates/turborepo-task-executor)
       >    Compiling turborepo-engine v0.1.0 (/build/source/crates/turborepo-engine)
       >    Compiling turborepo-task-hash v0.1.0 (/build/source/crates/turborepo-task-hash)
       >    Compiling turborepo-lib v0.1.0 (/build/source/crates/turborepo-lib)
       > error[E0308]: mismatched types
       >   --> crates/turborepo-lib/src/commands/daemon.rs:70:30
       >    |
       > 70 |                 let client = connector.clone().connect().await?;
       >    |                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `Result<_, DaemonError>`, found `Result<_, DaemonConnectorError>`
       >    |
       >    = note: expected enum `std::result::Result<_, DaemonError>`
       >               found enum `std::result::Result<_, DaemonConnectorError>`
       > help: use the `?` operator to extract the `std::result::Result<_, DaemonConnectorError>` value, propagating a `Result::Err` value to the caller
       >    |
       > 70 |                 let client = connector.clone().connect().await??;
       >    |                                                                +
       >
       > For more information about this error, try `rustc --explain E0308`.
       > error: could not compile `turborepo-lib` (lib) due to 1 previous error
       For full logs, run 'nix log /nix/store/fv2lx3kh3511m5lyibvi2krlvrnd7lx6-turbo-unwrapped-2.7.6.drv'.
```
### Additional context

_No response_

### System metadata

-

### Notify maintainers

@dlip @getchoo @Hythera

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494026
