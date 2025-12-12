From: "BlitDev" <BlitDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: naev
Date: Fri, 12 Dec 2025 15:40:39 +0000
Message-ID: <470173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470173
X-GitHub-Login: BlitDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. nix shell (nixos-unstable branch)#naev

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314205008

### Relevant log output

```console
❯ nix shell nl-unstable#naev
error: Cannot build '/nix/store/xgqwj6rq7xg15bf98377ia5fds2vnl21-naev-0.12.6.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/bpqcb6khp6jn6yry81mbzwa1j6c0mp71-naev-0.12.6
       Last 25 log lines:
       >     self.generate_target(t)
       >     ~~~~~~~~~~~~~~~~~~~~^^^
       >   File "/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py", line 1065, in generate_target
       >     o, s = self.generate_single_compile(target, src, False, [],
       >            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^
       >                                         header_deps + d_generated_deps + fortran_order_deps,
       >                                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                                         fortran_inc_args)
       >                                         ^^^^^^^^^^^^^^^^^
       >   File "/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py", line 3123, in generate_single_compile
       >     commands += self._generate_single_compile_target_args(target, compiler)
       >                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/ninjabackend.py", line 3019, in _generate_single_compile_target_args
       >     commands = self.generate_basic_compiler_args(target, compiler)
       >   File "/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/backend/backends.py", line 932, in generate_basic_compiler_args
       >     commands += compiler.get_option_std_args(target, self.environment, target.subproject)
       >                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/f8gicbns4hymkc8k82h6c1cnz4pjs7ip-meson-1.9.1/lib/python3.13/site-packages/mesonbuild/compilers/cpp.py", line 517, in get_option_std_args
       >     assert isinstance(std, str)
       >            ~~~~~~~~~~^^^^^^^^^^
       > AssertionError
       >
       > ERROR: Unhandled python exception
       >
       >     This is a Meson bug and should be reported!
```

### Additional context

This problem is also present in 25.11.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20251209.09eb77e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/wdqrnd6fkxdsf4xn2kkfa8f42shfw0i3-source`

### Notify maintainers

@ralismark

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470173
