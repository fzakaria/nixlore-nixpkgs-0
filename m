From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [WIP][HELP] python3Packages.shazamio: 0.8.1 -> 0.8.1-unstable-2026-08-12; unbreak; python3Packages.dataclass-factory: renamed to adaptix; python3Packages.adaptix: 2.16 -> 3.0.0b12
Date: Wed, 12 Aug 2026 10:06:49 +0000
Message-ID: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context for this PR: #551764
One of the things needed to update `radio-active` is to unbreak shazamio. Shazamio had multiple dependency problems. To solve them, we can just update to an unreleased version.
> Well, not entirely... One small ~village~ _python dependency_ of indomitable ~Gauls~ _code_ still holds out against ~the invaders~ clean dependencies [^1].

> dataclass-factory-2.16 not supported for interpreter python3.14

It turns out that dataclass-factory had been renamed from 3.0.0 upwards to adaptix. (shazamio hasn't change it's dependencies https://github.com/shazamio/ShazamIO/issues/160) To update this package to 3.0.0b12[^2], I rewrote the build-system with the new `pyproject` and `build-system` with `setuptools` and `uv-build` (this means this PR is technically part of #515974).

> ERROR Unmet dependencies (checked against /nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14):
       >       uv_build==0.8.22
       >                wanted: ==0.8.22
       >                found: 0.11.28

So I overwrote uv_build to 0.8.22. Now, adaptix builds and shazamio builds too...
Except that it fails at checkphase :
```
error: Cannot build '/nix/store/yf0dqs09qjk8pkgfza0wpgacyvwcayrs-python3.14-shazamio-0.8.1-unstable-2026-08-12.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/d6y5w7adk66wvcd5aiwkcvn8ba21pmbm-python3.14-shazamio-0.8.1-unstable-2026-08-12
         /nix/store/hx7g7nfrxvf0mrhmal8fidkp3jibj2q2-python3.14-shazamio-0.8.1-unstable-2026-08-12-dist
       Last 25 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/5w9c63hq0g3vzmmlcrgd20wcb90nqmfr-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_recognize.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > pypa build flags: --no-isolation --outdir dist/ --wheel
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built shazamio-0.8.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for shazamio-0.8.0-py3-none-any.whl
       >   - aiofiles<24.0.0,>=23.2.1 not satisfied by version 25.1.0
       >   - aiohttp-retry not installed
       >   - anyio not installed
       >   - dataclass-factory not installed
       >   - shazamio-core not installed
       For full logs, run:
         nix log /nix/store/yf0dqs09qjk8pkgfza0wpgacyvwcayrs-python3.14-shazamio-0.8.1-unstable-2026-08-12.drv
```
I can't get past this error. It seems more things are broken now.

I didn't found a way to temporarily disable pythonRuntimeDepsCheckHook to just check manually if everything works fine (doCheck=false didn't helped).

It's the first time in one of my PRs, I need to override a version and rename a package. I tried following docs, but I've might done it in the wrong way.

No AI/Automation was used in this PR (It wasn't able to help me correctly).
[^1]: If you don't know the reference, it comes from the comic [Astérix le Gaulois](https://en.wikipedia.org/wiki/Asterix)
[^2]: > Adaptix is ready for production! The beta version only means there may be some backward incompatible changes, so you need to pin a specific version.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551811
base-commit: ba41d6ba8cb32173bc1d58ba40201ab15930df57
