From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/udev: absolute paths in comments cause build failure
Date: Wed, 08 Oct 2025 15:18:14 +0000
Message-ID: <449966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449966
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The sanity checking enforced on udev rules is a bit overzealous. The derivation fails to build when a file mentions `/bin/foo`, even if that mention is only inside a comment.

### Steps to reproduce

1. Set
```
services.udev.extraRules = ''
  # Comment mentioning /bin/foo
'';
```
2. Rebuild

### Expected behaviour

The system should build despite the comment

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/wpaw6bs2c65xf9wirysi23g1zqfyilbi-udev-rules.drv' failed with exit code 1;
       last 19 log lines:
       > Adding rules for package /nix/store/pw1mhi8mlrlp6xbcq4hrznq22mhr8ira-ipv6-privacy-extensions.rules
       > Copying /nix/store/pw1mhi8mlrlp6xbcq4hrznq22mhr8ira-ipv6-privacy-extensions.rules/etc/udev/rules.d/98-ipv6-privacy-extensions.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/98-ipv6-privs
       > Adding rules for package /nix/store/vipbn69wqsdsiddzk7wjfr4r5m94f854-ipv6-privacy-extensions.rules
       > Copying /nix/store/vipbn69wqsdsiddzk7wjfr4r5m94f854-ipv6-privacy-extensions.rules/etc/udev/rules.d/99-ipv6-privacy-extensions.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/99-ipv6-privs
       > Adding rules for package /nix/store/sm4b1vl7578rl2yiss62acs7ls7qinad-lvm2-2.03.31
       > Copying /nix/store/sm4b1vl7578rl2yiss62acs7ls7qinad-lvm2-2.03.31/lib/udev/rules.d/10-dm.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/10-dm.rules
       > Copying /nix/store/sm4b1vl7578rl2yiss62acs7ls7qinad-lvm2-2.03.31/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/11-dm-lvm.rules
       > Copying /nix/store/sm4b1vl7578rl2yiss62acs7ls7qinad-lvm2-2.03.31/lib/udev/rules.d/13-dm-disk.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/13-dm-disk.rules
       > Copying /nix/store/sm4b1vl7578rl2yiss62acs7ls7qinad-lvm2-2.03.31/lib/udev/rules.d/69-dm-lvm.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/69-dm-lvm.rules
       > Copying /nix/store/sm4b1vl7578rl2yiss62acs7ls7qinad-lvm2-2.03.31/lib/udev/rules.d/95-dm-notify.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/95-dm-notify.rules
       > Adding rules for package /nix/store/77z9fh96318kyjmmidi558hyyssv00s8-bcache-tools-1.0.8
       > Copying /nix/store/77z9fh96318kyjmmidi558hyyssv00s8-bcache-tools-1.0.8/lib/udev/rules.d/69-bcache.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/69-bcache.rules
       > Adding rules for package /nix/store/6gxaf0416iivj8ii97rv79y5cfwn5g4x-extra-udev-rules
       > Copying /nix/store/6gxaf0416iivj8ii97rv79y5cfwn5g4x-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/99-local.rules
       > Adding rules for package /nix/store/vg08c6y162mrg3z15d741f197vm38yz2-extra-hwdb-file
       > Checking that all programs called by relative paths in udev rules exist in /nix/store/if9z6wmzmb07j63c02mvfkhn1mw1w5p4-systemd-257.5/lib/udev... OK
       > Checking that all programs called by absolute paths in udev rules exist... OK
       > Consider fixing the following udev rules:
       > /nix/store/ln7lwj6c1abyd7nn04pf609rk8ll0cc5-udev-rules/99-local.rules (originally from /nix/store/6gxaf0416iivj8ii97rv79y5cfwn5g4x-extra-udev-rules/etc/udev/rules.d/99-local.rules) contains references t.
       For full logs, run:
         nix log /nix/store/wpaw6bs2c65xf9wirysi23g1zqfyilbi-udev-rules.drv
error: 1 dependencies of derivation '/nix/store/p8wkmmmd1g6d78dk1sdwil9pgh2khgq0-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rjn6qf4qblc8za4640xcqgdb5sd7diz2-nixos-system-nixos-25.05pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k8l1gk7il5k2p8zy9i3bm8qvdrb5i5f2-nixos-vm.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.20250625.7284e2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/rf07lvgmjakj2mnwbd99n2bdd76sjvps-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/449966
