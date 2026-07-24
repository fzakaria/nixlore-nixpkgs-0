From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sabnzbd failing due to python3.14-cheetah3
Date: Fri, 24 Jul 2026 14:26:21 +0000
Message-ID: <545250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545250
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

I'm simply enabling sabnzbd via ```services.sabnzbd.enable``` and it's failing to build.  I've tried to check hydra via the web but it's unclear to me that the returned results are meaningful.  I also tried via hydra-check CLI and it's returning some ancient version for some reason from 2015.  Again, not sure what that's about.  That's the reason I've selected the hydra option I'm choosing here, because I honestly can't tell what the status is.

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: Cannot build '/nix/store/jskac1li5vrvdkcm9gd7zrvadgmw1dy3-python3.14-cheetah3-3.4.0.post5.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/biqrgc1grkva1g0vb51fl94yaqxgbsp3-python3.14-cheetah3-3.4.0.post5-dist
         /nix/store/svv2ixk2hg2kvalhpnvkj5bmsnnnm5h9-python3.14-cheetah3-3.4.0.post5
       Last 25 log lines:
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: Cheetah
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
       > importlib.metadata.PackageNotFoundError: No package metadata was found for cheetah3
       For full logs, run:
         nix log /nix/store/jskac1li5vrvdkcm9gd7zrvadgmw1dy3-python3.14-cheetah3-3.4.0.post5.drv
error: Cannot build '/nix/store/kdsd82sk6c6pwspip64cjx46ihzsllkp-python3-3.14.6-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w6pi5c7asga0nmg39iy9i3k3mmkmw9ds-python3-3.14.6-env
error: Cannot build '/nix/store/rvz9jr4wsp206ylancvhajvrbsx21zzq-sabnzbd-5.0.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ajcg8ar5dh6g9878dnsgpgrrgnkwri2g-sabnzbd-5.0.4
error: Cannot build '/nix/store/hfhp4hjnz2zjgg3sagx1p0dnmjm11923-unit-sabnzbd.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w1gagfhiv0pcjjr3c32jbcad5ikfb4m8-unit-sabnzbd.service
```
### Additional context

_No response_

### System metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.14, NixOS, 26.11 (Zokor), 26.11.20260719.241313f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7j1q60m17gf95k3s0gk2qvjqygnp1q36-source`
```
### Notify maintainers

@jojosch @adamcstephens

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545250
