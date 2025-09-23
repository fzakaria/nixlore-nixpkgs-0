From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: container: won't start
Date: Tue, 23 Sep 2025 22:05:09 +0000
Message-ID: <445648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445648
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`container` (0.4.1) won't start on macOS 26:

```
$ container system start
Verifying apiserver is running...
```

This hangs indefinitely. I tried to uninstall and start over, despite never having been able to start it in the first place, but this also hangs:

```
$ uninstall-container.sh -d
`container` is still running. Please ensure the service is stopped by running `container system stop`
```

(Which of course is wrong, as `container` is not running.)

Anyway, let's try:

```
$ container system stop
2025-09-23T23:01:46+0100 info com.apple.container.cli: stopTimeoutSeconds=5 [container] stopping containers
```

This also hangs forever.

FYI, it seems like Homebrew has similar problems: 

https://github.com/Homebrew/homebrew-core/pull/243473

### Steps to reproduce

See above.

### Expected behaviour

`container` should successfully start and stop

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/6s51m4zifs7gi1v7yqhsmgj45k5nvna2-source`


### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@NixOS/darwin-core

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
GitHub: https://github.com/NixOS/nixpkgs/issues/445648
