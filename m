From: "gmarti" <gmarti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cargo: native fish completion (CARGO_COMPLETE) breaks file path completion after '--'
Date: Fri, 24 Jul 2026 09:45:40 +0000
Message-ID: <545180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545180
X-GitHub-Login: gmarti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since #469996, the cargo package ships a native fish completion file via share/fish/vendor_completions.d/cargo.fish:

  fish
  `complete --keep-order --exclusive --command cargo --arguments "(CARGO_COMPLETE=fish .../cargo-bootstrap-1.95.0/bin/cargo -- (commandline --current-process --tokenize --cut-at-cursor) (commandline --current-token))"`

  This shadows fish's built-in cargo.fish (which lives in share/fish/completions/ at lower priority). The --exclusive flag tells fish to never fall back to file completion, so when cargo's native completer doesn't know what to suggest (after --, which passes arguments to
  the target binary), tab completion fails entirely.

### Steps to reproduce

 1. Be on NixOS 26.05 with fish shell and cargo installed
  2. In any cargo project with a binary:
  cargo run --bin my-app -- results/<TAB>
  3. Observe that file completion fails

### Expected behaviour

Pressing Tab after -- should complete file paths, as fish's built-in cargo.fish completion does.

### Screenshots

_No response_

### Relevant log output
```console
error: no such command: `cargo`

  help: view all installed commands with `cargo --list`
  help: find a package to install `cargo` with `cargo search cargo-cargo`
```
### Additional context

 Cargo's native completion (CARGO_COMPLETE=fish) is still an unstable feature (https://doc.rust-lang.org/nightly/cargo/reference/unstable.html) with known limitations (https://github.com/rust-lang/cargo/issues/14520). The inability to complete file paths after -- is a
  long-standing upstream issue: rust-lang/cargo#3184 (https://github.com/rust-lang/cargo/issues/3184) (open since 2016).

  Workaround: Place an empty file at ~/.config/fish/completions/cargo.fish to shadow the vendor completion. Fish's built-in completion then takes over.

  Suggested fix: Don't ship native fish completion until cargo stabilizes it and resolves rust-lang/cargo#3184. Alternatively, drop the --exclusive flag so fish can fall back to file completion.

  Issue drafted with AI assistance (Claude). Bug independently reproduced and verified.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.05 (Yarara), 26.05.20260627.714a5f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/agyg2m8bkbcr2d5p57my3bla8794arlp-source`

### Notify maintainers

@Mic92 @winterqt

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545180
