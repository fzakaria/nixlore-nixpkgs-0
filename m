From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gitu
Date: Tue, 03 Feb 2026 17:36:57 +0000
Message-ID: <486623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486623
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```bash
nix build nixpkgs#gitu
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319712359

### Relevant log output

```console
Compiling gitu v0.40.0 (/build/source)
warning: unused import: `setup_clone`
 --> src/tests/remote.rs:3:47
  |
3 | use crate::{git::remote::*, repo_setup_clone, setup_clone, tests::helpers::RepoTestContext};
  |                                               ^^^^^^^^^^^
  |
  = note: `#[warn(unused_imports)]` (part of `#[warn(unused)]`) on by default

error[E0716]: temporary value dropped while borrowed
   --> src/git/parse/status/mod.rs:708:55
    |
708 |                     if *c1 == ' ' { "space" } else { &c1.to_string() },
    |                                                      -^^^^^^^^^^^^^-
    |                                                      ||            |
    |                                                      ||            temporary value is freed at the end of this statement
    |                                                      |creates a temporary value which is freed while still in use
    |                                                      borrow later used here
    |
    = note: consider using a `let` binding to create a longer lived value

error[E0716]: temporary value dropped while borrowed
   --> src/git/parse/status/mod.rs:709:55
    |
709 |                     if *c2 == ' ' { "space" } else { &c2.to_string() }
    |                                                      -^^^^^^^^^^^^^-
    |                                                      ||            |
    |                                                      ||            temporary value is freed at the end of this statement
    |                                                      |creates a temporary value which is freed while still in use
    |                                                      borrow later used here
    |
    = note: consider using a `let` binding to create a longer lived value

For more information about this error, try `rustc --explain E0716`.
warning: `gitu` (lib test) generated 1 warning
error: could not compile `gitu` (lib test) due to 2 previous errors; 1 warning emitted
warning: build failed, waiting for other jobs to finish...
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05.20260108.3497aa5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/aqhcr0kv7d91rfm0ca77rbakjk5gkbq6-source`

### Notify maintainers

@evanrichter 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486623
