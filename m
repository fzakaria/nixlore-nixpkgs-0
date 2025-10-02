From: "Valkryst" <Valkryst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displaycal: Python-related failure when starting calibration.
Date: Thu, 02 Oct 2025 15:07:11 +0000
Message-ID: <448007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448007
X-GitHub-Login: Valkryst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

DisplayCAL fails to run a calibration and instead outputs a Python-related error message.

### Steps to reproduce

1. Install `displaycal`.
2. Plug-in Spyder2 VIA USB.
3. Accept DisplayCAL's auto-installation of dependencies required to use the Spyder2.
4. Click "Calibrate & profile".

After the final step, a modal is displayed (see screenshot) with a Python-related error. The `.displaycal-wra` process also remains open in the background.

### Expected behaviour

DisplayCAL should proceed to run a calibration with the Spyder2.

### Screenshots

https://github.com/user-attachments/assets/a50a2d89-0399-425d-baf9-05861e85f67e

### Relevant log output
```console
Invalid format specifier '!r' for object of type 'str'

Traceback (most recent call last):
  File "/nix/store/9dk3mzk6xs6qqrq9kkcccp5945drb2gz-python3.12-wxpython-4.2.3/lib/python3.12/site-packages/wx/core.py", line 3425, in <lambda>
    lambda event: event.callable(*event.args, **event.kw) )
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/b7hdsvyg9cmmfaam9sm21jiymqsrcahk-displaycal-3.9.15/lib/python3.12/site-packages/DisplayCAL/display_cal.py", line 10292, in start_measureframe_subprocess
    f"sys.path.insert(0, {pydir:!r});"
                         ^^^^^^^^^^
ValueError: Invalid format specifier '!r' for object of type 'str'
```
### Additional context

I tried this both with Python 3.12 and 3.10 installed.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.05 (Warbler), 25.05.809980.e9b7f2ff62b3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/jsk2y4xc5p99a8zrlgs8v1x09rk9mmar-nixos-25.05/nixos`

### Notify maintainers

@toastal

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
GitHub: https://github.com/NixOS/nixpkgs/issues/448007
