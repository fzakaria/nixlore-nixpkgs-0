From: "bbaserdem" <bbaserdem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg: invalid signature on aarch64-darwin
Date: Sat, 18 Apr 2026 23:30:44 +0000
Message-ID: <511265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511265
X-GitHub-Login: bbaserdem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

### Description

On `aarch64-darwin`, the `ffmpeg 8.0` package appears to produce Mach-O binaries and dylibs with invalid embedded ad-hoc signatures.

The immediate symptom is that the `ffmpeg` executable is killed by macOS before it can run, and `codesign --verify --deep --strict` reports:
```text
invalid signature (code or signature have been modified)
In architecture: arm64
```
This breaks downstream packages that invoke the packaged `ffmpeg` binary in tests or at runtime. In my case it first surfaced as:

- `python3Packages.ffmpeg-python`
- `python3Packages.gftools`
- `jetbrains-mono`

### Steps to reproduce

### Minimal reproduction
```bash
nix build nixpkgs#jetbrains-mono
```
This fails through:
```text
jetbrains-mono
  -> python3.13-gftools
    -> python3.13-ffmpeg-python
```
The failing `ffmpeg-python` test tries to run:
```text
/nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg -version
```
and gets SIGKILLed.

### Direct reproduction

Running the packaged binary directly:
```bash
/nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg -version
```
produces:
```text
zsh: killed     /nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg -version
```
Verifying the executable signature:
```bash
codesign --verify --deep --strict /nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg
```
produces:
```text
/nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg: invalid signature (code or signature have been modified)
In architecture: arm64
```
The linked FFmpeg dylibs also fail signature verification:
```bash
codesign --verify --deep --strict /nix/store/hn58l3pvn5iwq87p6ddp9wsw8ai9dl93-ffmpeg-8.0-lib/lib/libavcodec.62.dylib
codesign --verify --deep --strict /nix/store/hn58l3pvn5iwq87p6ddp9wsw8ai9dl93-ffmpeg-8.0-lib/lib/libavformat.62.dylib
codesign --verify --deep --strict /nix/store/hn58l3pvn5iwq87p6ddp9wsw8ai9dl93-ffmpeg-8.0-lib/lib/libavutil.60.dylib
```
with output:
```text
/nix/store/hn58l3pvn5iwq87p6ddp9wsw8ai9dl93-ffmpeg-8.0-lib/lib/libavcodec.62.dylib: invalid signature (code or signature have been modified)
In architecture: arm64

/nix/store/hn58l3pvn5iwq87p6ddp9wsw8ai9dl93-ffmpeg-8.0-lib/lib/libavformat.62.dylib: invalid signature (code or signature have been modified)
In architecture: arm64

/nix/store/hn58l3pvn5iwq87p6ddp9wsw8ai9dl93-ffmpeg-8.0-lib/lib/libavutil.60.dylib: invalid signature (code or signature have been modified)
In architecture: arm64
```
For comparison, other working Nix store binaries on the same machine verify cleanly, for example:
```bash
codesign --verify --deep --strict /nix/store/11fbd4f1fl84pq1g59di8dcw53l36lj5-ripgrep-15.1.0/bin/rg
```
returns success with no output.

### Expected behaviour

`/nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg -version` should not crash.

### Screenshots

_No response_

### Relevant log output
```console
### Full failing build excerpt


error: Cannot build '/nix/store/r6ay8b3lk0m8ra0yhrcqvd1jd24lbhcl-python3.13-ffmpeg-python-0.2.0-unstable-2022-07-11.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/2q6yclxhpb64wwry28m1lihk5r80kc5h-python3.13-ffmpeg-python-0.2.0-unstable-2022-07-11
         /nix/store/d4jqxg4yrp1lhvv18ynw4zh094wgb0sb-python3.13-ffmpeg-python-0.2.0-unstable-2022-07-11-dist
       Last 25 log lines:
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: ffmpeg
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest
       > ============================= test session starts ==============================
       > platform darwin -- Python 3.13.12, pytest-8.4.2, pluggy-1.6.0
       > rootdir: /nix/var/nix/builds/nix-73546-1475365512/source
       > configfile: pytest.ini
       > testpaths: ffmpeg/tests
       > plugins: mock-3.15.1
       > collected 0 items / 1 error
       >
       > ==================================== ERRORS ====================================
       > _________________ ERROR collecting ffmpeg/tests/test_ffmpeg.py _________________
       > ffmpeg/tests/test_ffmpeg.py:29: in <module>
       >     subprocess.check_call(['/nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg', '-version'])
       > /nix/store/h3l9h1vmbzvgs4x1ffl0pqbmzhlk89yl-python3-3.13.12/lib/python3.13/subprocess.py:419: in check_call
       >     raise CalledProcessError(retcode, cmd)
       > E   subprocess.CalledProcessError: Command '['/nix/store/6a5nr567sb4a36lisa6gydpp3bfij1vv-ffmpeg-8.0-bin/bin/ffmpeg', '-version']' died with <Signals.SIGKILL: 9>.
       > =========================== short test summary info ============================
       > ERROR ffmpeg/tests/test_ffmpeg.py - subprocess.CalledProcessError: Command '['/nix/store/6a5nr567sb4a36lisa6gyd...
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 0.29s ===============================
```
### Additional context

### Why this looks like an ffmpeg packaging/build issue

- The `ffmpeg` main executable is invalid.
- The linked FFmpeg dylibs are also invalid.
- macOS kills the process immediately before it can print version information.
- This is reproducible outside the `ffmpeg-python` test harness.

So this does not look like a `ffmpeg-python` issue. It looks like the Darwin `ffmpeg` artifacts themselves are being produced with broken signatures.

### Notes

I do not yet know whether this is:

- an `ffmpeg` packaging regression on Darwin,
- a post-link/post-fixup step corrupting signatures,
- or a Darwin toolchain/signing interaction that only affects this package closure.

But the invalid-signature result is directly reproducible on the final outputs above.

# Disclaimer

I'm so sorry, I created this issue with the help of AI. I have been at this for a few hours trying to debug things and gave up. I've been super frustrated, trying to fix this issue. I'll close this issue if this is not accepted in nixpkgs.

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/qriqxr9awgmc9jw554bli9h3xgcchs5x-source`
```
### Notify maintainers

@Atemu @jopejoe1 @emilazy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/511265
