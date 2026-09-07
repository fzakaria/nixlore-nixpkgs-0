From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.idea: overriding vmopts no longer works
Date: Mon, 07 Sep 2026 09:43:10 +0000
Message-ID: <560819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560819
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

After #553326 was merged, attempting to override `vmopts` using `jetbrains.idea.override { vmopts = "-Dfoo"; }` no longer sets any value to `IDEA_VM_OPTIONS` in the wrapper.

### Steps to reproduce

In a clone of the nixpkgs master branch:

```shell
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --expr 'with import ./. { }; jetbrains.idea.override { vmopts = "-Dfoo"; }'
…
$ grep IDEA_VM_OPTIONS result/bin/idea
export IDEA_VM_OPTIONS=${IDEA_VM_OPTIONS-''}
```


### Expected behaviour

Before #553326:

```shell
$ NIXPKGS_ALLOW_UNFREE=1 nix-build --expr 'with import ./. { }; jetbrains.idea.override { vmopts = "-Dfoo"; }'
…
$ grep IDEA_VM_OPTIONS result/bin/idea
export IDEA_VM_OPTIONS=${IDEA_VM_OPTIONS-'/nix/store/pykyirqmkllf1v6idakp2hhr47kgfjjl-idea64.vmoptions'}
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.3, NixOS, 26.11 (Zokor), 26.11.20260906.f2d0784`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/sijq1lpp6gkhg93lmxp9qi2ppa2r6vjp-source`


### Notify maintainers

@theCapypara 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/560819
