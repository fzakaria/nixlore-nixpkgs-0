From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Serigy: Namespace `Xdp` not available
Date: Sun, 14 Jun 2026 05:52:58 +0000
Message-ID: <531564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531564
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The package for [Serigy](https://github.com/CleoMenezesJr/Serigy/) does not expose the required `libportal` (`Xdp`) GI typelibs in `GI_TYPELIB_PATH`, causing the application to crash at startup.

### Steps to reproduce
```nix
nix-shell -p serigy --run serigy
```
### Expected behaviour

The application should start.

### Screenshots

_No response_

### Relevant log output
```console
(process:7774): Gdk-WARNING **: 11:37:30.465: Cannot get portal org.freedesktop.portal.Settings version: GDBus.Error:org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.Settings”
Traceback (most recent call last):
  File "/nix/store/dssqvf91qnjbdgm8i756vwcbqhw0pxmp-serigy-2.1.1/bin/.serigy-wrapped", line 32, in <module>
    from serigy import main
  File "/nix/store/dssqvf91qnjbdgm8i756vwcbqhw0pxmp-serigy-2.1.1/share/serigy/serigy/main.py", line 23, in <module>
    gi.require_versions({"Gtk": "4.0", "Adw": "1", "Xdp": "1.0"})
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gvv5gqpx1yk6frz47caf3a7wiya5qh3s-python3.13-pygobject-3.56.2/lib/python3.13/site-packages/gi/__init__.py", line 173, in require_versions
    require_version(module_name, module_version)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gvv5gqpx1yk6frz47caf3a7wiya5qh3s-python3.13-pygobject-3.56.2/lib/python3.13/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Xdp not available
```
### Additional context

Doing the following in `configuration.nix` resolves the issue for now:
```nix
environment.variables = {
  GI_TYPELIB_PATH = lib.mkForce "${pkgs.libportal}/lib/girepository-1.0:${pkgs.libportal-gtk4}/lib/girepository-1.0:GI_TYPELIB_PATH";
};
```
### System metadata

 - **System:** `"x86_64-linux"`
 - **Host OS:** `Linux 7.0.12-xanmod1, NixOS, 26.11 (Zokor), 26.11pre1014179.9ae611a455b9`
 - **Multi-User?:** `yes`
 - **Sandbox:** `yes`
 - **Version:** `nix-env (Nix) 2.34.7`
 - **Channels (Root):** `"nixos"`
 - **nixpkgs:** `/nix/store/6klqg5z73bif2jkwxxmnj7x37j9fbd8w-nixos/nixos`

### Notify maintainers

`meta.maintainers` is `[ ]`.

---

**Note for Maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/531564
