From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnupg: agent broken regression from 25.05 to 25.11
Date: Fri, 28 Nov 2025 17:00:37 +0000
Message-ID: <465993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465993
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Beta (25.11)

### Describe the bug

My configuration contains:

```
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };
```

This doesn't work any more in NixOS 25.11.

### Steps to reproduce

When updating from 25.05 with a very recent flake.lock to 25.11 (beta) the gnupg agent stops working.

It doesn't make a difference if the configuration contains `programs.ssh.startAgent = false;` or not.

### Expected behaviour

gnupg ssh agent works in 25.11 (beta) like it did in 25.05

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I didn't have time to do any additional testing as of now. I don't know if it works with unstable.

### System metadata

```
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 25.11 (Xantusia), 25.11.20251126.2fecba9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/lnikp51ffqsg336rhdph941jiyrf9bfz-source`
```


### Notify maintainers

@fpletz @stigtsp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465993
