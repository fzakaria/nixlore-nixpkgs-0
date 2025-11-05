From: "sebastian-zm" <sebastian-zm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql84: @FIND_PROC Empty so mysqld_safe is invalid
Date: Wed, 05 Nov 2025 13:05:17 +0000
Message-ID: <458812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458812
X-GitHub-Login: sebastian-zm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

mysqld_safe on lines 819-812 is in source:
``` bash
    if @FIND_PROC@
    then    # The pid contains a mysqld process
      log_error "A mysqld process already exists"
      exit 1
```

on my binary in path, however, it is:
```
    if 
    then    # The pid contains a mysqld process
      log_error "A mysqld process already exists"
      exit 1
```

note the empty if, which is not valid bash.

### Steps to reproduce

do:
nix-shell -p mysql84
head -n 812 $(which mysqld_safe) | tail -n 4

Then:
see the empty if statement that is illegal bash.

### Expected behaviour

The if clause exists

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gbcxxnc5wkgsgiccx7s8xwfiqvrblf4w-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@orivej @shyim

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [ ] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458812
