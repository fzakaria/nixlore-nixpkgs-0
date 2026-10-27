From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ipu7: update to support "media: i2c: cvs"
Date: Tue, 27 Oct 2026 20:47:02 +0000
Message-ID: <579785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579785
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ipu7 cameras no longer works, when using the linux kernel (>= 7.3), because there is another CVS layer now, and the old user-space library don't recognize it.

media: i2c: cvs: Add driver of Intel Computer Vision Sensing Controller(CVS)
https://github.com/torvalds/linux/commit/8e2b43d2c10b1b5f42805810c6854470d8774e60

### Before: incorrect sensor-address parsing (Linux 7.3.0)
```
[10-28 02:49:30.904] CamHAL[INF] CameraSensorsParser: resolveCsiPortAndI2CBus: I2CBus:S <=> CSI Port:0
[10-28 02:49:30.919] CamHAL[ERR] PlatformData: Failed to find DevName for cameraId: 0, get video node: ov08x40 S, devname: /dev/v4l-subdev1
[10-28 02:49:30.920] CamHAL[WAR] MediaControl: failed to setup Link ov08x40 S [-1:0] ==> Intel IPU7 CSI2 0 [129:0] enable.
[10-28 02:49:30.988] CamHAL[ERR] V4l2_video_node_cc: Start: Device node /dev/video1 IOCTL VIDIOC_STREAMON error: Broken pipe
[10-28 02:49:30.988] CamHAL[ERR] CameraDevice: Camera device starts failed.
```
**The HAL incorrectly extracted S from Intel CVS, then looked for the nonexistent sensor entity ov08x40 S.**

### After: correct sensor-address parsing (still Linux 7.3.0)
```
[10-28 04:00:02.529] CamHAL[INF] CameraParserInvoker: getAvailableSensors, Found IPU: IPU7
[10-28 04:00:02.529] CamHAL[INF] CameraSensorsParser: resolveCsiPortAndI2CBus: I2CBus:12-0010 <=> CSI Port:0
[10-28 04:00:02.530] CamHAL[INF] CameraParserInvoker: parseSensors, sensors/ov08x40-uf.json loaded!
[10-28 04:00:02.537] CamHAL[INF] AiqInitData: aiqb file name OV08X40_BBG802N3_LNL.aiqb
```
That address matches the kernel’s actual entities:
v4l-subdev4: Intel CVS
v4l-subdev5: ov08x40 12-0010

There is also an ABI mismatch issue, will cause machine hang during shutdown, my upstream PR:
https://github.com/intel/ipu7-drivers/pull/120, where describes the problem in detail.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579785
base-commit: 156d3ddbb443f8a72ba23dfb725f48f228098d02
