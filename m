From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ark-pixel-font
Date: Sat, 28 Feb 2026 17:00:26 +0000
Message-ID: <495257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495257
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

```
$ nix build nixpkgs#ark-pixel-font
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322995623

### Relevant log output

```console
error: Cannot build '/nix/store/md89y3vh5jsgwjpkh5dq3dyyhkkdybkg-python3.12-character-encoding-utils-0.0.12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/122m1141adi1j37yvdy5v51x8j6yijwy-python3.12-character-encoding-utils-0.0.12
         /nix/store/1ackcd70rlpzkwc2v4r3q8s4mi6y6a2k-python3.12-character-encoding-utils-0.0.12-dist
       Last 25 log lines:
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing pytest-check-hook
       > Using pytestCheckPhase
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/zg9wcz1fhh9pknwv2syk260bzf5nlsa3-character_encoding_utils-0.0.12.tar.gz
       > source root is character_encoding_utils-0.0.12
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "character_encoding_utils-0.0.12/src/character_encoding_utils/shiftjis.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       >
       > Traceback (most recent call last):
       >   File "/nix/store/whq2p5xmj8p3qzcsjbmdw5xl2348c9v1-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
       >     raise BackendUnavailable(
       > pyproject_hooks._impl.BackendUnavailable: Cannot import 'uv_build'
       >
       > ERROR Backend 'uv_build' is not available.
       For full logs, run:
         nix log /nix/store/md89y3vh5jsgwjpkh5dq3dyyhkkdybkg-python3.12-character-encoding-utils-0.0.12.drv
error: Cannot build '/nix/store/0hxsnyrjvppbg5s5ayhp56nyri5rr5sr-python3.12-ark-pixel-font-2025.08.24.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qd4za762jlw6kiqicvyy57y6qvh49dwj-python3.12-ark-pixel-font-2025.08.24
```

### Additional context

This is technically a build failure of a dependency, but I notice ark-pixel-font is referring to python 3.12 while character-encoding-utils is listed in the nixpkgs package search only for 3.13 and 3.14, so this is likely fixable by bumping ark-pixel-fonts to the latest upstream release and python 3.14?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3, NixOS, 26.05 (Yarara), 26.05.20260224.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/wb37bchc9qd53vd04yw0q2lbn5nicnwh-source`

### Notify maintainers

@h7x4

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
GitHub: https://github.com/NixOS/nixpkgs/issues/495257
