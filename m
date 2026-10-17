From: "youvegotmoxie" <youvegotmoxie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Atuin: Cargo tests failing
Date: Sat, 17 Oct 2026 20:37:33 +0000
Message-ID: <575388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575388
X-GitHub-Login: youvegotmoxie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Unable to install Atuin due to failing cargo tests


Related: #575386

### Steps to reproduce

Try installing `pkgs.atuin` using nixpkgs unstable

### Minimal reproducer

```nix
atuin> error: test failed, to rerun pass `-p atuin --test e2e_capture`
error: Cannot build '/nix/store/g144wicsf2xrv1hxc3wkf95y6dzdf6fq-atuin-18.23.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/9j11xr6p8a051ipbp8hn6ba1957w0arn-atuin-18.23.0
       Last 25 log lines:
       > running 8 tests
       > test pty::cursor_reports_follow_output_order::split_5_9 ... ok
       > test pty::cursor_reports_follow_output_order::split_4_7 ... ok
       > test pty::cursor_reports_follow_output_order::split_6_12 ... ok
       > test pty::cursor_reports_follow_output_order::split_7_16 ... ok
       > test pty::cursor_reports_follow_output_order::split_1_0 ... ok
       > test pty::cursor_reports_follow_output_order::split_2_1 ... ok
       > test pty::cursor_reports_follow_output_order::split_3_5 ... ok
       > test filtered_commands_leave_no_captured_output ... FAILED
       >
       > failures:
       >
       > ---- filtered_commands_leave_no_captured_output stdout ----
       >
       > thread 'filtered_commands_leave_no_captured_output' (11544125) panicked at crates/atuin/tests/e2e_capture.rs:142:9:
       > timed out waiting for the last command's captured output; captured: []
       > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       >
       >
       > failures:
       >     filtered_commands_leave_no_captured_output
       >
       > test result: FAILED. 7 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 31.08s
       >
       > error: test failed, to rerun pass `-p atuin --test e2e_capture`
       For full logs, run:
         nix log /nix/store/g144wicsf2xrv1hxc3wkf95y6dzdf6fq-atuin-18.23.0.drv
error: Cannot build '/nix/store/rpxrwda1d8325wdqamajwvibbpja77c8-hm_..zshrc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nmyn23fmh8ak9a2j4fnfq5q0l3giv3vn-hm_..zshrc
error: Cannot build '/nix/store/m3irhrs7nrm64ihf1bixfv80794q9158-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j44b5ly6p26hj2kzmmnvmaxg7h149rsy-home-manager-fonts
error: Cannot build '/nix/store/zgg4rwn0f5jbyirlkrmy6k4zb39r38xl-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h5civ0azvaabgcxlslvgp7gqjqyxgrvy-home-manager-path
error: Cannot build '/nix/store/njrg7vwhd356iqacyfhx2dxnnzv3dyxl-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yb4p5av0ksvg22m5pmccdgpwrrzhwi8j-home-manager-generation
error: Cannot build '/nix/store/sbzf6z5nnsdd0nbqpfbl9ayscg8bbfnp-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9fdh2598h8b7931fg15bkdc03z5azm75-user-environment
error: Cannot build '/nix/store/s4g479n0zbj3z67jp87wk03232l92x07-activation-mike.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2mmbmxb6pgq00s26x1q2dxjzv91z2b99-activation-mike
error: Cannot build '/nix/store/kwd8rclsxq6y91a8qil2xv640fi21x88-darwin-system-26.11.4cff07d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2b1dnqi5miwr7w7024720z9n8zpblybc-darwin-system-26.11.4cff07d
┏━ 8 Errors:
 ⋮
┃        > failures:
┃        >
┃        > ---- filtered_commands_leave_no_captured_output stdout ----
┃        >
┃        > thread 'filtered_commands_leave_no_captured_output' (11544125) panicked at crates/atuin/tests/e2e_capture.rs:142:9:
┃        > timed out waiting for the last command's captured output; captured: []
┃        > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
┃        >
┃        >
┃        > failures:
┃        >     filtered_commands_leave_no_captured_output
┃        >
┃        > test result: FAILED. 7 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 31.08s
┃        >
┃        > error: test failed, to rerun pass `-p atuin --test e2e_capture`
┃        For full logs, run:
┃          nix log /nix/store/g144wicsf2xrv1hxc3wkf95y6dzdf6fq-atuin-18.23.0.drv
```

### Expected behaviour

I can install this software

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/243b3cqpjfmfffxfpyq6yjpp8ypc2x38-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/575388
