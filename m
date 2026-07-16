From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/documentation: mandb fails to create index cache due to missing file
Date: Thu, 16 Jul 2026 15:46:11 +0000
Message-ID: <542629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542629
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

I [just tried to enable `documentation.man.cache.enable`](https://gitlab.com/engmark/root/-/jobs/15382248120), but the index cache won't build.

### Steps to reproduce

1. Check out [this branch](https://gitlab.com/engmark/root/-/merge_requests/1317).
2. Run `nix run .#build`.

### Expected behaviour

It should build successfully.

### Screenshots

_No response_

### Relevant log output

```console
❯ nix --extra-experimental-features 'nix-command flakes' build --print-out-paths --print-build-logs '.#nixosConfigurations."ci-full".config.system.build.toplevel' 
warning: Git tree '/home/victor/my projects/root' is dirty
fontconfig-etc> structuredAttrs is enabled
fontconfig-etc> created 1 symlinks in user environment
udev-rules> Adding rules for package /nix/store/kin93bn0ss9c9kxmgc898dwckj9vml71-mutter-50.1
udev-rules> Copying /nix/store/kin93bn0ss9c9kxmgc898dwckj9vml71-mutter-50.1/lib/udev/rules.d/61-mutter.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/61-mutter.rules
udev-rules> Adding rules for package /nix/store/x9ifyy9s6ap0f5lwy66z8nhyvbajd3da-ipv6-privacy-extensions.rules
udev-rules> Copying /nix/store/x9ifyy9s6ap0f5lwy66z8nhyvbajd3da-ipv6-privacy-extensions.rules/etc/udev/rules.d/98-ipv6-privacy-extensions.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/98-ipv6-privacy-extensions.rules
udev-rules> Adding rules for package /nix/store/vwq7s7xj2rp75gp11xhn5ha8xplphhxq-ipv6-privacy-extensions.rules
udev-rules> Copying /nix/store/vwq7s7xj2rp75gp11xhn5ha8xplphhxq-ipv6-privacy-extensions.rules/etc/udev/rules.d/99-ipv6-privacy-extensions.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/99-ipv6-privacy-extensions.rules
udev-rules> Adding rules for package /nix/store/q83h4nq1ina1a00s01agwsygdy9vac3g-lvm2-2.03.39
udev-rules> Copying /nix/store/q83h4nq1ina1a00s01agwsygdy9vac3g-lvm2-2.03.39/lib/udev/rules.d/10-dm.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/10-dm.rules
udev-rules> Copying /nix/store/q83h4nq1ina1a00s01agwsygdy9vac3g-lvm2-2.03.39/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/11-dm-lvm.rules
udev-rules> Copying /nix/store/q83h4nq1ina1a00s01agwsygdy9vac3g-lvm2-2.03.39/lib/udev/rules.d/13-dm-disk.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/13-dm-disk.rules
udev-rules> Copying /nix/store/q83h4nq1ina1a00s01agwsygdy9vac3g-lvm2-2.03.39/lib/udev/rules.d/69-dm-lvm.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/69-dm-lvm.rules
udev-rules> Copying /nix/store/q83h4nq1ina1a00s01agwsygdy9vac3g-lvm2-2.03.39/lib/udev/rules.d/95-dm-notify.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/95-dm-notify.rules
udev-rules> Adding rules for package /nix/store/xci5rszazbdgpvmi52jfm1s02wvjajvr-bcache-tools-1.1
udev-rules> Copying /nix/store/xci5rszazbdgpvmi52jfm1s02wvjajvr-bcache-tools-1.1/lib/udev/rules.d/69-bcache.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/69-bcache.rules
udev-rules> Adding rules for package /nix/store/sf957ddjfag1m85hh6l7dz9rb766hl5l-colord-1.4.8
udev-rules> Copying /nix/store/sf957ddjfag1m85hh6l7dz9rb766hl5l-colord-1.4.8/lib/udev/rules.d/69-cd-sensors.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/69-cd-sensors.rules
udev-rules> Copying /nix/store/sf957ddjfag1m85hh6l7dz9rb766hl5l-colord-1.4.8/lib/udev/rules.d/95-cd-devices.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/95-cd-devices.rules
udev-rules> Adding rules for package /nix/store/fv1gpsi8w6f7hkba3q7w9f2g8hijb0wk-cups-pdf-to-pdf-0-unstable-2021-12-22-wrapped
udev-rules> Adding rules for package /nix/store/kyxncb76yhh4jg4sl3kfbqk5s8zysz9n-networkmanager-1.56.0
udev-rules> Copying /nix/store/kyxncb76yhh4jg4sl3kfbqk5s8zysz9n-networkmanager-1.56.0/lib/udev/rules.d/84-nm-drivers.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/84-nm-drivers.rules
udev-rules> Copying /nix/store/kyxncb76yhh4jg4sl3kfbqk5s8zysz9n-networkmanager-1.56.0/lib/udev/rules.d/85-nm-unmanaged.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/85-nm-unmanaged.rules
udev-rules> Copying /nix/store/kyxncb76yhh4jg4sl3kfbqk5s8zysz9n-networkmanager-1.56.0/lib/udev/rules.d/90-nm-thunderbolt.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/90-nm-thunderbolt.rules
udev-rules> Adding rules for package /nix/store/hfl05la40bahswmwic84xdzc168n6jcs-modemmanager-1.24.2
udev-rules> Copying /nix/store/hfl05la40bahswmwic84xdzc168n6jcs-modemmanager-1.24.2/lib/udev/rules.d/77-mm-broadmobi-port-types.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/77-mm-broadmobi-port-types.rules
udev-rules> Copying /nix/store/hfl05la40bahswmwic84xdzc168n6jcs-modemmanager-1.24.2/lib/udev/rules.d/77-mm-cellient.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/77-mm-cellient.rules
udev-rules> Copying /nix/store/hfl05la40bahswmwic84xdzc168n6jcs-modemmanager-1.24.2/lib/udev/rules.d/77-mm-cinterion-port-types.rules to /nix/store/j6rpgpw1am0xkgr2cxbv2j9mhspi7v03-udev-rules/77-mm-cinterion-port-types.rules
error: builder for '/nix/store/jq0zsws5kc3c1n411kn8mbcm293nawhd-man-cache.drv' failed to produce output path for output 'out' at "/nix/store/jq0zsws5kc3c1n411kn8mbcm293nawhd-man-cache.drv.chroot/root/nix/store/z41f010nfzakmihzmgc4aac8y877bi1j-man-cache"
error: Cannot build '/nix/store/20cvzslz1z16bp8ndbbh7gpzkqq6k0bm-etc-man_db.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6hkpby3fkdydqdc5n5rla62h40ci3igr-etc-man_db.conf
error: Cannot build '/nix/store/fx1a8yn69rgzn1rf3bznpbwk11rb1li1-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xw781vgwrnn053x5036965xvg8x0mh95-etc
error: Cannot build '/nix/store/y7d4l3yf9kgrms6f3yxc5193cbkawjj6-nixos-system-nixos-26.11.20260606.a799d3e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8xymr85123lhd0m3a3diiwb1a7gmrnnz-nixos-system-nixos-26.11.20260606.a799d3e
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260714.18b9261`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/klbzxibpzfh6qqvn78axh0373zl4kkrh-source`

### Notify maintainers

@nbp @roberth 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542629
