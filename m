From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mill: mysterious `?` directory created in project root
Date: Mon, 02 Mar 2026 11:17:55 +0000
Message-ID: <495796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495796
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

With the latest `1.1.2` version of `mill`, it seems like all maven dependencies are downloaded to a mysterious directory named `?` in the project root (where `build.mill` is):

```console
$ mill --version
Mill Build Tool version 1.1.2
java.version: 21.0.10
java.vendor: N/A
java.home: /nix/store/2c52z0rvldik0rll2xz2ip5dl1c8f3pw-openjdk-21.0.10+7/lib/openjdk
file.encoding: UTF-8
os.name: Linux
os.version: 5.15.0-171-generic
os.arch: amd64
$ find \? | head -n10
?
?/.cache
?/.cache/coursier
?/.cache/coursier/v1
?/.cache/coursier/v1/https
?/.cache/coursier/v1/https/repo1.maven.org
?/.cache/coursier/v1/https/repo1.maven.org/maven2
?/.cache/coursier/v1/https/repo1.maven.org/maven2/io
?/.cache/coursier/v1/https/repo1.maven.org/maven2/io/github
?/.cache/coursier/v1/https/repo1.maven.org/maven2/io/github/alexarchambault
```

If I delete the directory, the next run of `mill` will download all maven deps again and the `?` directory will come back.

This seems like some kind of packaging issue where `$HOME` replacing failed -- I haven't digged too much into upstream though.  For now I can just add everything to gitignore, but this is really weird...

### Steps to reproduce

Create a blank directory and run `mill --version`.

### Expected behaviour

The coursier cache ends up in user home.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-171-generic, Ubuntu, 22.04.5 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
$ nix flake metadata
warning: Git tree '/local/home/pengxu/work-local/enzian-pio-nic' is dirty
Resolved URL:  git+file:///local/home/pengxu/work-local/enzian-pio-nic
Locked URL:    git+file:///local/home/pengxu/work-local/enzian-pio-nic
Description:   devShell for Lauberhorn
Path:          /nix/store/zv1b8jbldplxldqfglkwrya6yfki77w9-source
Revision:      7d98239d2e7d814e642f0dec061bd26289710e99-dirty
Last modified: 2026-01-30 19:25:36
Inputs:
├───flake-utils: github:numtide/flake-utils/11707dc2f618dd54ca8739b309ec4fc024de578b (2024-11-13 21:27:16)
│   └───systems: github:nix-systems/default/da67096a3b9bf56a91d16901293e51ba5b49a27e (2023-04-09 08:27:08)
├───mackerel: git+https://gitlab.inf.ethz.ch/project-opensockeye/mackerel2?ref=refs/heads/main&rev=8c744d3c0e202ae0b4dd70e60d1410217db0dfbb (2025-09-10 16:47:27)
│   ├───flake-utils follows input 'flake-utils'
│   └───nixpkgs follows input 'nixpkgs'
└───nixpkgs: github:NixOS/nixpkgs/ec853f54375a420e9b95cb7d4d807c57f986bf35 (2026-03-02 10:37:43)

```

### Notify maintainers

@ZenithalHourlyRate 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495796
