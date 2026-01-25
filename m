From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gdb on darwin
Date: Sun, 25 Jan 2026 06:26:41 +0000
Message-ID: <483562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483562
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Steps to reproduce

build gdb

gdb is a dependency of vscode-extension-ms-vscode-cpptools-1.28.3 on my system

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319904434

### Relevant log output
```console
CC       cpu-s390.lo
  CC       cpu-sh.lo
  CC       cpu-score.lo
  CC       cpu-sparc.lo
  CC       cpu-spu.lo
  CC       cpu-tic30.lo
  CC       cpu-tic4x.lo
../../bfd/cpu-tic4x.c:37:23: error: non-overlapping comparisons always evaluate to false [-Werror,-Wtautological-overlap-compare]
   37 |   if (string[1] < '0' && string[1] > '9')
      |       ~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
  CC       cpu-tic54x.lo
1 error generated.
  CC       cpu-tic6x.lo
make[4]: *** [Makefile:1758: cpu-tic4x.lo] Error 1
make[4]: *** Waiting for unfinished jobs....
  CC       cpu-tilegx.lo
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/user/.config/nix/nix.conf:/Users/user/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/98457fs34arnx4davas2zcsnb5lzcjsp-lix-2.93.3/share`
 - nixpkgs: `/nix/store/0fss98zylksrdnrqsws3ml39y5lwzvxj-source`

### Notify maintainers

@nbp @globin @lsix

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483562
