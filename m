From: "34j" <34j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: Changing `mediaLocation` later causes `Error: ENOENT: no such file or directory, open '...'`
Date: Sat, 14 Feb 2026 10:26:53 +0000
Message-ID: <490345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490345
X-GitHub-Login: 34j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug


Modifying `mediaLocation` later would cause

```shell
$ journalctl -u immich-server.service
 2月 14 19:06:48 hostname immich[21408]: [Nest] 21408  - 2026/02/14 19:06:48   ERROR [Microservices:StorageService] Failed to read (/var/lib/immich/encoded-video/.immich): Error: ENOENT: no such file or directory, open '/var/lib/immich/encoded-video/.immich'
```

I had to nuke postgres databases as propsed in https://discourse.nixos.org/t/failing-to-set-up-immich-according-to-the-wiki/57134/8, 
https://www.answeroverflow.com/m/1335903415464755232

```shell
$ # !! Be very careful, this will erase all your postgres databases
$ sudo rm -r /var/lib/postgresql
$ sudo nixos-rebuild switch
```


### Steps to reproduce

1. Login to Immich using browser
2. Modify `mediaLocation`
3. Run `nixos-rebuild switch`
4. Unable to connect to Immich using browser

### Expected behaviour

There should be at least a few more warnings in the description of the option.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/nyb412rmpdv4wx11vvs499mqggzzdv22-stdenv-linux
copying path '/nix/store/nyb412rmpdv4wx11vvs499mqggzzdv22-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.69, NixOS, 25.11 (Xantusia), 25.11.20260211.6c5e707`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/4fhk5khwgr49qkc8prm6vr8bjj3x23cs-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/490345
