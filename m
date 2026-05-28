From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python-fontconfig
Date: Thu, 28 May 2026 07:59:19 +0000
Message-ID: <525135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525135
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

`nix shell nixpkgs#python313Packages.python-fontconfig` or 
`nix-shell -p python313Packages.python-fontconfig`

the issue is both on 25.11 and 26.06


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/330526232

### Relevant log output

```console
Running phase: installCheckPhase
Have you installed DejaVu Serif font already?(y/n): .x.FF...
======================================================================
FAIL: test_opentype_weight (__main__.FcFontTestCase.test_opentype_weight)
Test the opentype font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python_fontconfig-0.6.1/test/test.py", line 70, in test_opentype_weight
    self.assertEqual(fc.opentype_weight, 400.0)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 700.0 != 400.0

======================================================================
FAIL: test_weight (__main__.FcFontTestCase.test_weight)
Test the font weight
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/python_fontconfig-0.6.1/test/test.py", line 65, in test_weight
    self.assertEqual(fc.weight, 80)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^
AssertionError: 200 != 80

----------------------------------------------------------------------
Ran 8 tests in 0.002s

FAILED (failures=2, expected failures=1)
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260524.705e992`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-24.05, nixos-unstable"`
 - nixpkgs: `/nix/store/nmcl84605abyizaviws06rwzcvkgpn52-source`

### Notify maintainers

No current maintainers for the python package, but @jtojnar for the base fontconfig package. 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/525135
