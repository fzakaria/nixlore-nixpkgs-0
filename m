From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.img2pdf
Date: Mon, 21 Jul 2025 05:56:00 +0000
Message-ID: <427062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427062
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Only seems to happen on **aarch64** systems.

Run:

```
nix build nixpkgs#python313Packages.img2pdf
```

(noticed it because paperless-ngx fails which depends on this package)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303075908

### Relevant log output

```console
error: builder for '/nix/store/197aiqgifxab5dysjqd9zkdd65qsqnzy-python3.13-img2pdf-0.6.1.drv' failed with exit code 1;
       last 25 log lines:
       > E           subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/build/pytest-of-nixbld/pytest-0/png_gray8a0/in.png', '/build/pytest-of-nixbld/pytest-0/png_gray8a2/images-000.png', 'null:']' returned non-zero exit status 1.
       >
       > /nix/store/chgczp3c2zsr14bxkx9vfwsywajbgbgg-python3-3.13.5/lib/python3.13/subprocess.py:419: CalledProcessError
       > ---------------------------- Captured stderr setup -----------------------------
       > Image contains an alpha channel. Computing a separate soft mask (/SMask) image to store transparency in PDF.
       > ----------------------------- Captured stderr call -----------------------------
       > WARNING: The convert command is deprecated in IMv7, use "magick" instead of "convert" or "magick convert"
       >
       > 1608 (0.446667)
       > =============================== warnings summary ===============================
       > src/img2pdf_test.py:111
       >   /build/source/src/img2pdf_test.py:111: UserWarning: imagemagick >= 6.9.10-12 not available, skipping certain checks...
       >     warnings.warn("imagemagick >= 6.9.10-12 not available, skipping certain checks...")
       >
       > src/img2pdf_test.py:131
       >   /build/source/src/img2pdf_test.py:131: UserWarning: imagemagick has no jpeg 2000 support, skipping certain checks...
       >     warnings.warn("imagemagick has no jpeg 2000 support, skipping certain checks...")
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED src/img2pdf_test.py::test_png_rgba8[internal] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
       > FAILED src/img2pdf_test.py::test_png_rgba8[pikepdf] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
       > FAILED src/img2pdf_test.py::test_png_gray8a[internal] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
       > FAILED src/img2pdf_test.py::test_png_gray8a[pikepdf] - subprocess.CalledProcessError: Command '['compare', '-metric', 'AE', '/buil...
       > ==== 4 failed, 312 passed, 24 skipped, 14 deselected, 2 warnings in 49.44s =====
       For full logs, run:
         nix log /nix/store/197aiqgifxab5dysjqd9zkdd65qsqnzy-python3.13-img2pdf-0.6.1.drv
```

### Additional context

As said above: Only happens on aarch64 it seems, hydra builds for x86_64 succeed: https://hydra.nixos.org/build/303075907

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.51, NixOS, 25.11 (Xantusia), 25.11.20250709.be9e214`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/nc1dk436v1pam5xxf83j9yaasm7avvb8-source`


### Notify maintainers

@veprbl 
@dotlambda

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427062
