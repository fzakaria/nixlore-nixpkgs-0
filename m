From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixos-rebuild-ng (aarch64-darwin)
Date: Wed, 08 Jul 2026 15:28:42 +0000
Message-ID: <539644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539644
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce
```console
$ nix build github:nixos/nixpkgs/6edbf1a6a03e75886a6609c088801a0856449e88#nixos-rebuild-ng
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/334226179#tabs-summary

### Relevant log output
```console
[1/0/1 built, 49.3 MiB DL] building nixos-rebuild-ng-26.11 (pythonRuntimeDepsCheckHook): Checking runtime dependenerror: Cannot build '/nix/store/65ni3bim2a4jd0cqlywck9hlc32xphb3-nixos-rebuild-ng-26.11.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3i3w5iclvh1nswi5vrbfxr6aqgi1w1j4-nixos-rebuild-ng-26.11
         /nix/store/5p8pg6rnckj5fqswxmq80jsrs4ksb3yf-nixos-rebuild-ng-26.11-dist
       Last 25 log lines:
       >     def system_tempdir(path: Path) -> typing.Generator[None]:
       >         path.mkdir(exist_ok=True)
       >
       >         # `tempfile` caches the tempdir, you must clear it for it to recompute.
       >         tempfile.tempdir = None
       >
       >         og_tmpdir = os.environ.get("TMPDIR")
       >
       >         try:
       >             os.environ["TMPDIR"] = str(path)
       > >           assert Path(tempfile.gettempdir()) == path
       > E           AssertionError: assert PosixPath('/nix/var/nix/builds/nix-50778-2444037740') == PosixPath('/tmp/not-too-long')
       > E            +  where PosixPath('/nix/var/nix/builds/nix-50778-2444037740') = Path('/nix/var/nix/builds/nix-50778-2444037740')
       > E            +    where '/nix/var/nix/builds/nix-50778-2444037740' = <function gettempdir at 0x10a19c180>()
       > E            +      where <function gettempdir at 0x10a19c180> = tempfile.gettempdir
       >
       > tests/test_tmpdir.py:21: AssertionError
       > ------------------------------ Captured log call -------------------------------
       > DEBUG    nixos_rebuild.tmpdir:tmpdir.py:69 tempdir '<TemporaryDirectory '/nix/var/nix/builds/nix-50778-2444037740/nixos-rebuild.7kl4m7k0'>' exceeds 45 bytes limit, defaulting to '<TemporaryDirectory '/tmp/nixos-rebuild.7oo5csny'>' instead
       > =========================== short test summary info ============================
       > FAILED tests/test_tmpdir.py::test_make_tmpdir - AssertionError: assert PosixPath('/nix/var/nix/builds/nix-50778-2444037740') == PosixPath('/tmp/not-too-long')
       >  +  where PosixPath('/nix/var/nix/builds/nix-50778-2444037740') = Path('/nix/var/nix/builds/nix-50778-2444037740')
       >  +    where '/nix/var/nix/builds/nix-50778-2444037740' = <function gettempdir at 0x10a19c180>()
       >  +      where <function gettempdir at 0x10a19c180> = tempfile.gettempdir
       > ========================= 1 failed, 71 passed in 0.26s =========================
       For full logs, run:
         nix log /nix/store/65ni3bim2a4jd0cqlywck9hlc32xphb3-nixos-rebuild-ng-26.11.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

@thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/539644
