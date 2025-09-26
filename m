From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: METEOR-GIT: panic - runtime error when executing 'meteor'
Date: Fri, 26 Sep 2025 14:23:50 +0000
Message-ID: <446362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446362
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating to the latest meteor-git (0.29.0), executing the 'meteor' command results in the following error:

```
❯ meteor
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x2 addr=0x0 pc=0x1045586c0]

goroutine 1 [running]:
main.loadConfig({0x1046e8a40?, 0x1049b2bf0?})
        github.com/stefanlogue/meteor/config.go:119 +0x6e0
main.main()
        github.com/stefanlogue/meteor/main.go:99 +0x130
```

I am able to successfully execute 'meteor -h', 'meteor -v', just not able to execute the main executable.

NOTE: Executing 'meteor -v' just results in the following:

```
❯ meteor -v
meteor version dev
```


### Steps to reproduce

Update to latest meteor-git package from Unstable and attempt to execute 'meteor'

### Expected behaviour

I should have a working 'meteor' executable

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
❯ nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
these 2 paths will be fetched (0.01 MiB download, 0.10 MiB unpacked):
  /nix/store/3j563al2i894fvmf4g4h97xg3hnrhw02-DarwinTools-1
  /nix/store/q3nq30aj57gr1l1167qhcy8pcbjwb7v8-nix-info
copying path '/nix/store/3j563al2i894fvmf4g4h97xg3hnrhw02-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/q3nq30aj57gr1l1167qhcy8pcbjwb7v8-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.0.0, macOS 26.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/lqh77v3g5x9ais0wxagnibrw3sjw2019-source`
```


### Notify maintainers

@nebunebu 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446362
