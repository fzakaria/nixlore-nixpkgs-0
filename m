From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/v4l2-relayd: fix shellcheck warnings
Date: Tue, 15 Sep 2026 21:47:32 +0000
Message-ID: <563721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563721
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `systemd.enableStrictShellChecks = true` build issues
```
In /nix/store/f75xvz2dfwy5qkzyfarxqmxjynlsyazs-unit-script-v4l2-relayd-ipu7-post-stop/bin/v4l2-relayd-ipu7-post-stop line 8:
/nix/store/7lr36ba8i1i0znp3g9i1b7ks1chb6vxp-v4l2loopback-0.15.4-bin/bin/v4l2loopback-ctl delete $(cat $V4L2_DEVICE_FILE)
                                                                                                ^----------------------^ SC2046 (warning): Quote this to prevent word splitting.
                                                                                                      ^---------------^ SC2086 (info): Double quote to prevent globbing and word splitting.

Did you mean:
/nix/store/7lr36ba8i1i0znp3g9i1b7ks1chb6vxp-v4l2loopback-0.15.4-bin/bin/v4l2loopback-ctl delete $(cat "$V4L2_DEVICE_FILE")


In /nix/store/f75xvz2dfwy5qkzyfarxqmxjynlsyazs-unit-script-v4l2-relayd-ipu7-post-stop/bin/v4l2-relayd-ipu7-post-stop line 9:
rm -rf $(dirname $V4L2_DEVICE_FILE)
       ^--------------------------^ SC2046 (warning): Quote this to prevent word splitting.
                 ^---------------^ SC2086 (info): Double quote to prevent globbing and word splitting.

Did you mean:
rm -rf $(dirname "$V4L2_DEVICE_FILE")

For more information:
  https://www.shellcheck.net/wiki/SC2046 -- Quote this to prevent word splitt...
  https://www.shellcheck.net/wiki/SC2086 -- Double quote to prevent globbing ...
```
```
In /nix/store/23y40bvz7g2wharafyi0z5hkn3152ddd-unit-script-v4l2-relayd-ipu7-start/bin/v4l2-relayd-ipu7-start line 8:
exec /nix/store/5s4h18d8q5xmgrlra65zxwy89vjixdja-v4l2-relayd-0.1.5/bin/v4l2-relayd -i "icamerasrc" -o "appsrc name=appsrc caps=video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! videoconvert ! video/x-raw,format=YUY2 ! queue ! v4l2sink name=v4l2sink device=$(cat $V4L2_DEVICE_FILE)"
                                                                                                                                                                                                                                                                                   ^---------------^ SC2086 (info): Double quote to prevent globbing and word splitting.

Did you mean:
exec /nix/store/5s4h18d8q5xmgrlra65zxwy89vjixdja-v4l2-relayd-0.1.5/bin/v4l2-relayd -i "icamerasrc" -o "appsrc name=appsrc caps=video/x-raw,format=NV12,width=1280,height=720,framerate=30/1 ! videoconvert ! video/x-raw,format=YUY2 ! queue ! v4l2sink name=v4l2sink device=$(cat "$V4L2_DEVICE_FILE")"

For more information:
  https://www.shellcheck.net/wiki/SC2086 -- Double quote to prevent globbing ...
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563721
base-commit: d183d2d4b2341a98d3d10dc35043b91f31820020
