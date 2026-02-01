From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nushell (mac)
Date: Sun, 01 Feb 2026 12:10:02 +0000
Message-ID: <485915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485915
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

It is failing on MAC only

I do not have a macbook, the info that I gained was from the mac test on this PR

https://github.com/BirdeeHub/nix-wrapper-modules/pull/262

actions run:

https://github.com/BirdeeHub/nix-wrapper-modules/actions/runs/21562320841/job/62128164845?pr=262

It appears that it is getting a permission error on a test. Maybe this is a new test?

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/320764026

### Relevant log output
```console
failures:
      
      ---- shell::environment::env::path_is_a_list_in_repl stdout ----
      === stderr
      Error:   × I/O error: Permission denied (os error 13)
      
      
      
      thread 'shell::environment::env::path_is_a_list_in_repl' (277003) panicked at tests/shell/environment/env.rs:281:5:
      assertion failed: actual.out.ends_with("path:list<string>")
      note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
      
      
      failures:
          shell::environment::env::path_is_a_list_in_repl
      
      test result: FAILED. 1577 passed; 1 failed; 27 ignored; 0 measured; 8 filtered out; finished in 131.27s
      
      error: test failed, to rerun pass `--test main`
```
### Additional context

_No response_

### System metadata

Nix (Determinate Nix 3.15.2) 2.33.1

But its a github action so running that command is not the easiest.

It is using the determinate nix github action on their free macos runner

### Notify maintainers

@Br1ght0ne @JohnTitor @JoaquinTrinanes @ryan4yin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485915
