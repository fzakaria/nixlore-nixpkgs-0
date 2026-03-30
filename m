From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `mealie`
Date: Mon, 30 Mar 2026 10:34:23 +0000
Message-ID: <504956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504956
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build `mealie` on any architecture.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/325237009/

### Relevant log output

```console
> setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tests/test_separate_words.py"
       > Running phase: patchPhase
       > applying patch /nix/store/9690n9g42fdv2q0nq1jvg9dwi3vkdcp8-revert_decamelize_ignore_numeric_characters.patch
       > patching file humps/main.py
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file humps/main.py.rej
       For full logs, run:
         nix log /nix/store/hhhydc7h8931hvqldc15v2yqpbvfr3c0-python3.13-pyhumps-3.9.0.drv
```

### Additional context

Looks like it is related to the `pyhumps` override, as that is the package which is failing to build.

Presumably, one of its `patches` only applies on the latest version, not the pinned one in `mealie`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@litchipi @anoadragon453 @Eschguy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504956
