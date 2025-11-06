From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: withSysupdate does not build systemd-pull, so systemd-sysupdate fails
Date: Thu, 06 Nov 2025 03:49:57 +0000
Message-ID: <459020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459020
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

`systemd.override { withSysupdate = true; }` does not build `systemd-pull`, so `systemd-sysupdate` fails with a confusing error.  Using `systemd.override { withSysupdate = true; withImportd = true; }` does build `systemd-pull` but should not be necessary.

### Steps to reproduce

1. Use this as a dependency in an OS image build.
   ```nix
   pkgsMusl.callPackage ({ systemd }:
    systemd.override {
       withSysupdate = true;
     }
   })
   ```
2. Install all files and directories built by the above derivation to `/usr` in the generated image.
3. Run `/usr/lib/systemd/systemd-sysupdate`.
4. Get a confusing error because `systemd-pull` never got built, so `/usr/lib/systemd/systemd-pull` doesn’t exist and `systemd-sysupdate` can’t fetch the image.

### Expected behaviour

Resulting derivation builds `systemd-sysupdate` *and* its dependency `systemd-pull`

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8-1.qubes.fc37.x86_64, Arch Linux, noversion, rolling`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.2`
 - nixpkgs: `/nix/store/pni4w2lmc1rv52fgcpn8a453fp9g0zvl-nixos-25.05-25.05/nixos-25.05`

This is the value from the system I am using to _build_, _not_ the nixpkgs version used at runtime.  That is <https://github.com/NixOS/nixpkgs/archive/08dacfca559e1d7da38f3cf05f1f45ee9bfd213c.tar.gz>.

### Notify maintainers

@flokli @ElvishJerricco @LordGrimmauld @aanderse @arianvp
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
GitHub: https://github.com/NixOS/nixpkgs/issues/459020
