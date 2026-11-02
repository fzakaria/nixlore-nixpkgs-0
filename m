From: "youvegotmoxie" <youvegotmoxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: atuin
Date: Mon, 02 Nov 2026 23:06:09 +0000
Message-ID: <582453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582453
X-GitHub-Login: youvegotmoxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Atuin fails to build on aarch64 Darwin due to failing tests. 

Similar to https://github.com/NixOS/nixpkgs/issues/578686
```rust
┏━ 8 Errors:
 ⋮
┃        >
┃        > thread 'a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi' (3339385) panicked at crates/atuin/tests/common/ai.rs:453:5:
┃        > failed:
┃        > stdout:
┃        > stderr: Error: Pi is running this session here: `--as-is` resumes this copy as it is, `atuin threads resume 01a19e37-52a2-7191-9206-f235932a5b72 --fork` forks it from @…
┃        >
┃        > Location:
┃        >     crates/atuin-ai/src/commands/resume.rs:556:38
┃        >
┃        >
┃        >
┃        > failures:
┃        >     a_diverged_copy_resumes_only_as_chosen::agent_4_Agent__Pi
┃        >     a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi
┃        >
┃        > test result: FAILED. 45 passed; 2 failed; 0 ignored; 0 measured; 21 filtered out; finished in 15.60s
┃        >
┃        > error: test failed, to rerun pass `-p atuin --test e2e_ai_sessions`
┃        For full logs, run:
┃          nix log /nix/store/bnr0j48mrw31fpx49af243fdlbz6viss-atuin-18.24.4.drv
```


### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
failures:

---- a_diverged_copy_resumes_only_as_chosen::agent_4_Agent__Pi stdout ----

thread 'a_diverged_copy_resumes_only_as_chosen::agent_4_Agent__Pi' (3335110) panicked at crates/atuin/tests/e2e_ai_sessions.rs:542:9:
--switch not offered: Error: this copy went another way than @5980497d's: `--as-is` resumes this copy as it is, `atuin threads resume 01a19e37-4607-7357-98b4-3e8d500c6dd2 --fork` forks it from @5980497d's branch; `--branch` picks another:
  beb5b051  @5980497d · now · 6 msgs
  f2d291c8  this machine · now · 6 msgs

Location:
    crates/atuin-ai/src/commands/resume.rs:556:38

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi stdout ----

thread 'a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi' (3339385) panicked at crates/atuin/tests/common/ai.rs:453:5:
failed:
stdout:
stderr: Error: Pi is running this session here: `--as-is` resumes this copy as it is, `atuin threads resume 01a19e37-52a2-7191-9206-f235932a5b72 --fork` forks it from @ad64d1d6's branch

Location:
    crates/atuin-ai/src/commands/resume.rs:556:38



failures:
    a_diverged_copy_resumes_only_as_chosen::agent_4_Agent__Pi
    a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi

test result: FAILED. 45 passed; 2 failed; 0 ignored; 0 measured; 21 filtered out; finished in 15.60s
```

### Additional context

_No response_

### System metadata

```bash
$ nix-info
system: "aarch64-darwin", multi-user?: yes, version: nix-env (Nix) 2.34.9, channels(root): "nixpkgs", nixpkgs: /nix/store/hvh74qb10iv947ypr23a6lpsdf24pcd3-source
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582453
