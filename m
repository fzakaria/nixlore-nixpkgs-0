From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OVMF (AAVMF): broken on nixos-unstable?
Date: Fri, 30 Jan 2026 02:45:46 +0000
Message-ID: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

AAVMF seems rather broken. I cannot get any valid scenario to work with it on `nixos-unstable`.


### Steps to reproduce

EDIT: I've updated this script with a bit of a manual bisect, going off revs of OVMF derivation changes (obviously doesn't bisect through all of the dep drvs, etc)

I have a repro script that shows it working as expected with `nixos-25.11` and failing on `nixos-unstable`:

```bash
#!/usr/bin/env bash
set -x
set -euo pipefail

flakeref="github:nixos/nixpkgs/nixos-unstable" # NOTHING AFTER "UEFI firmware (version  built at 00:00:00 on Jan  1 1980)"
flakeref="github:nixos/nixpkgs/nixos-25.11" # tries to PXE boot...
flakeref="github:nixos/nixpkgs/0e74d2b64cdba83a5ffecc423c39d85f8c2036a1" # busted
flakeref="github:nixos/nixpkgs/45788a75f5dbf0f449f6168b2fd647d49135e841" # busted
# flakeref="github:nixos/nixpkgs/d41f19d0a8017b17cc4d527938bcf94a3e0b0a81" # tries to PXE boot...

nix build "${flakeref}#legacyPackages.aarch64-linux.OVMFFull.fd" --print-out-paths
rm -f ./AAVMF*
cp ./result-fd/FV/AAVMF_CODE.fd ./AAVMF_CODE.fd
cp ./result-fd/FV/AAVMF_VARS.fd ./AAVMF_VARS.fd
chmod +w ./AAVMF_VARS.fd

args=(
  -smp cores=8
  -m 8G
  -serial mon:stdio
  -drive "if=pflash,format=raw,unit=0,file=./AAVMF_CODE.fd,readonly=on"
  -drive "if=pflash,format=raw,unit=1,file=./AAVMF_VARS.fd"
  -nographic
  -machine "type=virt,gic-version=max"
  -cpu max
)

flakeref="github:nixos/nixpkgs/nixos-unstable"
# flakeref="github:nixos/nixpkgs/nixos-25.11"

nix shell "${flakeref}#legacyPackages.aarch64-darwin.qemu" -c \
  qemu-system-aarch64 "${args[@]}"
```

### Expected behaviour

It would work like on stable...

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.2) 2.33.1`
 - nixpkgs: `/nix/store/19n52d86cl95nj8jp5rgrh36sl762fba-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/485220
