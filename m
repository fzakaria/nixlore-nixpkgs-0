From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blivet-gui: fails to launch
Date: Fri, 20 Feb 2026 21:13:17 +0000
Message-ID: <492586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492586
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Blivet-gui fails to launch

### Steps to reproduce

Install blivet-gui and launch

### Expected behaviour

It should launch correctly instead.

### Screenshots

_No response_

### Relevant log output
```console
❯ blivet-gui 
Traceback (most recent call last):
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 230, in _check_technologies
    self._tech_info.check_fn(tech, mode)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
gi.repository.GLib.GError: g-bd-utils-module-error-quark: DBus service 'com.redhat.lvmdbus1' not available (3)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/9400g184dgs9bmr37j41gx6nr69wx12c-blivet-gui-2.6.0/bin/.blivet-gui-wrapped", line 39, in <module>
    from blivetgui.dialogs.message_dialogs import ErrorDialog
  File "/nix/store/9400g184dgs9bmr37j41gx6nr69wx12c-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/dialogs/message_dialogs.py", line 31, in <module>
    from .helpers import adjust_scrolled_size
  File "/nix/store/9400g184dgs9bmr37j41gx6nr69wx12c-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/dialogs/helpers.py", line 34, in <module>
    from blivet import devicefactory
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devicefactory.py", line 25, in <module>
    from .devices import BTRFSDevice, DiskDevice
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devices/__init__.py", line 24, in <module>
    from .storage import StorageDevice
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devices/storage.py", line 33, in <module>
    from ..formats import get_format, DeviceFormat
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/formats/__init__.py", line 746, in <module>
    from . import biosboot, disklabel, dmraid, fslib, fs, luks, lvmpv, mdraid, multipath, prepboot, swap, stratis
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/formats/lvmpv.py", line 36, in <module>
    from ..devicelibs import lvm
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devicelibs/lvm.py", line 159, in <module>
    @needs_config_refresh
     ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devicelibs/lvm.py", line 147, in needs_config_refresh
    if not availability.BLOCKDEV_LVM_PLUGIN.available:
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 96, in available
    return self.availability_errors == []
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 81, in availability_errors
    _errors = self._method.availability_errors(self)
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 247, in availability_errors
    tech_missing = self._check_technologies()
  File "/nix/store/rfhq00ady61bgxn9jwd958ah288wx8r1-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 232, in _check_technologies
    errors.append("%s: %s" % (tech.value_name, e.message))
                              ^^^^^^^^^^^^^^^
AttributeError: 'LVMTech' object has no attribute 'value_name'
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20260216.fa56d7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/a6y11wc5m2cfkbrkww5w39n0j9sirlsi-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/zw1ljqixfa5fdlzbh14mf6q2hi9g2p4i-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/a6y11wc5m2cfkbrkww5w39n0j9sirlsi-plasma-workspace-6.5.5/etc/xdg/nix/nix.conf:/nix/store/mfpvc87bhligczyhs57wh44bnwcz53qy-kglobalacceld-6.5.5/etc/xdg/nix/nix.conf:/nix/store/zw1ljqixfa5fdlzbh14mf6q2hi9g2p4i-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/02h40bs0qvrc86mbjnflc9jh9dsica8s-lix-2.93.3/share`
 - nixpkgs: `/nix/store/mkclb2h4khircsldp4ijyx3p8g6xpwqd-source`

### Notify maintainers

@CyberShadow

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492586
