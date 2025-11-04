From: "mhkarimi1383" <mhkarimi1383@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: woeusb-ng: not starting
Date: Tue, 04 Nov 2025 16:55:54 +0000
Message-ID: <458524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458524
X-GitHub-Login: mhkarimi1383
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Getting error while trying to use woeusb-ng due to some path issues

### Steps to reproduce

1. nix-shell -p noeusb-ng.all -p ntfs3g -p ntfsprogs

### Expected behaviour

Start normally

### Screenshots

_No response_

### Relevant log output
```console
$ sudo woeusbgui
Traceback (most recent call last):
  File "/nix/store/bhqm265jhm2amnyvx0f3gglxdw3z5pzb-woeusb-ng-0.2.12/bin/..woeusbgui-wrapped-wrapped", line 34, in <module>
    import WoeUSB.gui
  File "/nix/store/bhqm265jhm2amnyvx0f3gglxdw3z5pzb-woeusb-ng-0.2.12/lib/python3.13/site-packages/WoeUSB/gui.py", line 17, in <module>
    app = wx.App()
  File "/nix/store/6ncxdiy82mq3d2bhxx75wchfx5n6b1zp-python3.13-wxpython-4.2.3/lib/python3.13/site-packages/wx/core.py", line 2189, in __init__
    raise SystemExit(msg)
SystemExit: Unable to access the X Display, is $DISPLAY set properly?

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/bhqm265jhm2amnyvx0f3gglxdw3z5pzb-woeusb-ng-0.2.12/bin/..woeusbgui-wrapped-wrapped", line 39, in <module>
    WoeUSB.utils.update_policy_to_allow_for_running_gui_as_root(__file__)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/bhqm265jhm2amnyvx0f3gglxdw3z5pzb-woeusb-ng-0.2.12/lib/python3.13/site-packages/WoeUSB/utils.py", line 385, in update_policy_to_allow_for_running_gui_as_root
    with open("/nix/store/bhqm265jhm2amnyvx0f3gglxdw3z5pzb-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy", "w") as file:
         ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/bhqm265jhm2amnyvx0f3gglxdw3z5pzb-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy'

$ sudo woeusb ./Persepolis/Compressed/windows11.iso /dev/sda --device
[Errno 30] Read-only file system: '/media/woeusb_target_1762179955_103164/autorun.inf'
```
### Additional context

The first error I think is the problem with the package but second one could be from woeusb project itself

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.12, NixOS, 25.11 (Xantusia), 25.11.20251020.bc67cbb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/fnhg8x3zv2xsc4h8mkxg56aa66kh8wps-source`

### Notify maintainers

@Stunkymonkey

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
GitHub: https://github.com/NixOS/nixpkgs/issues/458524
