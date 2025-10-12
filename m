From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chez: unconditional runtime crash on Darwin architectures
Date: Sun, 12 Oct 2025 01:49:14 +0000
Message-ID: <451203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451203
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running Chez scheme as of https://github.com/NixOS/nixpkgs/pull/444854 results in an immediate runtime exception on Darwin machines (both `x86_64` and `aarch64`). I was able to confirm the breaking change by running Chez successfully as of commit `a3af2428d21f9bd313d75cf4b7f3a84d998cce0e`.

### Steps to reproduce

Check out a version of Nixpkgs newer than commit `2e5b70b2fdb83bb3e4fdf788e67de431a17a6363` and run the `chez` package on a Darwin machine.

### Expected behaviour

`chez` should launch its REPL.

### Screenshots

_No response_

### Relevant log output

```console
cannot find compatible scheme.boot in search path
  "%x:%x/../lib/csv%v/%m:%x/../../boot/%m"
zsh: abort      nix run .#chez
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(matt): `"stable-22.11-darwin"`
 - channels(root): `"nixpkgs-23.05pre442137.37b97ae3dd7"`
 - nixpkgs: `/Users/matt/staging/nixpkgs`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@thoughtpolice @RossSmyth

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451203
