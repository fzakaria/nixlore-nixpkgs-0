From: "therealchfkch" <therealchfkch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.12-3.12.13-doc
Date: Thu, 12 Mar 2026 07:05:20 +0000
Message-ID: <499166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499166
X-GitHub-Login: therealchfkch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I am not exactly sure where the derivation is coming from. But since i guess a lot of programs use python and python docs i think it could be several cases which lead to `python3.12-3.12.13-doc` being included.
If you have any hint of how i can inspect it, please let me know. I think `nix why-depends` can only list a link between two derivations, but i only know the source of the failure.

Hydra status cannot be obtained, because i am getting 500 errors due to a timeout.
When i only ask hydra for python-3.12 packages, the referenced package is not listed.

I excuse for not providing more helpful information, but since i am a beginner, please be easy and help me improve.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/4d8xwzc4ryi4vhkb36v373n99sg4564j-python3.12-3.12.13-doc.drv' failed with exit code 2;
       last 25 log lines:
       >         ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                              node, match_titles)
       >                              ^^^^^^^^^^^^^^^^^^^
       >       File "/nix/store/wclff5xz35zva867bawvv0nqyiysr1dk-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 215, in run
       >         results = StateMachineWS.run(self, input_lines, input_offset)
       >       File "/nix/store/wclff5xz35zva867bawvv0nqyiysr1dk-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 234, in run
       >         context, next_state, result = self.check_line(
       >                                       ~~~~~~~~~~~~~~~^
       >             context, state, transitions)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >       File "/nix/store/wclff5xz35zva867bawvv0nqyiysr1dk-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 446, in check_line
       >         return method(match, context, next_state)
       >       File "/nix/store/wclff5xz35zva867bawvv0nqyiysr1dk-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1409, in enumerator
       >         format, sequence, text, ordinal = self.parse_enumerator(match)
       >                                           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^
       >       File "/nix/store/wclff5xz35zva867bawvv0nqyiysr1dk-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1494, in parse_enumerator
       >         ordinal = int(self.enum.converters[sequence](text))
       >     TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
       >
       >
       > The full traceback has been saved in:
       > /build/sphinx-err-1hah0p8e.log
       >
       > To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
       > Please also report this if it was a user error, so that a better error message can be provided next time.
       For full logs, run 'nix log /nix/store/4d8xwzc4ryi4vhkb36v373n99sg4564j-python3.12-3.12.13-doc.drv'.
error: 1 dependencies of derivation '/nix/store/py7hd3fabjp46hdkd7bs0mn4c52z4nrd-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rhwm6zqlisyz0i36cfnb8wdqklfd6xl9-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fl5kq5ada7s8vlc1k961wfgd9mnbac8x-etc-pam-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6kflp7720cdmqmg9f3apdpgdgfz0z2g0-set-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mx2kh00l548cqcg0arrm8b3s2w8hpzbw-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b196d6cq0smbiddkzr1p28bclmsldy8j-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d5icph3iwyj7cmgy1jk7z17491dcrg9g-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3cqfnns9gvharkx6ys1wqwxwh0xb0nh1-nixos-system-nixos-26.05.20260308.9dcb002.drv' failed to build
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251221.a653104`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/roman/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/roman/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/roman/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/roman/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/roman/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/w7x0993gjpy31k5v5xklnqmd8q0br8h0-lix-2.93.3/share`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.11"`
 - nixpkgs: `/nix/store/1ny7brxnqbx6xilj7mjdlinzpb5a1s3i-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/499166
