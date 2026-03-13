From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gping: does not support ipv6 on nixos
Date: Fri, 13 Mar 2026 05:16:46 +0000
Message-ID: <499471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499471
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug


gping still tries to use ping6 that no longer exists in modern iputils (since 2015).   Some distros modify their iputils to mask the deprecation of ping6.  NixOS does not.

What do you think about including this [patch](https://github.com/orf/gping/pull/546) ?  

I have been using it my local config as I suggest in the 2nd comment of the upstream issue created here: https://github.com/orf/gping/issues/560


### Steps to reproduce

> nix run nixpkgs#gping -- 2620:fe::fe

Error: Error spawning ping: No such file or directory (os error 2)

Caused by:
    No such file or directory (os error 2)


### Expected behaviour

works

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix registry list
user   flake:nixpkgs path:/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source


### Notify maintainers


@cafkafk 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/499471
