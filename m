From: "pcressant" <pcressant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Title: orca: missing brlapi Python bindings in runtime environment : no braille support
Date: Mon, 20 Apr 2026 17:06:42 +0000
Message-ID: <511798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511798
X-GitHub-Login: pcressant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

On NixOS, Orca has no braille output because it cannot import the `brlapi` Python module at runtime.
Upstream Orca expects BrlAPI support to be available if:
```bash
python -c "import brlapi"
```
However, with the exact Python interpreter used by the Orca wrapper, this import fails:
```bash
/nix/store/...-python3-3.13.12/bin/python3 -c 'import brlapi'
```
Result:
```text
ModuleNotFoundError: No module named 'brlapi'
```
As a consequence, Orca does not enable braille support at all.

## Impact

This issue completely breaks braille accessibility in Orca on NixOS.
Even though BRLTTY is installed and functional, Orca cannot access it via BrlAPI, so:
* no braille display output
* no braille input
* Orca behaves as if no braille support is available

This is a critical accessibility regression.

## Evidence

### 1. Orca wrapper Python environment

The Orca wrapper injects a dedicated Python interpreter into `PATH`:
```text
/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3
```
Testing this interpreter:
```bash
/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3 -c 'import brlapi'
```
Fails with:
```text
ModuleNotFoundError: No module named 'brlapi'
```
Its `sys.path`:
```text
/nix/store/...-python3-3.13.12/lib/python313.zip
/nix/store/...-python3-3.13.12/lib/python3.13
/nix/store/...-python3-3.13.12/lib/python3.13/lib-dynload
/nix/store/...-python3-3.13.12/lib/python3.13/site-packages
```
→ No reference to BRLTTY Python bindings.

---

### 2. BRLTTY Python bindings are present in the Nix store
```text
/nix/store/gpr0dy2ia0x2b0h46qy85njrnd7vz2vq-brltty-6.8/lib/python3.13/site-packages/brlapi.cpython-313-x86_64-linux-gnu.so
```
So the module **exists and is correctly built**.

---

### 3. Manual test proves bindings work

If the BRLTTY `site-packages` directory is added to `PYTHONPATH`, import works immediately:
```bash
PYTHONPATH=/nix/store/gpr0dy2ia0x2b0h46qy85njrnd7vz2vq-brltty-6.8/lib/python3.13/site-packages \
/nix/store/qwb5ygz9k8gs5ql9bpxbrsrv12r1icgm-python3-3.13.12/bin/python3 -c 'import brlapi; print(brlapi)'
```
Output:
```text
<module 'brlapi' from '/nix/store/.../brlapi.cpython-313-x86_64-linux-gnu.so'>
```
This proves:

* the module is valid
* Python ABI matches
* the issue is purely environment propagation

---

## Root cause (likely)

The Orca wrapper:

* adds `brltty` binaries to `PATH`
* but does **not propagate the BRLTTY Python bindings** into the Python runtime environment

No `PYTHONPATH` or equivalent mechanism exposes:
```text
...-brltty-6.8/lib/python3.13/site-packages
```
to the Python interpreter used by Orca.

---

## Expected behavior

When BRLTTY is installed, Orca should be able to import `brlapi` and enable braille support automatically.

---

## Actual behavior

* `brlapi` module is present in the store
* but invisible to Orca's Python runtime
* resulting in **no braille support at all**

---

## Possible fixes

One of:

* propagate BRLTTY Python bindings into Orca’s Python environment
* add proper dependency between Orca and Python brlapi bindings
* inject correct `PYTHONPATH` in wrapper
* or provide a dedicated `python3Packages.brlapi` and depend on it

---

## Environment

* NixOS: [version 25.11]
* Orca: 49.5
* BRLTTY: 6.8
* Python: 3.13.12
* Desktop: [GNOME / Wayland .]

---

## Notes

Upstream Orca explicitly documents `python -c "import brlapi"` as the expected check for BrlAPI availability.
In the current NixOS packaging, this check fails even though the module is present, making braille support unusable.

### Steps to reproduce

just enable theese options in nixos.cfg :
  services.desktopManager.gnome.enable = true;
   services.gnome.at-spi2-core.enable = true;
   services.brltty.enable = true;
   environment.systemPackages = with pkgs; [
    orca
    gedit
    gnome-terminal
    espeak-ng
    speechd
  ];

### Expected behaviour

Braille with brltty must work when starting Orca.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.9418.c7f47036d3df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/nq2kprkhs57f9fn31rwmkwmssrr941z9-nixos-25.11/nixos`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/511798
