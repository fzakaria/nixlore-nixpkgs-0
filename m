From: "Jorenar" <Jorenar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llama-cpp-cuda: not build on Hydra?
Date: Sat, 21 Nov 2026 13:44:57 +0000
Message-ID: <591314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591314
X-GitHub-Login: Jorenar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I wanted to install `llama-cpp-cuda`, but instead of fetching it from cache, the derivation started building from scratch.
Checked with `hydra-check` and found only missing build status (while e.g. for `llama-cpp-rocm` or `llama-cpp-vulkan` statuses are present).

### Steps to reproduce

Try to install package, or check with `hydra-check llama-cpp-cuda`

### Minimal reproducer
```sh
$ NIXPKGS_ALLOW_UNFREE=1 nix build 'nixpkgs#llama-cpp-cuda' --dry-run --no-link --impure
this derivation will be built:
  /nix/store/9rrmm2lhwf29wipxiiaq2dxsapfyz4g6-llama-cpp-1.0.0.drv
```
### Expected behaviour

Package is available from cache

Or if it's not cache-able, then a comment in derivation source would be appreciated

### Screenshots

_No response_

### Relevant log output
```console
$ hydra-check llama-cpp-cuda
Build Status for llama-cpp-cuda.x86_64-linux on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/llama-cpp-cuda.x86_64-linux
⚠ This job is not a member of the latest evaluation of its jobset. This means it was removed or had an evaluation error.

Links:
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/llama-cpp-cuda.x86_64-linux/all (all builds)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/llama-cpp-cuda.x86_64-linux/latest (latest successful build)
🔗 https://hydra.nixos.org/job/nixpkgs/unstable/llama-cpp-cuda.x86_64-linux/latest-finished (latest success from a finished eval)

info: showing inputs for the latest success from a finished eval...
Error: HTTP status client error (404 Not Found) for url (https://hydra.nixos.org/job/nixpkgs/unstable/llama-cpp-cuda.x86_64-linux/latest-finished)
```
### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@booxter @philiptaron @recutita @xddxdd @yuannan @ConnorBaker @GaetanLepage @SomeoneSerge @YorikSar @samuela @ethancedwards8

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
GitHub: https://github.com/NixOS/nixpkgs/issues/591314
