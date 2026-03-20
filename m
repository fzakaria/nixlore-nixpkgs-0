From: "MatthewRBruce" <MatthewRBruce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tarantool: `TARANTOOL_VERSION` string cannot be parsed by Tarantool's `tt` cli version_tools
Date: Fri, 20 Mar 2026 21:06:10 +0000
Message-ID: <501765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501765
X-GitHub-Login: MatthewRBruce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The version string set here: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/ta/tarantool/package.nix#L67 is not compliant with the Regex that the `tt` cli uses to parse the tarantool version: https://github.com/tarantool/tt/blob/master/cli/version/version_tools.go#L76-L92

Could we drop the `.builtByNix` suffix off the version?

### Steps to reproduce

attempt to use `tt rocks list` against the nix installed version of tarantool.

### Expected behaviour

`tt rocks list` should not error on the version string.

### Screenshots

_No response_

### Relevant log output

```console
$ tt rocks list
   ⨯ failed to get tarantool version: failed to parse version "3.5.0.builtByNix": format is not valid
```

### Additional context

_No response_

### System metadata

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Tecnix 646253058, based on Determinate Nix 3.15.0) 3.15.0pre`
 - nixpkgs: `/nix/store/k8p0bj6s5j60i40crrg6nax8lgf76kl6-source`
```

### Notify maintainers

@dit7ya 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/501765
