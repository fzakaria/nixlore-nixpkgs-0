From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python312Packages.discid`
Date: Sat, 23 Aug 2025 08:57:37 +0000
Message-ID: <436129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436129
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Update to latest nixos-unstable-small
2. `nix build --print-build-logs .#python312Packages.discid`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
python3.12-discid> Sourcing python-remove-tests-dir-hook
python3.12-discid> Sourcing python-catch-conflicts-hook.sh
python3.12-discid> Sourcing python-remove-bin-bytecode-hook.sh
python3.12-discid> Sourcing setuptools-build-hook
python3.12-discid> Using setuptoolsBuildPhase
python3.12-discid> Sourcing pypa-install-hook
python3.12-discid> Using pypaInstallPhase
python3.12-discid> Sourcing python-imports-check-hook.sh
python3.12-discid> Using pythonImportsCheckPhase
python3.12-discid> Sourcing python-namespaces-hook
python3.12-discid> Sourcing python-catch-conflicts-hook.sh
python3.12-discid> Running phase: unpackPhase
python3.12-discid> unpacking source archive /nix/store/p2yqj5146z86v01lg45bsqbly1a7faid-discid-1.3.0.tar.gz
python3.12-discid> source root is discid-1.3.0
python3.12-discid> setting SOURCE_DATE_EPOCH to timestamp 1753533107 of file "discid-1.3.0/setup.cfg"
python3.12-discid> Running phase: patchPhase
python3.12-discid> substituteStream() in derivation python3.12-discid-1.3.0: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'discid/libdiscid.py')
python3.12-discid> Running phase: updateAutotoolsGnuConfigScriptsPhase
python3.12-discid> Running phase: configurePhase
python3.12-discid> no configure script, doing nothing
python3.12-discid> Running phase: buildPhase
python3.12-discid> Executing setuptoolsBuildPhase
python3.12-discid> setup.py build flags: ''
python3.12-discid> Traceback (most recent call last):
python3.12-discid>   File "/build/discid-1.3.0/nix_run_setup", line 8, in <module>
python3.12-discid>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
python3.12-discid>                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-discid>   File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/tokenize.py", line 457, in open
python3.12-discid>     buffer = _builtin_open(filename, 'rb')
python3.12-discid>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-discid> FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
```
### Additional context

This package is a dependency of `picard`

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.2, NixOS, 25.11 (Xantusia), 25.11.20250822.f68e7e7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/teapot/.config/nix/nix.conf:/home/teapot/.config/kdedefaults/nix/nix.conf:/nix/store/h7v2v40kqbwyp2dcf30pgx4byqlw71fa-plasma-workspace-6.4.4/etc/xdg/nix/nix.conf:/nix/store/llr1xgc0jxd51b1gynwwa7a31nsc50z3-kglobalacceld-6.4.4/etc/xdg/nix/nix.conf:/nix/store/wr467h6mhsalyq2niwgvbcggfx03xab2-baloo-6.17.0/etc/xdg/nix/nix.conf:/home/teapot/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/teapot/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/teapot/.nix-profile/etc/xdg/nix/nix.conf:/home/teapot/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/teapot/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/teapot/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/s7izz6akz2q6wilmbll41nrwnfrgfl68-lix-2.93.3/share`
 - nixpkgs: `not found`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436129
