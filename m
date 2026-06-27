From: "Mxm40b" <Mxm40b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plover: Crashes on launch on aarch64-linux
Date: Sat, 27 Jun 2026 21:31:22 +0000
Message-ID: <536123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536123
X-GitHub-Login: Mxm40b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When attempting to launch plover on aarch64-linux (asahi), plover fails with the following error:
`RuntimeError: libshiboken: Please destroy the QApplication singleton before creating a new QApplication instance.`
This was on niri.

### Steps to reproduce

Run `plover`.

### Expected behaviour

Plover launches without crashing.

### Screenshots

_No response_

### Relevant log output
```console
Unexpected error: Traceback (most recent call last):
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/scripts/main.py", line 150, in main
    code = gui.main(config, controller)
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 125, in main
    app = Application(config, controller, use_qt_notifications)
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 61, in __init__
    config, controller, KeyboardEmulation()
                        ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/oslayer/linux/keyboardcontrol_uinput.py", line 56, in __init__
    self._ui = UInput(res)
               ~~~~~~^^^^^
  File "/nix/store/hdnh0j8acym2fni55k368gpwbxyn2ypc-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 152, in __init__
    self._verify()
    ~~~~~~~~~~~~^^
  File "/nix/store/hdnh0j8acym2fni55k368gpwbxyn2ypc-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 285, in _verify
    raise UInputError(msg.format(self.devnode))
evdev.uinput.UInputError: "/dev/uinput" cannot be opened for writing

2026-06-27 23:25:40,829 [MainThread] ERROR: Qt GUI error
Traceback (most recent call last):
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/scripts/main.py", line 150, in main
    code = gui.main(config, controller)
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 125, in main
    app = Application(config, controller, use_qt_notifications)
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 61, in __init__
    config, controller, KeyboardEmulation()
                        ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/oslayer/linux/keyboardcontrol_uinput.py", line 56, in __init__
    self._ui = UInput(res)
               ~~~~~~^^^^^
  File "/nix/store/hdnh0j8acym2fni55k368gpwbxyn2ypc-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 152, in __init__
    self._verify()
    ~~~~~~~~~~~~^^
  File "/nix/store/hdnh0j8acym2fni55k368gpwbxyn2ypc-python3.13-evdev-1.9.3/lib/python3.13/site-packages/evdev/uinput.py", line 285, in _verify
    raise UInputError(msg.format(self.devnode))
evdev.uinput.UInputError: "/dev/uinput" cannot be opened for writing

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/bin/.plover-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/scripts/main.py", line 170, in main
    gui.show_error("Unexpected error", traceback.format_exc())
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vnmw3k16x0xmncqpi3s78pc15hbvj2a0-python3.13-plover-5.3.0/lib/python3.13/site-packages/plover/gui_qt/main.py", line 90, in show_error
    app = QApplication([])
RuntimeError: libshiboken: Please destroy the QApplication singleton before creating a new QApplication instance.
```
### Additional context

_No response_

### System metadata
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.12, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`
```
### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536123
