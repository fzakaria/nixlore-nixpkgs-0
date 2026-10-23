From: "MysteryBirb" <MysteryBirb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tauon: fails to launch on x86_64-linux "Namespace Pango not available"
Date: Fri, 23 Oct 2026 00:43:23 +0000
Message-ID: <577587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577587
X-GitHub-Login: MysteryBirb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Hello!
I'm not very new to NixOS but this recent issue confuses me,

every time since my last rebuild at approximately 2026-10-20 tauon won't start and it gives me an error that references pango.

I have tried adding `pango` to my `systemPackages` and as a python package but nothing changed and I'm not very familiar with the nix language to fix the source myself.

### Steps to reproduce

I added tauon to the list of my `systemPackages` and launched it via the terminal without any flags

### Minimal reproducer
```nix

```
### Expected behaviour

Tauon should launch without crashing after ~1s

### Screenshots

_No response_

### Relevant log output
```console
Traceback (most recent call last):
  File "/nix/store/9lc97hb0fca0pj9gcqqlqr3xp4v57rj0-tauon-13.0.0/bin/.tauon-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/9lc97hb0fca0pj9gcqqlqr3xp4v57rj0-tauon-13.0.0/lib/python3.14/site-packages/tauon/__main__.py", line 210, in main
    from tauon.t_modules.t_main import main as t_main
  File "/nix/store/9lc97hb0fca0pj9gcqqlqr3xp4v57rj0-tauon-13.0.0/lib/python3.14/site-packages/tauon/t_modules/t_main.py", line 111, in <module>
    from tauon.t_modules import t_topchart  # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9lc97hb0fca0pj9gcqqlqr3xp4v57rj0-tauon-13.0.0/lib/python3.14/site-packages/tauon/t_modules/t_topchart.py", line 28, in <module>
    gi.require_version("Pango", "1.0")
    ~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
  File "/nix/store/g3p555rqb5ki1938186fv0b7c7h066dx-python3.14-pygobject-3.56.3/lib/python3.14/site-packages/gi/__init__.py", line 150, in require_version
    raise ValueError(f"Namespace {namespace} not available")
ValueError: Namespace Pango not available
<sys>:0: ResourceWarning: unclosed file <_io.TextIOWrapper name='/home/Zoe/.local/share/TauonMusicBox/program.pid' mode='w' encoding='UTF-8'>
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@jansol
@alfarelcynthesis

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577587
