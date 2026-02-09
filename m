From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.python-magnumclient
Date: Mon, 09 Feb 2026 17:26:05 +0000
Message-ID: <488802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488802
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Tried running an update this morning and ran into the error below for installing the openstackclient-full package.  Tried against master with the same results.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321272088

### Relevant log output
```console
error: Cannot build '/nix/store/zz6ziin2hq8mk5g5qjc1vnv74wc7gsrf-python3.13-python-magnumclient-4.9.0.drv'.
       Reason: builder failed with exit code 100.
       Output paths:
         /nix/store/nggaxdx71dg2k7jjia4150i1l374whgl-python3.13-python-magnumclient-4.9.0-dist
         /nix/store/rw5gyfh4h7c29fpjski5ikiyvcv6hisq-python3.13-python-magnumclient-4.9.0
       Last 25 log lines:
       >   File "/build/source/magnumclient/tests/osc/unit/v1/test_quotas.py", line 17, in <module>
       >     from magnumclient.tests.osc.unit.v1 import fakes as magnum_fakes
       >   File "/build/source/magnumclient/tests/osc/unit/v1/fakes.py", line 20, in <module>
       >     from magnumclient.tests.osc.unit import osc_utils
       >   File "/build/source/magnumclient/tests/osc/unit/osc_utils.py", line 21, in <module>
       >     from openstackclient.tests.unit import fakes
       > ModuleNotFoundError: No module named 'openstackclient.tests'
       >
       > Failed to import test module: magnumclient.tests.osc.unit.v1.test_stats
       > Traceback (most recent call last):
       >   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/unittest/loader.py", line 396, in _find_test_path
       >     module = self._get_module_from_name(name)
       >   File "/nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/unittest/loader.py", line 339, in _get_module_from_name
       >     __import__(name)
       >     ~~~~~~~~~~^^^^^^
       >   File "/build/source/magnumclient/tests/osc/unit/v1/test_stats.py", line 18, in <module>
       >     from magnumclient.tests.osc.unit.v1 import fakes as magnum_fakes
       >   File "/build/source/magnumclient/tests/osc/unit/v1/fakes.py", line 20, in <module>
       >     from magnumclient.tests.osc.unit import osc_utils
       >   File "/build/source/magnumclient/tests/osc/unit/osc_utils.py", line 21, in <module>
       >     from openstackclient.tests.unit import fakes
       > ModuleNotFoundError: No module named 'openstackclient.tests'
       >
       > ================================================================================
       > The above traceback was encountered during test discovery which imports all the found test modules in the specified test_path.
```
### Additional context

_No response_

### System metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.9, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`
```
### Notify maintainers

@SuperSandro2000 @anthonyroussel @vinetos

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
GitHub: https://github.com/NixOS/nixpkgs/issues/488802
