From: "amitmaish" <amitmaish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nushell
Date: Mon, 20 Apr 2026 16:51:29 +0000
Message-ID: <511795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511795
X-GitHub-Login: amitmaish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. nix build nixpkgs/nixos-unstable#nushell

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326446212

### Relevant log output

```console
> thread 'main' (1) panicked at tests/shell/environment/env.rs:261:5:
       > assertion failed: actual.out.ends_with("SHLVL:6")
       >
       > ---- serial - shell::environment::env::env_shlvl_in_exec_repl stdout ----
       > === stderr
       > Error:   × I/O error: Operation not permitted (os error 1)
       >
       >
       >
       > thread 'main' (1) panicked at tests/shell/environment/env.rs:272:5:
       > assertion failed: actual.out.ends_with("SHLVL:30")
       >
       >
       > failures:
       >     serial: shell::environment::env::env_shlvl_in_repl
       >     serial: shell::environment::env::env_shlvl_in_exec_repl
       >
       > test result: FAILED(B. 1784 passed; 2 failed; 25 ignored; 0 filtered out; across 4 groups, finished in 58.35s
```

### Additional context

The Hydra build succeeded on the nixpkgs-unstable branch, but when I ran `nix build nixpkgs/nixpkgs-unstable#nushell` I encountered the same issue.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/511795
