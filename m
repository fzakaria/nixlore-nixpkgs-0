From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ugrep: Split out wrapped package?
Date: Thu, 14 May 2026 10:23:09 +0000
Message-ID: <520067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520067
X-GitHub-Login: jshholland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `ugrep` package [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ug/ugrep/package.nix) supports two arguments `wrapWithFilterUtils` and `createGrepReplacementLinks` (added in #443087) to bundle tools for searching binary packages and to create a `bin/grep` (etc) links to drop-in for GNU grep. However, if these are used, then the whole package is recompiled from scratch, just for some mechanical stuff in the `fixupPhase`.

I propose that it would make sense to follow the pattern used elsewhere in nixpkgs and have a `ugrep-unwrapped` package and a separate `ugrep` which takes these options, and/or aliases to predefined versions of this package.

### Steps to reproduce

Build `ugrep.override { wrapWithFilterUtils = true; }` and observe a full recompilation.

### Expected behaviour

The original `ugrep` is substituted.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 26.05 (Yarara), 26.05.20260510.da5ad66`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/vp1i814m5cqfzh22bl76s1k9bc8iikkv-source`


### Notify maintainers

@numkem @MikaelFangel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/520067
