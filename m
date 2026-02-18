From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: avoid leaking environment variables in all subprocess calls
Date: Wed, 18 Feb 2026 19:52:42 +0000
Message-ID: <491850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491850
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Right now the behavior of `process.run_wrapper`, the wrapper we use to call most (all?) subprocess inside `nixos-rebuild-ng`, is to preserve the current environment variables, both in the local call ([see](https://github.com/NixOS/nixpkgs/blob/7f224715bff7b1ded3615925190a5fc260cbfa4d/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L143)) and in the remote call ([see](https://github.com/NixOS/nixpkgs/blob/7f224715bff7b1ded3615925190a5fc260cbfa4d/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L122); we can add the `-i` flag to `env` to "clean" the environment variables).

And we don't even need environment variables most of the time, they're completely unnecessary except in a few special circumstances (`switch-to-activation` is probably the main culprit here).

So instead of leaking environment variables, `run_wrapper` should always pass a clean environment and only add environment variables when needed. This involves changing the signature of the `run_wrapper` from `extra_env` to just `env`, and if this is `None` we should set the `env={}` to ensure the subprocess is called without environment variables. The few exceptions where we want to leak environment variables from the system, e.g. `LOCAL_ARCHIVE` for `switch-to-activation` should be done explicitly.

Since we will always work with a clean environment, usage of things like `--preserve-env` that is introduced in https://github.com/NixOS/nixpkgs/pull/491848 can be removed in favor of using `sudo env ENV_1=true ENV2=false command` instead, that is much more clear and has less security issues.

### Steps to reproduce

N/A, this is most a technical change and the issue itself is a reminder for me (or someone else that is interested) to implement later.

### Expected behaviour

N/A.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.0, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

### Notify maintainers

@thiagokokada 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491850
