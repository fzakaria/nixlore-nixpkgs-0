From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Fri, 24 Jul 2026 09:20:30 +0000
Message-ID: <545171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545171
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Build the `sage` package.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339137597

### Relevant log output
```console
error: Cannot build '/nix/store/l03shnfqcphxdram6dqnm2vhphbabwjj-python3.14-sagelib-10.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/s8h15mi6a1vkggk7cbg5v96sb2vmkxyq-python3.14-sagelib-10.9
         /nix/store/w86n42vfqx15q1yh4xs5y5ghhbc5h9xv-python3.14-sagelib-10.9-dist
       Last 25 log lines:
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > Traceback (most recent call last):
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 407, in from_name
       >     return next(iter(cls.discover(name=name)))
       > StopIteration
       >
       > During handling of the above exception, another exception occurred:
       >
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     from importlib.metadata import version; import sys; print(version(sys.argv[1]))
       >                                                               ~~~~~~~^^^^^^^^^^^^^
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 987, in version
       >     return distribution(distribution_name).version
       >            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 960, in distribution
       >     return Distribution.from_name(distribution_name)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/rgnappqqc5vbq60gza5fflyk84sylwl6-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 409, in from_name
       >     raise PackageNotFoundError(name)
       > importlib.metadata.PackageNotFoundError: No package metadata was found for sagelib
```
### Additional context

`sagelib` fails while building `sage`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/02ypmav2dw460xp9c51w5frkzf358bz1-source`

### Notify maintainers

@timokau @7c6f434c @collares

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545171
