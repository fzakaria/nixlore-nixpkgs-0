From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: inkscape-extensions.applytransforms
Date: Fri, 23 Jan 2026 12:53:53 +0000
Message-ID: <483060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483060
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Attempt to build locally or with Hydra

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310587751

### Relevant log output
```console
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/mywafljda11097v82mg4hrnwzjbqsyk3-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: checkPhase
no Makefile or custom checkPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/wdnznh5j7pymsw5v6wqh65c9ycnr3nb2-inkscape-applytransforms-0.pre+unstable=2021-05-11
checking for references to /build/ in /nix/store/wdnznh5j7pymsw5v6wqh65c9ycnr3nb2-inkscape-applytransforms-0.pre+unstable=2021-05-11...
patching script interpreter paths in /nix/store/wdnznh5j7pymsw5v6wqh65c9ycnr3nb2-inkscape-applytransforms-0.pre+unstable=2021-05-11
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.8, pytest-8.4.2, pluggy-1.6.0
rootdir: /build/source
collected 0 items / 1 error                                                    

==================================== ERRORS ====================================
________________ ERROR collecting tests/test_applytransform.py _________________
tests/test_applytransform.py:8: in <module>
    from inkex.tester.inx import InxMixin
/nix/store/0bwwv09a2kxvznlpyvgi0kamknp0zv5c-python3.13-inkex-1.4.2/lib/python3.13/site-packages/inkex/tester/inx.py:183: in <module>
    INX_SCHEMAS = dict(_load_inx_schemas())
                  ^^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/0bwwv09a2kxvznlpyvgi0kamknp0zv5c-python3.13-inkex-1.4.2/lib/python3.13/site-packages/inkex/tester/inx.py:180: in _load_inx_schemas
    yield name, schema_class(schema_doc)
                ^^^^^^^^^^^^^^^^^^^^^^^^
src/lxml/schematron.pxi:81: in lxml.etree.Schematron.__init__
    ???
E   lxml.etree.SchematronError: lxml.etree was compiled without Schematron support.
=========================== short test summary info ============================
ERROR tests/test_applytransform.py - lxml.etree.SchematronError: lxml.etree was compiled without Schematron supp...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 0.21s ===============================

src: https://hydra.nixos.org/build/310587751/nixlog/2
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/k2qc4rkw61g6927q0wf040vssy7z51a1-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260118.77ef7a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/merikei/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/merikei/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/merikei/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/merikei/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/merikei/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/dhcdr1y1ddf6bply6g310p0xvlak7x8z-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8qngi4l8i4m5zc12r8gr5qchzckf81d9-lix-2.93.3/share`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/k2qc4rkw61g6927q0wf040vssy7z51a1-source`

### Notify maintainers

@jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483060
