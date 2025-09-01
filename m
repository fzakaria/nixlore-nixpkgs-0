From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbus-broker: crashes with SIGABRT during test on kernel 6.16+
Date: Mon, 01 Sep 2025 21:07:37 +0000
Message-ID: <439331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439331
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

```
       > 28/28 dbus-broker:unit / D-Bus Socket Options                 FAIL            0.13s   killed by signal 6 SIGABRT
       > >>> MSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 MESON_TEST_ITERATION=1 ASAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1 MALLOC_PERTURB_=120 UBSAN_OPTIONS=halt_on_error=1:abort_on_error=1:print_summary=1:print_stacktrace=1 /build/source/build/src/test-sockopt
       >  ✀
       > stderr:
       > test-sockopt: ../src/util/test-sockopt.c:85: test_peerpidfd_client: Assertion `false && "r == SOCKOPT_E_REAPED"' failed.
       > test-sockopt: ../src/util/test-sockopt.c:23: wait_and_verify: Assertion `false && "WIFEXITED(status)"' failed.
       >
```

### Steps to reproduce

`nix build github:nixos/nixpkgs/126a27a4a0b431eb354fe9692b8f4198f18f97e2#dbus-broker -L --rebuild`

### Expected behaviour

package should build successfully

### Additional context

It's likely this is a failure due to a kernel change. hydra can build this successfully.

Applying the fix for a recent tailscale failure due to kernel changes does not help, so it's unrelated to #438765

After downgrading one of my builders to the LTS kernel (6.12) it builds successfully.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/m35r8yr6dn4yxabfq4z9iqp5d8w1aa7w-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439331
