From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.patool
Date: Thu, 09 Jul 2026 15:14:11 +0000
Message-ID: <540025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540025
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build `python314Packages.patool` on `nixpkgs/master`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336824795

### Relevant log output
```console
_________________________ TestMime.test_mime_file_bzip _________________________

args = (<tests.test_mime.TestMime testMethod=test_mime_file_bzip>,), kwargs = {}

    def newfunc(*args, **kwargs):
        if not testfunc(name):
            pytest.skip(f"{description} {name!r} is not available")
>       return func(*args, **kwargs)
               ^^^^^^^^^^^^^^^^^^^^^

tests/__init__.py:44: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/__init__.py:44: in newfunc
    return func(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^
tests/test_mime.py:198: in test_mime_file_bzip
    self.mime_test_file("t.tar.bz2.foo", "application/x-tar", "bzip2")
tests/test_mime.py:61: in mime_test_file
    self.mime_test(patoolib.mime.guess_mime_file, archive, mime, encoding, info)
tests/test_mime.py:40: in mime_test
    self.assertEqual(
E   AssertionError: 'application/x-bzip2' != 'application/x-tar'
E   - application/x-bzip2
E   ?               ^^^^^
E   + application/x-tar
E   ?               ^^^
E    : MIME type for archive `/build/source/tests/data/t.tar.bz2.foo' should be application/x-tar, but was application/x-bzip2. Info: application/x-bzip2
```
### Additional context

Reverting https://github.com/NixOS/nixpkgs/pull/530560 fixes the build, but I don't know why.

The output of `file patool/tests/data/t.tar.bz2 --brief --mime-type` is the same on `master`, `26.05`, `25.11`, and `25.05`: `application/x-bzip2`. `cpython`'s `mime.types` file from `mailcap` hasn't changed (I think).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260708.adcacd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mitchell/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mitchell/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/mitchell/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mitchell/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/5ydkic2dh9izkwc1css1ndn2svxhgwam-gnome-settings-daemon-50.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/v56i764simgl9b9fh0w79s0b7j3lxq3l-lix-2.95.2/share`
 - nixpkgs: `/nix/store/vp90xc5fxi18gq8a6kfasmfml8nbr6ib-sbdl0gy27cvv1n626g5ja1bav3yab2rb-source`

### Notify maintainers

`patool`: @marius851000

`file`: @doronbehar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540025
