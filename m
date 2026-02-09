From: "Sean1708" <Sean1708@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia: CairoMakie can't be successfully installed with nix-packaged julia on linux.
Date: Mon, 09 Feb 2026 15:09:36 +0000
Message-ID: <488756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488756
X-GitHub-Login: Sean1708
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to install CairoMakie using a nix-packaged julia it always fails to precompile. This happens regardless of _how_ you try to install (e.g. `withPackages` vs with `Pkg`). It also happens with both flakes and trad nix.

Interestingly when using flakes, plain Makie also fails to install and neither that nor CairoMakie give any specific error information (just a generic "failed to precompile" message). That might indicate it's a separate issue, but it's not clear.

Also it works fine on mac and on linux if julia is installed without nix. One thing worth noting is that I don't have access to any actual linux boxes, so when I say linux I mean linux on docker. However, I've also reproduced this on GitLab CI, so it's not an aarch64 specific issue.

### Steps to reproduce

Easiest way is

```sh
nix-shell -p 'julia.withPackages ["CairoMakie"]'
```

and the output from that command [is attached here](https://github.com/user-attachments/files/25185475/log.txt).

However the issue can also be reproduced by installing nix-packaged julia (declaratively or interactively)  and then trying to install CairoMakie interactively and by using flakes instead of trad nix ([flake.nix](https://github.com/user-attachments/files/25186481/flake.nix.txt), [flake.lock](https://github.com/user-attachments/files/25186491/flake.lock.txt), and [log.txt](https://github.com/user-attachments/files/25186501/log.txt)).

Can also be reproduced with the `julia-bin` packge.

### Expected behaviour

CairoMakie installs successfully.

### Screenshots

_No response_

### Relevant log output

```console
Attached above.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.7-200.fc41.aarch64`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/qlvj3hhq8gl8cr62ryc906lbkmgsr0gl-source`

This is just one of the systems I've reproduced this on though (this was the NixOS/nix docker container).

### Notify maintainers

@NickCao @joshniemela @thomasjm @taranarmo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488756
