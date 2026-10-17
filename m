From: "nPrevail" <nPrevail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: solaar
Date: Sat, 17 Oct 2026 22:00:06 +0000
Message-ID: <575418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575418
X-GitHub-Login: nPrevail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Solaar won't build

### Steps to reproduce

Have Solaar in your config file.

Run `sudo nixos-rebuild switch`

Error will pop up in konsole

### Minimal reproducer
```nix

```
### Expected behaviour

Package won't build

### Screenshots

_No response_

### Relevant log output
```console
============================= test session starts ==============================
platform linux -- Python 3.13.15, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: mock-3.15.1, cov-nixpkgs-stub-1.0.0, xvfb-3.1.1
collected 660 items                                                            

tests/hid_parser/test_data.py ..                                         [  0%]
tests/hidapi/test_hidapi.py .                                            [  0%]
tests/logitech_receiver/test_base.py ................................    [  5%]
tests/logitech_receiver/test_base_usb.py ...                             [  5%]
tests/logitech_receiver/test_common.py ................................  [ 10%]
tests/logitech_receiver/test_desktop_notifications.py ..F                [ 11%]
tests/logitech_receiver/test_device.py ................................. [ 16%]
....                                                                     [ 16%]
tests/logitech_receiver/test_diversion.py ..........                     [ 18%]
tests/logitech_receiver/test_hidpp10.py ................................ [ 23%]
...................                                                      [ 25%]
tests/logitech_receiver/test_hidpp20_complex.py ........................ [ 29%]
........................................................................ [ 40%]
......                                                                   [ 41%]
tests/logitech_receiver/test_hidpp20_simple.py ......................... [ 45%]
...............................................                          [ 52%]
tests/logitech_receiver/test_notifications.py .......................... [ 56%]
........................................                                 [ 62%]
tests/logitech_receiver/test_receiver.py ............................... [ 66%]
.......                                                                  [ 68%]
tests/logitech_receiver/test_setting_templates.py ...................... [ 71%]
........................................................................ [ 82%]
...................................................                      [ 90%]
tests/logitech_receiver/test_settings_validator.py ...........           [ 91%]
tests/solaar/test_gtk.py ...                                             [ 92%]
tests/solaar/ui/test_about_dialog.py ..                                  [ 92%]
tests/solaar/ui/test_common.py ...                                       [ 92%]
tests/solaar/ui/test_desktop_notifications.py ...F                       [ 93%]
tests/solaar/ui/test_i18n.py s                                           [ 93%]
tests/solaar/ui/test_pair_window.py .................................... [ 99%]
....                                                                     [ 99%]
tests/solaar/ui/test_probe.py .                                          [ 99%]
tests/test_keysyms/test_keysymdef.py .                                   [100%]

=================================== FAILURES ===================================
__________________________________ test_show ___________________________________

    def test_show():
        dev = MockDevice()
        reason = "unknown"
        result = desktop_notifications.show(dev, reason)
>       assert result is not None if desktop_notifications.available else result is None
E       assert False

tests/logitech_receiver/test_desktop_notifications.py:29: AssertionError
------------------------------ Captured log call -------------------------------
ERROR    logitech_receiver.desktop_notifications:desktop_notifications.py:91 showing <Notify.Notification object at 0x7ffff552d180 (NotifyNotification at 0x5555563844c0)>
Traceback (most recent call last):
  File "/nix/store/bybm2j4fnkc0lz2w0mxvm8rqjck47dyg-solaar-1.1.19/lib/python3.13/site-packages/logitech_receiver/desktop_notifications.py", line 89, in show
    return n.show()
           ~~~~~~^^
gi.repository.GLib.GError: g-file-error-quark: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/pgc3a4xwls7lklxmhvdgrb0zh5yjnhxs-glib-2.88.3/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/pgc3a4xwls7lklxmhvdgrb0zh5yjnhxs-glib-2.88.3/var/lib/dbus/machine-id”: No such file or directory (4)
__________________________________ test_show ___________________________________

    def test_show():
        dev = MockDevice()
        reason = "unknown"
        available = desktop_notifications.init()
    
        result = desktop_notifications.show(dev, reason)
        if available:
>           assert result is not None
E           assert None is not None

tests/solaar/ui/test_desktop_notifications.py:37: AssertionError
------------------------------ Captured log call -------------------------------
WARNING  solaar.ui.icons:icons.py:50 failed to detect icons
ERROR    solaar.ui.desktop_notifications:desktop_notifications.py:127 showing <Notify.Notification object at 0x7ffff5793280 (NotifyNotification at 0x5555564fda50)>
Traceback (most recent call last):
  File "/nix/store/bybm2j4fnkc0lz2w0mxvm8rqjck47dyg-solaar-1.1.19/lib/python3.13/site-packages/solaar/ui/desktop_notifications.py", line 125, in show
    return n.show()
           ~~~~~~^^
gi.repository.GLib.GError: g-file-error-quark: Cannot spawn a message bus without a machine-id: Unable to load /nix/store/pgc3a4xwls7lklxmhvdgrb0zh5yjnhxs-glib-2.88.3/var/lib/dbus/machine-id or /etc/machine-id: Failed to open file “/nix/store/pgc3a4xwls7lklxmhvdgrb0zh5yjnhxs-glib-2.88.3/var/lib/dbus/machine-id”: No such file or directory (4)
=============================== warnings summary ===============================
../../nix/store/f2cncqa42w5hcf89xmpwnbya60gqxnw5-python3.13-pygobject-3.56.3/lib/python3.13/site-packages/gi/overrides/__init__.py:159
  /nix/store/f2cncqa42w5hcf89xmpwnbya60gqxnw5-python3.13-pygobject-3.56.3/lib/python3.13/site-packages/gi/overrides/__init__.py:159: PyGIDeprecationWarning: GLib.unix_signal_add_full is deprecated; use GLibUnix.signal_add_full instead
    value = getattr(proxy, attr)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/logitech_receiver/test_desktop_notifications.py::test_show - assert False
FAILED tests/solaar/ui/test_desktop_notifications.py::test_show - assert None is not None
============= 2 failed, 657 passed, 1 skipped, 1 warning in 2.27s ==============
error: Cannot build '/nix/store/9vfgcn596h42k7kj66p8gql8n3m8afcq-solaar-1.1.19.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bybm2j4fnkc0lz2w0mxvm8rqjck47dyg-solaar-1.1.19
         /nix/store/bzdccyy15wzgqh9dr05d5l73cxffnl1x-solaar-1.1.19-dist
         /nix/store/fsz4ksaj4rhkzw36a0rdwx94cnkngm6p-solaar-1.1.19-udev
error: Cannot build '/nix/store/25hk7g2swlz374qaa92q23hjvxdk8v04-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3gbbahgjbfxh7yzmni38k7bw6cdrd3b8-system-path
error: Cannot build '/nix/store/f92mgda3waf1g00202ji421aqgpbciff-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/91ahmxpdli1fny5fbi9r72m8kgq5ciqc-system-path
error: Cannot build '/nix/store/imhjvnbnqm4m30cnqc69pq3975pz0z8n-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d20xi9rxr9yaax1nw71k7z1gfkbpkhq8-system-path
error: Cannot build '/nix/store/lmxjnzpflw3kd3q7f6ik4d0n1l3h7wky-nixos-system-nixos-26.05.11985.26f4107e47e3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/d0q91xbnk4vkaqf6m288sy2s7pi25sz4-nixos-system-nixos-26.05.11985.26f4107e47e3
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 100.
```
### Additional context

_No response_

### System metadata

 system: `"x86_64-linux"`
 - host os: `Linux 7.2.9, NixOS, 26.05 (Yarara), 26.05.11985.26f4107e47e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos-26.05, unstable"`
 - nixpkgs: `/nix/store/77dysp5fl6b4mfnbh7h553fyiv8k5irg-nixos-26.05/nixos`

### Notify maintainers

@spinus
@ysndr
@oxalica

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575418
