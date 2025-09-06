From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python-escpos: cannot access printer via libusb
Date: Sat, 06 Sep 2025 08:46:28 +0000
Message-ID: <440624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440624
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am unable to use a 5890k thermal printer on NixOS as [described here.](https://arnon.dk/printing-to-a-pos-5890k-thermal-printer-from-a-raspberry-pi/) via libusb.

I'm unsure if something has changed in the way libusb is packaged?

### Steps to reproduce

1. Connect printer and power it on
2. Verify the printer exists, it should show up as `Bus 003 Device 096: ID 0416:5011 Winbond Electronics Corp. Virtual Com Port`
3. Set up the configuration
```yaml
printer:
        type: Usb
        idVendor: 0x416
        idProduct: 0x5011
        in_ep: 0x81
        out_ep: 0x03
        profile: POS-5890
```
4. The `python-escpos` command cannot access the USB device, crashing immediately with the log output below.

### Expected behaviour

libusb and python-escpos work

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/q9n209wdqcp32j1rlw5y5csmsyf8iz7b-python3.13-python-escpos-3.1/bin/.python-escpos-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/q9n209wdqcp32j1rlw5y5csmsyf8iz7b-python3.13-python-escpos-3.1/lib/python3.13/site-packages/escpos/cli.py", line 605, in main
    target_command = command_arguments.pop("func")
KeyError: 'func'
Exception ignored in: <function Escpos.__del__ at 0x7f8542bd22a0>
Traceback (most recent call last):
  File "/nix/store/q9n209wdqcp32j1rlw5y5csmsyf8iz7b-python3.13-python-escpos-3.1/lib/python3.13/site-packages/escpos/escpos.py", line 134, in __del__
  File "/nix/store/q9n209wdqcp32j1rlw5y5csmsyf8iz7b-python3.13-python-escpos-3.1/lib/python3.13/site-packages/escpos/printer/usb.py", line 44, in wrapper
RuntimeError: Printing with USB connection requires a usb library tobe installed. Please refer to the documentation onwhat to install and install the dependencies for USB.
```
### Additional context

- Running with sudo changes nothing.
- I have also tried running the command in a `nix shell` with `uv` and `libusb0`
- The hardware seems to be fine on my end, as I can load the `usblp` kernel module and use the device file that shows up. Python-escpos should, however, be able to access the device directly with libusb.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.4, NixOS, 25.11 (Xantusia), 25.11.20250903.c6a788f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/b0vlbbvnq40yca0r0dx39092inxzlp5i-source`

### Notify maintainers

@TomaSajt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440624
