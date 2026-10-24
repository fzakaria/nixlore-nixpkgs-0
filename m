From: "johnmave126" <johnmave126@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/clevisLuksAskpass: failed to find systemd-reply-password due to mismatching systemd path
Date: Sat, 24 Oct 2026 10:13:56 +0000
Message-ID: <578259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578259
X-GitHub-Login: johnmave126
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When evaluating against 02c087f3fe673c9e317f206a627cb6b910336dbe, `clevisLuksAskpass` fails to perform unattended unlock using tpm+tang. Journal shows `systemd-reply-password` could not be found during unlock. It turns out to be mismatching systemd path when hydra built clevis vs `config.pkgs.systemd` during evaluation.

### Steps to reproduce

Against 02c087f3fe673c9e317f206a627cb6b910336dbe
```
$ nix eval --impure --expr '
let
  nixos = import <nixpkgs/nixos> {
    configuration = {
      boot.initrd.systemd.enable = true;
      boot.initrd.clevisLuksAskpass.enable = true;
    };
  };
  cfgSystemd = nixos.config.systemd.package.outPath;
  clevisSystemd = nixos.pkgs.systemd.outPath;
in {
  inherit cfgSystemd clevisSystemd;
  matches = cfgSystemd == clevisSystemd;
}
'
{ cfgSystemd = "/nix/store/kzfnrdcqz08ky2m2dvad2lwahlfb4c96-systemd-262"; clevisSystemd = "/nix/store/fmg6kh4sx6ljgwqnxccc5j7y1ps572j5-systemd-262"; matches = false; }
```
### Expected behaviour

`config.systemd.package.outPath` should be the same as `pkgs.systemd.outPath`, but it is different. So clevis script uses `pkgs.systemd.outPath` but `config.systemd.package.outPath` is put in initrd.

### Screenshots

_No response_

### Relevant log output
```console
$ journalctl -b -u clevix-luks-askpass
Oct 24 01:52:50 <redacted> clevis-luks-askpass[443]: Unable to unlock /dev/disk/by-partuuid/<redacted> with recovered passphrase
Oct 24 01:52:52 <redacted> clevis-luks-askpass[32451]: /nix/store/9mv2bc96k4apyxp9xfagal4yvbcz3vs1-clevis-22/libexec/.clevis-luks-askpass-wrapped: line 61: /nix/store/fmg6kh4sx6ljgwqnxccc5j7y1ps572j5-systemd-262/lib/systemd/systemd-reply-password: No such file or directory
```
### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@JulienMalka @camillemndn

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578259
