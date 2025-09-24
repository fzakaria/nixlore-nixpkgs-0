From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel, bazel_8: genrule doesn't support remote execution because of nix paths
Date: Wed, 24 Sep 2025 12:21:15 +0000
Message-ID: <445779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445779
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Attempting to use remote execution on genrule targets will fail with errors like
```console
/nix/store/sbprjz56b63060wjcgkbl5f0agxb7kh0-bash/bin/bash -c 'source external/bazel_tools/tools/genrule/genrule-setup.sh; ...'
```
This is because remote executor will not have store path for `bash` hardwired into nixpkgs bazel.
Root cause is that Bazel doesn't use hermetic bash and relies on host bash for local or remote execution, and nixpkgs version fixes that for local builds but isn't sufficient for remote ones.

### Steps to reproduce

Use bazel remote execution to build a `genrule` target

### Expected behaviour

Remote execution should work, be it by using remote host bash or by using hermetic bash (needs changes on Bazel side)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.45, NixOS, 25.05 (Warbler), 25.05.809619.d179d77c139e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/3r0h6x7nl95fik5sqw5y9m9w6137kp8k-nixos-25.05/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445779
