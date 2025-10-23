From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ripgrep: test failures
Date: Thu, 23 Oct 2025 11:10:45 +0000
Message-ID: <454852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454852
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

ripgrep failed to build for 

### Steps to reproduce

Working commit:

```nix
nixpkgs.url = "github:nixos/nixpkgs?branch=staging-next&rev=dace194d4791e7dec990c0671795f1e73ff4d196";
```

Failed commit:

```nix
nixpkgs.url = "github:nixos/nixpkgs?branch=staging-next&rev=387a92d18b3ff50e3eca63cb5b2bff679a068985";
```

### Expected behaviour

No failures expected.

### Screenshots

_No response_

### Relevant log output

```console
...
ripgrep> test regression::r829_original ... ok(B
ripgrep> 
ripgrep> failures:
ripgrep> 
ripgrep> ---- misc::sort_accessed stdout ----
ripgrep> 
ripgrep> thread 'misc::sort_accessed' panicked at tests/misc.rs:1132:5:
ripgrep> 
ripgrep> printed outputs differ!
ripgrep> 
ripgrep> expected:
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> a:test
ripgrep> dir/c:test
ripgrep> b:test
ripgrep> dir/d:test
ripgrep> 
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> 
ripgrep> got:
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> a:test
ripgrep> dir/c:test
ripgrep> dir/d:test
ripgrep> b:test
ripgrep> 
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> 
ripgrep> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
ripgrep> 
ripgrep> ---- misc::sortr_accessed stdout ----
ripgrep> 
ripgrep> thread 'misc::sortr_accessed' panicked at tests/misc.rs:1141:5:
ripgrep> 
ripgrep> printed outputs differ!
ripgrep> 
ripgrep> expected:
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> dir/d:test
ripgrep> b:test
ripgrep> dir/c:test
ripgrep> a:test
ripgrep> 
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> 
ripgrep> got:
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> b:test
ripgrep> dir/d:test
ripgrep> dir/c:test
ripgrep> a:test
ripgrep> 
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> 
ripgrep> 
ripgrep> ---- feature::f2361_sort_nested_files stdout ----
ripgrep> 
ripgrep> thread 'feature::f2361_sort_nested_files' panicked at tests/feature.rs:952:5:
ripgrep> 
ripgrep> printed outputs differ!
ripgrep> 
ripgrep> expected:
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> foo
ripgrep> dir/bar
ripgrep> 
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> 
ripgrep> got:
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> dir/bar
ripgrep> foo
ripgrep> 
ripgrep> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ripgrep> 
ripgrep> 
ripgrep> 
ripgrep> failures:
ripgrep>     feature::f2361_sort_nested_files
ripgrep>     misc::sort_accessed
ripgrep>     misc::sortr_accessed
ripgrep> 
ripgrep> test result: FAILED(B. 317 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.59s
ripgrep> 
ripgrep> error: test failed, to rerun pass `--test integration`
error: Cannot build '/nix/store/7yij588iy23f0qb1nv2722z9xxr65dlv-ripgrep-15.1.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/jcwmx5x3ka5f7hpndgnlzjcp6qk51xn1-ripgrep-15.1.0
       Last 25 log lines:
       >
       > expected:
       > ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > foo
       > dir/bar
       >
       > ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >
       > got:
       > ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > dir/bar
       > foo
       >
       > ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >
       >
       >
       > failures:
       >     feature::f2361_sort_nested_files
       >     misc::sort_accessed
       >     misc::sortr_accessed
       >
       > test result: FAILED(B. 317 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.59s
       >
       > error: test failed, to rerun pass `--test integration`
       For full logs, run:
         nix log /nix/store/7yij588iy23f0qb1nv2722z9xxr65dlv-ripgrep-15.1.0.drv
error: Cannot build '/nix/store/8kvddwpk19879barlhl3adsl073lfgpr-gemini-cli-vscode-ide-companion-vsix-0.10.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7x8a89rkxvhkn4kp4s8p8kk6wq77y2ba-gemini-cli-vscode-ide-companion-vsix-0.10.0
error: Cannot build '/nix/store/jg6g0z3sw7w3i6vif5gnm032pnnffrip-home-manager-applications.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ybg4j77cqg1rw8hvjl7am142xnw1k9cg-home-manager-applications
error: Cannot build '/nix/store/5q5v4n03n19irzg2xw7jz8qff3d3wmr7-home-manager-fonts.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5ipb00sjacl7vism27402k4hb0b1nqsn-home-manager-fonts
error: Cannot build '/nix/store/k37m9pb5hx2xlasj0p7l1qrxliszp87p-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z8w0z5c0i2m8336z7hlfjw5byz8zl8lx-home-manager-path
error: Cannot build '/nix/store/nzv73p8mzn49varz5m73qpijma1ik6y2-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9zs3f667fv6shq46vvd99r0j9xjq3m9q-home-manager-generation
error: Cannot build '/nix/store/qnb0w2rzlm0sbzpgxnrv9rd8c7shmjwa-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dqzhpgz40b6gcjynf5iy6v9lssb2v0xq-user-environment
error: Cannot build '/nix/store/3cjza7f9mscaqzq48k2riwwwkw8y6ha9-activation-leonardlee.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/r7sw90rlvw6jjy9apar70dvfwg4jb8ja-activation-leonardlee
error: Cannot build '/nix/store/64bbk6wrrvbijrpipl622y1d71qskz5x-darwin-system-25.11.c3211fc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ibnwgfw8r2q4gla5pflfh60c2c9x9kcf-darwin-system-25.11.c3211fc
```

### Additional context

_No response_

### System metadata

```console
$ nix-shell --packages nix-info --run "nix-info --markdown"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/imsmjcggw9hjpm5rvjk3jsp5xla20wwq-source`
```

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454852
