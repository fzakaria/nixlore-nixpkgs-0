From: "jajansen" <jajansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xone: 0.5.0 Fail to load firmware xone_dongle_02e6.bin
Date: Tue, 16 Dec 2025 11:52:59 +0000
Message-ID: <471331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471331
X-GitHub-Login: jajansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since the upgrade of xone to 0.5.0 the driver fails to load the firmware with dmsg log
`xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2`
...
`xone-dongle 1-5:1.0: xone_dongle_fw_load: request firmware failed: -2`




### Steps to reproduce

Set `hardware.xone.enable = true;'

Reboot

`sudo dmesg |grep xone`

### Expected behaviour

`kernel: usbcore: registered new interface driver xone-dongle`

### Screenshots

_No response_

### Relevant log output

```console
dec 16 09:37:12 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:12 mrwhite kernel: r8169 0000:0a:00.0 eno1: Link is Up - 1Gbps/Full - flow control off
dec 16 09:37:12 mrwhite kernel: NET: Registered PF_PACKET protocol family
dec 16 09:37:13 mrwhite kernel: input: Mouse passthrough as /devices/virtual/input/input34
dec 16 09:37:13 mrwhite kernel: input: Mouse passthrough (absolute) as /devices/virtual/input/input35
dec 16 09:37:13 mrwhite kernel: input: Keyboard passthrough as /devices/virtual/input/input36
dec 16 09:37:13 mrwhite kernel: input: Sunshine Nintendo (virtual) pad as /devices/virtual/input/input37
dec 16 09:37:13 mrwhite kernel: input: Sunshine X-Box One (virtual) pad as /devices/virtual/input/input38
dec 16 09:37:13 mrwhite kernel: Bluetooth: RFCOMM TTY layer initialized
dec 16 09:37:13 mrwhite kernel: Bluetooth: RFCOMM socket layer initialized
dec 16 09:37:13 mrwhite kernel: Bluetooth: RFCOMM ver 1.11
dec 16 09:37:15 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:18 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:18 mrwhite kernel: Initializing XFRM netlink socket
dec 16 09:37:19 mrwhite kernel: input: Mouse passthrough as /devices/virtual/input/input39
dec 16 09:37:19 mrwhite kernel: input: Mouse passthrough (absolute) as /devices/virtual/input/input40
dec 16 09:37:19 mrwhite kernel: input: Keyboard passthrough as /devices/virtual/input/input41
dec 16 09:37:19 mrwhite kernel: input: Sunshine Nintendo (virtual) pad as /devices/virtual/input/input42
dec 16 09:37:19 mrwhite kernel: input: Sunshine X-Box One (virtual) pad as /devices/virtual/input/input43
dec 16 09:37:20 mrwhite kernel: input: LogiOps Virtual Input as /devices/virtual/input/input44
dec 16 09:37:21 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:21 mrwhite kernel: logitech-hidpp-device 0003:046D:4082.000A: HID++ 4.5 device connected.
dec 16 09:37:24 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:27 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:30 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:33 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:36 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 09:37:39 mrwhite kernel: xone-dongle 1-5:1.0: Direct firmware load for xone_dongle_02e6.bin failed with error -2
dec 16 08:37:39 mrwhite systemd-journald[644]: Time jumped backwards, rotating.
dec 16 08:37:41 mrwhite kernel: xone-dongle 1-5:1.0: xone_dongle_fw_load: request firmware failed: -2
```

### Additional context

I managed to make it work by renaming  `xow_dongle_045e_02e6.bin` to `xone_dongle_02e6.bin` in a custom package xow_dongle_firmware. The bug seems to be caused by an upstream change of name see https://github.com/dlundqvist/xone/blob/e927febbedbf8d6f040ff081b0c6703738e7e8d2/install/firmware.sh#L46

```nix
{
  stdenvNoCC,
  lib,
  fetchurl,
  cabextract,
}:
stdenvNoCC.mkDerivation {
  pname = "xow_dongle-firmware";
  version = "0-unstable-2025-04-22";

  srcs = [
    (fetchurl {
      name = "xow_dongle.cab";
      url = "https://catalog.s.download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
      hash = "sha256-ZXNqhP9ANmRbj47GAr7ZGrY1MBnJyzIz3sq5/uwPbwQ=";
    })
    (fetchurl {
      name = "xow_dongle_045e_02e6.cab";
      url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2015/12/20810869_8ce2975a7fbaa06bcfb0d8762a6275a1cf7c1dd3.cab";
      hash = "sha256-5jiKJ6dXVpIN5zryRo461V16/vWavDoLUICU4JHRnwg=";
    })
  ];

  sourceRoot = ".";

  dontConfigure = true;
  dontBuild = true;

  nativeBuildInputs = [ cabextract ];

  unpackPhase = ''
    sources=($srcs)

    cabextract -F FW_ACC_00U.bin ''${sources[0]}
    mv FW_ACC_00U.bin xow_dongle.bin

    cabextract -F FW_ACC_00U.bin ''${sources[1]}
    mv FW_ACC_00U.bin xow_dongle_045e_02e6.bin
  '';

  installPhase = ''
    install -Dm644 xow_dongle.bin $out/lib/firmware/xow_dongle.bin
    install -Dm644 xow_dongle_045e_02e6.bin $out/lib/firmware/xone_dongle_02e6.bin
  '';

  meta = {
    description = "Xbox One wireless dongle firmware";
    homepage = "https://www.xbox.com/en-NZ/accessories/adapters/wireless-adapter-windows";
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [
      rhysmdnz
      fazzi
    ];
    platforms = lib.platforms.linux;
  };
}
``` 

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.61, NixOS, 26.05 (Yarara), 26.05.20251211.2fbfb1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/3x4zykgw2993df9a4l3dqcl7la79f4hf-source`

### Notify maintainers

@rhysmdnz @fxzzi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471331
