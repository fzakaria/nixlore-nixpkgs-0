From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: aws-c-common
Date: Mon, 15 Sep 2025 18:10:12 +0000
Message-ID: <443233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443233
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Just rebuild `aws-c-common` (`nix build nixpkgs#aws-c-common --rebuild`), even with `--cores 1` it can fail.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
aws-c-common> ***FAILURE*** Expected condition to be true: mu.maxrss > 0 [s_test_memory_usage_maxrss(): /build/source/tests/system_resource_util_test.c:30]
aws-c-common> ***FAILURE*** test_memory_usage_maxrss [ FAILED ]
aws-c-common>
aws-c-common> 99% tests passed, 1 tests failed out of 455
aws-c-common>
aws-c-common> Total Test time (real) =  20.98 sec
aws-c-common>
aws-c-common> The following tests FAILED:
aws-c-common> 	346 - test_memory_usage_maxrss (Failed)
aws-c-common> Errors while running CTest
aws-c-common> make: *** [Makefile:71: test] Error 8
```

### Additional context

With 128 cores and 384GB of RAM, this package always fails this test. Even with `--cores 1`.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.11 (Xantusia), 25.11.20250909.02b6f68`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.1) 2.31.1`
 - nixpkgs: `/nix/store/4bdm5fcwix168v4l6rr9p7a9iafgp6zs-source`

### Notify maintainers

@orivej @r-burns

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
GitHub: https://github.com/NixOS/nixpkgs/issues/443233
