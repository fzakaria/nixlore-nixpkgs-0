From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: or-tools: Won't build with SCIP 10 (Target SCIP::libscip not available.)
Date: Fri, 12 Dec 2025 18:46:39 +0000
Message-ID: <470214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470214
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

So I am working on updating the `scipopt-*` packages in PR #463827 and fixing #468912 but `or-tools` still fails to build with the new SCIP version.
```
[...]
-- Python: /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13
CMake Error at cmake/check_deps.cmake:111 (message):
  Target SCIP::libscip not available.
Call Stack (most recent call first):
  CMakeLists.txt:453 (include)
```
As suggested in PR #463827 , probably it is the custom patch defined in `or-tools` for SCIP that is not working with SCIP 10. But I am not qualified to fix the patch.

### Steps to reproduce

`nixpkgs-review pr --print-result 463827`

### Expected behaviour

`or-tools` and dependent packages build just fine

### Screenshots

_No response_

### Relevant log output

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463827`
Commit: `b5a3cc12d8851546a3f84f576cf6a9f782442f6f`

### `x86_64-linux`

  :x: 4 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)

  :white_check_mark: 7 packages built:

- nixpkgs-manual
- scipopt-gcg
- scipopt-papilo
- scipopt-scip
- scipopt-soplex
- scipopt-ug
- scipopt-zimpl

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.60, NixOS, 25.11 (Xantusia), 25.11.20251204.c97c47f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/home/paulm/.cache/nixpkgs-review/pr-463827-2/nixpkgs`

### Notify maintainers

@andersk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/470214
