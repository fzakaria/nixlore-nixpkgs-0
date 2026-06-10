From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gleam
Date: Wed, 10 Jun 2026 13:15:57 +0000
Message-ID: <530351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530351
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `gleam`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/331065494/nixlog/1

### Relevant log output

```console
running 4 tests
  Resolving versions
  Resolving versions
  Compiling escript_ok
test tests::escript_success_with_dependency ... FAILED
  Resolving versions
  Compiling escript_with_wrong_arity_main_function
   Compiled in 0.50s
   Compiled in 0.53s
test tests::escript_with_wrong_arity_main_function ... ok
  Resolving versions
  Compiling escript_without_main_function
Hello, Joe!
   Compiled in 0.48s
test tests::escript_without_main_function ... ok
test tests::escript_success ... ok

failures:

---- tests::escript_success_with_dependency stdout ----

thread 'tests::escript_success_with_dependency' (17146) panicked at compiler-cli/src/http.rs:69:22:
Failed to create reqwest client: reqwest::Error { kind: Builder, source: General("No CA certificates were loaded from the system") }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    tests::escript_success_with_dependency

test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.79s

error: test failed, to rerun pass `-p test-commands --lib`
```

### Additional context

The `escript_success_with_dependency` test seems to fail since in this test case, the gleam compiler tries to compile a script that pulls in a dependency from the internet.
This currently fails because of missing CA certs, but would probably still fail if we provided CA certs, given that nix derivations generally don't have internet access.
I suggest we skip this test (I'm just not currently sure how to).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/3a2vdn5i7vd2wl654xs8nb52jf1v6cbh-source`

### Notify maintainers

@PhilTaken 
@llakala 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/530351
