From: "deephack1982" <deephack1982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jocalsend
Date: Tue, 18 Nov 2025 11:09:02 +0000
Message-ID: <462862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462862
X-GitHub-Login: deephack1982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

nix shell nixpkgs#jocalsend

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

Search in Hydra is giving HTTP 500 right now

### Relevant log output
```console
Compiling jocalsend v1.6.1803 (/build/source)
error[E0658]: `let` expressions in this position are unstable
   --> src/app/widgets.rs:397:12
    |
397 |         if let Some(md) = request.files.values().next()
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/app/widgets.rs:398:16
    |
398 |             && let Some(ref preview) = md.preview
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
  --> src/app/file_finder.rs:66:12
   |
66 |         if let Some(owd) = self.working_dir.as_ref()
   |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
   |
   = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/app/handle.rs:101:24
    |
101 |                     if let Some(changed) = self.file_finder.input.handle_event(&event)
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/app/handle.rs:124:24
    |
124 |                     if let Some(changed) = self.input.handle_event(&event)
    |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/app/handle.rs:271:16
    |
271 |             && let Err(e) = self.file_finder.set_cwd(&file)
    |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `jocalsend` (bin "jocalsend") due to 6 previous errors
error: builder for '/nix/store/3jdxd8jamcnaqva2zck7rd1rjx1jv86s-jocalsend-1.6.1803.drv' failed with exit code 101;
       last 25 log lines:
       >    --> src/app/handle.rs:101:24
       >     |
       > 101 |                     if let Some(changed) = self.file_finder.input.handle_event(&event)
       >     |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
       >
       > error[E0658]: `let` expressions in this position are unstable
       >    --> src/app/handle.rs:124:24
       >     |
       > 124 |                     if let Some(changed) = self.input.handle_event(&event)
       >     |                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
       >
       > error[E0658]: `let` expressions in this position are unstable
       >    --> src/app/handle.rs:271:16
       >     |
       > 271 |             && let Err(e) = self.file_finder.set_cwd(&file)
       >     |                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     |
       >     = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
       >
       > For more information about this error, try `rustc --explain E0658`.
       > error: could not compile `jocalsend` (bin "jocalsend") due to 6 previous errors
       For full logs, run:
         nix log /nix/store/3jdxd8jamcnaqva2zck7rd1rjx1jv86s-jocalsend-1.6.1803.drv
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.05 (Warbler), 25.05.20251113.3acb677`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05, nixos-hardware"`
 - nixpkgs: `/nix/store/zb9wscd33psnx104xs09qf5y0pn6ijah-source`

### Notify maintainers

@Cameo007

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462862
