From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kalk: Orca gets installed and permanently turned on
Date: Tue, 18 Nov 2025 11:14:26 +0000
Message-ID: <462864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462864
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating my system to the latest commit on the unstable branch the orca screen reader was permanently active with no way to kill it.

after searching it had installed itself as a user systemd unit and was endlessly turning itself on.

This is all coming from Kalk, this has never occured previously and I was able to use kalk on KDE without having GNOME's accessibility features enabled.

### Steps to reproduce

use latest unstable
install kalk

### Expected behaviour

Orca should not be enabled at all

### Screenshots

_No response_

### Relevant log output

```console
nix path-info -r /run/current-system | grep orca
/nix/store/9b7374fvczqcssrc37cfk04b9zlap52v-orca-49.4.drv
/nix/store/1lnsrgvrgj8ckw4z5abcihha7abwjmgw-user-units.drv
/nix/store/qzgp4j7vijqxpi1m9s5xdjgbsnrws94p-system-path.drv
/nix/store/a1zbzw47agd1avy9xwmw3xnsg34whnrl-system-path.drv
/nix/store/szylabznlphbbvcdvq6dfx8jfqfjiwvh-user-units.drv
/nix/store/nlvhxgdmzxvi2nhng9c23bf35vcw571n-system-path.drv
/nix/store/0ccl5ahh0wv8igvmy2h1imrx4p4mxfsa-user-units.drv
(END)

nix-store -q --tree /run/current-system | grep -A10 orca
│ ├───/nix/store/ry43cb84lmpkbdi8c5kpw1bj84a2vc3b-orca-49.4
│ │ ├───/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66 [...]
│ │ ├───/nix/store/knb190fxibhkskgnrabrd0rs3xg55l8f-glib-2.86.1 [...]
│ │ ├───/nix/store/mbk05b8pnjrskdzccn8d5vlhic643z82-harfbuzz-12.1.0 [...]
│ │ ├───/nix/store/0fm6p8gpz61dns8g6s18wva6q3dhvsa9-pango-1.57.0 [...]
│ │ ├───/nix/store/fly29nz0gwiww48y76myy0mimv12wz5w-gcc-14.3.0-lib [...] 
--│ ├───/nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9 [...]
│ │ ├───/nix/store/0xagc3jmn7xrc1vismlwwn8rq5ckd8zl-python3.13-psutil-7.1.2 [...]
│ │ ├───/nix/store/1spc1z7rss8iw14wfps81nvx990d2rcb-xkbcomp-1.4.7 [...]
│ │ ├───/nix/store/1zpgrxi5nakqkdd2k2rwrm37kbhqmdz5-gsettings-desktop-schemas-49.0 [...]
│ │ ├───/nix/store/97q99cn40fwb2x15pm1q1sai2imrd779-gdk-pixbuf-2.44.3 [...]
│ │ └───/nix/store/ry43cb84lmpkbdi8c5kpw1bj84a2vc3b-orca-49.4 [...]
│ ├───/nix/store/s0r7lzsgc2aba9pxpjgnknipby32n4fi-kalk-25.08.3
│ │ ├───/nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66 [...]
│ │ ├───/nix/store/1wvnpvvca45n6pwc981w5if2afi9w7ha-cups-2.4.14-lib [...]
│ │ ├───/nix/store/2gcl8s7879s6pa9jyvvf2n3ak0f3wpfk-systemd-258.1 [...]
│ │ ├───/nix/store/4cbdimd83ip6ld8b1i451005ikyxi0hg-fontconfig-2.17.1-lib [...]
│ │ ├───/nix/store/fly29nz0gwiww48y76myy0mimv12wz5w-gcc-14.3.0-lib [...]
│ │ ├───/nix/store/knb190fxibhkskgnrabrd0rs3xg55l8f-glib-2.86.1 [...]
│ │ ├───/nix/store/lgrb82lslvxgcv01dvxxqx6cjc3l3qdy-libglvnd-1.7.0 [...]
│ │ ├───/nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0 [...]
│ │ ├───/nix/store/vshckl907q071w76lm8sm71391fiankf-qtsvg-6.10.0 [...]
```

### Additional context

Uninstalling kalk fixed this issue

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20251116.50a96ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/qjg5hnnkydk3mri5k6rydhj08x9s7xya-source`

### Notify maintainers

@K900 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462864
