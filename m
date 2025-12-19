From: "PileOfOxides" <PileOfOxides@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gsocket: gsocket.conf not found
Date: Fri, 19 Dec 2025 17:59:41 +0000
Message-ID: <472466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472466
X-GitHub-Login: PileOfOxides
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

gsocket can't find the gsocket.conf.
gsocket.conf is in the nix store, but gsocket does not search that path

### Steps to reproduce

1. Run strace -e openat gsocket
2. Observe:
```
openat(AT_FDCWD, "/etc/gsocket.conf", O_RDONLY) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/current-system/sw/bin/../etc/gsocket.conf", O_RDONLY) = -1
gsocket: gsocket.conf not found.
```

### Expected behaviour

gsocket finds gsocket.conf in the nix store

### Screenshots

_No response_

### Relevant log output

```console
$ nix eval --raw nixpkgs#gsocket
/nix/store/1w84shp1l8dyrkzyanwrnhh3vw9gcdwy-gsocket-1.4.43

$ ls /nix/store/1w84shp1l8dyrkzyanwrnhh3vw9gcdwy-gsocket-1.4.43/etc/
gsocket.conf
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.59, NixOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/q11anqda63l48a3bmr1knibyqdz39gbr-nixpkgs/nixpkgs`

### Notify maintainers

@msm-code 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/472466
