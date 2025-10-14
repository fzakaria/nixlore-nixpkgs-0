From: "p-revo" <p-revo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation.incus: PATH for truenas_incus_ctl not defined
Date: Tue, 14 Oct 2025 09:31:38 +0000
Message-ID: <451914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451914
X-GitHub-Login: p-revo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Incus version > 6.16 introduced the [TrueNAS storage driver](https://linuxcontainers.org/incus/docs/main/reference/storage_truenas/).

For the driver to work, the [truenas_incus_ctl](https://github.com/truenas/truenas_incus_ctl) cmdline program and the openiscsi package must be installed on the host system. Where "openiscsi" is directly available in nixpkgs, the truenas_incus_ctl program is not.  

However, "truenas_incus_ctl" is a Go program and it is easy enough to install it on a NixOS system. For example with:

`{ pkgs, ... }
{
  nixpkgs.overlays = [
    (final: prev: {
      truenas-incus-ctl = pkgs.buildGoModule rec {
        pname = "truenas_incus_ctl";
        version = "0.7.4";
        src = pkgs.fetchFromGitHub {
          owner = "truenas";
          repo = "truenas_incus_ctl";
          rev = "v${version}";
          sha256 = "sha256-2AlLyU46I4gy7X4sdk/635Ru+8bcbELG1nvQKhDsQD8=";
        };
        vendorHash = "sha256-4mm28T6nWTe3UvwGJ1S7s09ZSRZjm6TGcTD13vazUa4=";
      };
    })
  ];
}`

The problem is that even when "truenas_incus_ctl" program is then made available on the system, the incus daemon will not recognize it (not in PATH).

### Steps to reproduce

Already the partial command: 
`incus storage create testpool truenas`

Results in the following error:
`Error: Required tool 'truenas_incus_ctl' is missing`

### Expected behaviour

Incus should recognize the truenas_incus_ctl installation PATH

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.51, NixOS, 25.05 (Warbler), 25.05.20251010.7e297dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/7wf5s8skd51jfiym9j6mahxdk6b4ka9b-source`




### Notify maintainers

@aanderse @adamcstephens @megheaiulian @mkg20001

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/451914
