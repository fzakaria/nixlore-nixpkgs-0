From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.fpdf2 2.8.9
Date: Thu, 29 Oct 2026 04:35:23 +0000
Message-ID: <580380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580380
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. From a current `release-26.05` pin, e.g.:
   ```console
   $ nix build github:NixOS/nixpkgs/8d871ad73126fdf45b8169e174c031990d162822#python313Packages.fpdf2 --no-link
   ```
   (fpdf2 2.8.9, pillow 13.0.0; fails with the log below. Locally also reproduced by checking out `release-26.05` at `90a07f8c6508`, which includes https://github.com/NixOS/nixpkgs/pull/578038, and running `$ nix build .#python3Packages.fpdf2 --no-link --print-build-logs`.)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351183084

### Relevant log output

```console
python3.13-fpdf2>   /build/source/test/conftest.py:29: UserWarning: qpdf command not available on the $PATH, falling back to hash-based comparisons in tests
python3.13-fpdf2> =========================== short test summary info ============================
python3.13-fpdf2> FAILED test/image/test_full_page_image.py::test_image_with_explicit_dimensions - AssertionError: 6732d6d8b5c10606bbcda99fc822c94c != c7b6e70b4b6b72d1b464c65...
python3.13-fpdf2> = 1 failed, 1780 passed, 2 skipped, 4 deselected, 1 xfailed, 9 warnings in 114.68s (0:01:54) =
error: Cannot build '/nix/store/yrc30xh4q2g7qqb5kndkn7yq7zikxxys-python3.13-fpdf2-2.8.9.drv'.
       Reason: builder failed with exit code 1.
```

### Additional context

Package version is 2.8.9.

Possibly introduced by #578038 on top of pillow 13 (#575689) backported in #576110.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.13, NixOS, 26.05 (Yarara), 26.05.20261025.1f607aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/3kdyk85p180ya894a4qnq41h8hb5b2ig-source`

### Notify maintainers

@jfvillablanca

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580380
