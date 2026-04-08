From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: input-remapper: GUI won't work with service unless $SHELL is set to use bash
Date: Wed, 08 Apr 2026 17:57:41 +0000
Message-ID: <508022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508022
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The input-remapper GUI (`input-remapper-gtk`) won't work with the service if $SHELL isn't set to bash, which means anyone not using bash can't run the GUI with the service normally.

### Steps to reproduce

1. Have $SHELL set to another shell than bash
2. Have the input-remapper service running
3. Run the GUI (from desktop entry or terminal)

### Expected behaviour

For the GUI to run with the service.

### Screenshots

_No response_

### Relevant log output
```console
$ input-remapper-gtk
/nix/store/vbxall9bb81824j4djqxzvjgwl0z2iaq-input-remapper-2.2.0/lib/python3.13/site-packages/inputremapper/configs/data.py:28: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
  import pkg_resources
input-remapper-gtk 2.2.0 refs/tags/2.2.0 https://github.com/sezanzeb/input-remapper
python-evdev 1.9.3
The value for the SHELL variable was not found in the /etc/shells file

This incident has been reported.
ERROR: Failed to pkexec the reader-service, code 32512
```
### Additional context

The only two ways I've found to found run it are:
1. they run it in the terminal with `SHELL=/run/current-system/sw/bin/bash input-remapper-gtk` (won't work with the desktop entry)
2. run `input-remapper-reader-service` in a terminal first (so can't use the service)

I suppose it's possible to add the $SHELL environment variable to the package with a wrapper but idk
Also github issue from input-remapper repo talking abt this: https://github.com/sezanzeb/input-remapper/issues/1268#issuecomment-4194412863

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - nixpkgs: `/nix/store/gay80fqbpm2wakbsyd4in44gx0cwx3h5-source`

### Notify maintainers

@LunNova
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
GitHub: https://github.com/NixOS/nixpkgs/issues/508022
