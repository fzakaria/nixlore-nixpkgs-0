From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.tbs: Failed to build with nixos-26.11
Date: Thu, 10 Dec 2026 15:41:17 +0000
Message-ID: <600381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600381
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210154117.gukFzV4NgMhg8v55jpqcZJnHWF0EBJlVkbX_NjeGevE@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When update from 26.05 to 26.11, the system failed to build.
It turned out it is caused by `linuxPackages.tbs`, probably due to the change of kmod aggregator between [26.05](https://github.com/NixOS/nixpkgs/blob/1a679097240bd2402722c2ee3340320ee9b770c5/pkgs/os-specific/linux/kmod/aggregator.nix#L14-L38) and [26.11](https://github.com/NixOS/nixpkgs/blob/cdd3c7e3bcc89101090ede78cb12ac3ce5c54ebe/pkgs/os-specific/linux/kmod/aggregator.nix#L19-L50).

### Steps to reproduce

1. set this in `configuration.nix`:
```nix
# tbs only support kernel up to 6.15, and the latest working kernel in nixpkgs meet this criteria is 6.12
{
  boot.extraModulePackages = [ pkgs.linuxKernel.packages.linux_6_12.tbs ];
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_6_12;
}
```
2. Update flake inputs `nixpkgs` to follow 26.11 branch
3. `nixos-rebuild switch`
4. error message of `nix log /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-linux-6.12.120-modules.drv`:
```
created 16 symlinks in user environment
kernel version is 6.12.120
cat: updates/extra/media/tuners/qm1d1b0004.ko.cer: No such file or directory
cat: updates/extra/media/usb/em28xx/em28xx-alsa.ko.cer: No such file or directory
cat: updates/extra/media/i2c/mt9v011.ko.cer: No such file or directory
cat: updates/extra/media/v4l2-core/v4l2-h264.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/gspca_sq930x.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/gspca_cpia1.ko.cer: No such file or directory
cat: updates/extra/media/i2c/og01a1b.ko.cer: No such file or directory
cat: updates/extra/media/radio/radio-keene.ko.cer: No such file or directory
cat: updates/extra/media/i2c/mt9t112.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/or51211.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/stv0367.ko.cer: No such file or directory
cat: updates/extra/media/pci/saa7134/saa7134.ko.cer: No such file or directory
cat: updates/extra/media/i2c/tvp514x.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb-v2/dvb-usb-mxl111sf.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/horus3a.ko.cer: No such file or directory
cat: updates/extra/media/i2c/saa7127.ko.cer: No such file or directory
cat: updates/extra/media/radio/radio-maxiradio.ko.cer: No such file or directory
cat: updates/extra/media/pci/saa716x/saa716x_core.ko.cer: No such file or directory
cat: updates/extra/media/i2c/ths8200.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-tbs5881.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-dtt200u.ko.cer: No such file or directory
cat: updates/extra/media/i2c/hi846.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/cx24117.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/stv06xx/gspca_stv06xx.ko.cer: No such file or directory
cat: updates/extra/media/pci/tw68/tw68.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/si2165.ko.cer: No such file or directory
cat: updates/extra/media/tuners/r820t.ko.cer: No such file or directory
cat: updates/extra/media/pci/cx88/cx8800.ko.cer: No such file or directory
cat: updates/extra/media/platform/cadence/cdns-csi2tx.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/lnbh29.ko.cer: No such file or directory
cat: updates/extra/media/i2c/saa7185.ko.cer: No such file or directory
cat: updates/extra/media/i2c/tda1997x.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb-v2/dvb-usb-az6007.ko.cer: No such file or directory
cat: updates/extra/media/platform/ti/vpe/ti-vpdma.ko.cer: No such file or directory
cat: updates/extra/media/i2c/cs3308.ko.cer: No such file or directory
cat: updates/extra/media/pci/cx25821/cx25821-alsa.ko.cer: No such file or directory
cat: updates/extra/media/pci/cx88/cx88xx.ko.cer: No such file or directory
cat: updates/extra/media/radio/wl128x/fm_drv.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/stv0288.ko.cer: No such file or directory
cat: updates/extra/media/pci/tw686x/tw686x.ko.cer: No such file or directory
cat: updates/extra/media/i2c/tw9906.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-nova-t-usb2.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-tbsqbox.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/sp887x.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/atbm8830.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/gspca_zc3xx.ko.cer: No such file or directory
cat: updates/extra/media/i2c/ov08d10.ko.cer: No such file or directory
cat: updates/extra/media/tuners/mt2266.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-dibusb-mc-common.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/avl6882.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/stid135/stid135.ko.cer: No such file or directory
cat: updates/extra/media/i2c/tea6415c.ko.cer: No such file or directory
cat: updates/extra/media/usb/s2255/s2255drv.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/cx24110.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/gspca_pac7302.ko.cer: No such file or directory
cat: updates/extra/media/i2c/rj54n1cb0c.ko.cer: No such file or directory
cat: updates/extra/media/i2c/st-mipid02.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/dib7000m.ko.cer: No such file or directory
cat: updates/extra/media/radio/si470x/radio-si470x-common.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-vp7045.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/tbs_priv.ko.cer: No such file or directory
cat: updates/extra/media/pci/cx23885/cx23885.ko.cer: No such file or directory
cat: updates/extra/media/usb/gspca/gspca_spca1528.ko.cer: No such file or directory
cat: updates/extra/media/dvb-frontends/ascot2e.ko.cer: No such file or directory
cat: updates/extra/media/tuners/fc2580.ko.cer: No such file or directory
cat: updates/extra/media/pci/mantis/mantis_core.ko.cer: No such file or directory
cat: updates/extra/media/i2c/ov01a10.ko.cer: No such file or directory
cat: updates/extra/media/tuners/fc0013.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-dibusb-mc.ko.cer: No such file or directory
cat: updates/extra/media/usb/dvb-usb/dvb-usb-digitv.ko.cer: No such file or directory
cat: updates/extra/media/radio/radio-si476x.ko.cer: No such file or directory
cat: updates/extra/media/i2c/hi847.ko.cer: No such file or directory
cat: updates/extra/media/pci/mantis/hopper.ko.cer: No such file or directory
```

### Minimal reproducer

```nix

```

### Expected behaviour

nixos-rebuild switch success

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.119, NixOS, 26.05 (Yarara), 26.05.20261129.9aa1957`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`

### Notify maintainers

@ck3d 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600381
