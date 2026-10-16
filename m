From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: atuin
Date: Fri, 16 Oct 2026 08:30:45 +0000
Message-ID: <574761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574761
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Use Nixpkgs unstable on `aarch64-darwin`.
2. Build Atuin:

```console
nix build nixpkgs#atuin
```

3. Observe the failing end-to-end capture test.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349284273

### Relevant log output

```console
running 8 tests
test pty::cursor_reports_follow_output_order::split_1_0 ... ok
test pty::cursor_reports_follow_output_order::split_6_12 ... ok
test pty::cursor_reports_follow_output_order::split_7_16 ... ok
test pty::cursor_reports_follow_output_order::split_4_7 ... ok
test pty::cursor_reports_follow_output_order::split_5_9 ... ok
test pty::cursor_reports_follow_output_order::split_3_5 ... ok
test pty::cursor_reports_follow_output_order::split_2_1 ... ok
test filtered_commands_leave_no_captured_output ... FAILED

failures:

---- filtered_commands_leave_no_captured_output stdout ----

thread 'filtered_commands_leave_no_captured_output' panicked at crates/atuin/tests/e2e_capture.rs:142:9:
timed out waiting for the last command's captured output; captured: []
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    filtered_commands_leave_no_captured_output

test result: FAILED. 7 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 31.25s

error: test failed, to rerun pass `-p atuin --test e2e_capture`
```

### Additional context

Hydra reproduces the failure for `atuin-18.23.0` on `aarch64-darwin`:

- [Latest failing build 349284273](https://hydra.nixos.org/build/349284273)
- [Raw log for build 349284273](https://hydra.nixos.org/build/349284273/log/raw)
- [Previous failing build 349081028](https://hydra.nixos.org/build/349081028)
- [Raw log for build 349081028](https://hydra.nixos.org/build/349081028/log/raw)
- [Atuin aarch64-darwin job history](https://hydra.nixos.org/job/nixpkgs/unstable/atuin.aarch64-darwin/all)

The failure occurs in `filtered_commands_leave_no_captured_output`, which waits for the output-capture daemon to record the final command. The test times out because no captured output appears.

Atuin upstream added this test in [atuinsh/atuin#4081](https://github.com/atuinsh/atuin/pull/4081). I found no existing upstream issue for this Darwin failure. [atuinsh/atuin#4266](https://github.com/atuinsh/atuin/issues/4266) is related to output filtering but is not a report of this timeout.

### System metadata

```text
- system: "aarch64-darwin"
- package: atuin-18.23.0
```

### Notify maintainers

@SuperSandro2000 @sciencentistguy @_0x4A6F @rvdp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/574761
