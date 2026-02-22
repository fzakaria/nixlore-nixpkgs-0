From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ols
Date: Sun, 22 Feb 2026 04:37:58 +0000
Message-ID: <492937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492937
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Just install the package with the newest version of Odin

There was a breaking change in Odin 2026-02 regarding the `using` statement which is also what is causing this problem, updating the package should resolve it

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321917189

### Relevant log output

```console
error: Cannot build '/nix/store/slmkhyzzqffrra11i8dynfjzl0q6vvcy-ols-0-unstable-2025-11-06.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/xn5m3rfdmzp6jnsdns40qrwssfrpnsjq-ols-0-unstable-2025-11-06
       Last 25 log lines:
       >      ^~~~~~~~^
       >       It you do require it for refactoring purposes or legacy code, it can be enabled on a per-file basis with '#+feature using-stmt'
       > /build/source/src/server/collector.odin(876:2) Error: 'using' has been disallowed as it is considered bad practice to use as a statement outside of immediate refactoring
       >       using ast
       >       ^~~~~~~~^
       >       It you do require it for refactoring purposes or legacy code, it can be enabled on a per-file basis with '#+feature using-stmt'
       > /build/source/src/server/ast.odin(1106:2) Error: 'using' has been disallowed as it is considered bad practice to use as a statement outside of immediate refactoring
       >    using ast
       >       ^~~~~~~~^
       >       It you do require it for refactoring purposes or legacy code, it can be enabled on a per-file basis with '#+feature using-stmt'
       > /build/source/src/server/analysis.odin(1122:2) Error: 'using' has been disallowed as it is considered bad practice to use as a statement outside of immediate refactoring
       >       using ast
       >       ^~~~~~~~^
       >       It you do require it for refactoring purposes or legacy code, it can be enabled on a per-file basis with '#+feature using-stmt'
       > /build/source/src/odin/printer/visit.odin(1411:2) Error: 'using' has been disallowed as it is considered bad practice to use as a statement outside of immediate refactoring
       >    using ast
       >       ^~~~~~~~^
       >       It you do require it for refactoring purposes or legacy code, it can be enabled on a per-file basis with '#+feature using-stmt'
       > /build/source/src/server/analysis.odin(1617:2) Error: 'using' has been disallowed as it is considered bad practice to use as a statement outside of immediate refactoring
       >       using ast
       >       ^~~~~~~~^
       >       It you do require it for refactoring purposes or legacy code, it can be enabled on a per-file basis with '#+feature using-stmt'
       > Running phase: installPhase
       > install: cannot stat 'ols': No such file or directory
       > install: cannot stat 'odinfmt': No such file or directory
       For full logs, run:
         nix log /nix/store/slmkhyzzqffrra11i8dynfjzl0q6vvcy-ols-0-unstable-2025-11-06.drv
error: Cannot build '/nix/store/mnrwvzxfvr0kz8syc18xgzwi0y12f1wf-man-paths.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4a89w0z4g9j09x6x4rvmmhh3cpkka5rd-man-paths
error: Cannot build '/nix/store/36jbp6kkcnqly89wqda3bbi29d4656lg-ols-0-unstable-2025-11-06_fish-completions.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jjnm1z8lb0qgc5garxc1298giw55v42h-ols-0-unstable-2025-11-06_fish-completions
error: Cannot build '/nix/store/al8zf71jzc74b66sy0nch1lms3j1znlh-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/srhrdd63ywgppki4anbs3hyxmqfgpw7g-system-path
error: Cannot build '/nix/store/xf4x3v26x3ic7mgpqcz9m6gj0ff4l607-nixos-system-enma-26.05.20260217.0182a36.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/348pxjdmbncn4lvw67jsw7fjnhrjn02q-nixos-system-enma-26.05.20260217.0182a36
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@Astavie 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/492937
