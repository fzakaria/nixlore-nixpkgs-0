From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.gst-python
Date: Thu, 23 Oct 2025 16:10:24 +0000
Message-ID: <454955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454955
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Build failure: python3Packages.gst-python

## Nixpkgs version

- Unstable (25.11)

## Steps to reproduce

1. Attempt to build gst-python for aarch64-darwin:
   ```bash
   nix-build -A python312Packages.gst-python
   ```
   or
   ```bash
   nix-build -A python313Packages.gst-python
   ```

2. Observe that the build fails during the test phase with timeout errors after 30 seconds

## Can Hydra reproduce this build failure?

**Yes, Hydra can reproduce this build failure.**

## Link to Hydra build job

https://hydra.nixos.org/build/309693061

Recent builds show consistent failure pattern: 9 out of 10 recent builds failed on aarch64-darwin.
See job history: https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.gst-python.aarch64-darwin

## Relevant log output

```console
> Test fundamentals time out (After 30 seconds)
> 3/3 Test fundamentals        TIMEOUT        30.08s   killed by signal 15 SIGTERM
> >>> GST_REGISTRY='/nix/var/nix/builds/nix-98143-141305849/gst-python-1.26.0/build/testsuite/Test fundamentals.registry' MSA…
>  ✀
> stderr:
>
> (gst-plugin-scanner:22718): GStreamer-WARNING **: 15:48:02.982: Failed to load plugin '/nix/var/nix/builds/nix-98143-141305…
>
> (gst-plugin-scanner:22718): GStreamer-WARNING **: 15:48:03.918: Failed to load plugin '/nix/var/nix/builds/nix-98143-141305…
>
>
>
> Summary of Failures:
>
> 1/3 Test gst          TIMEOUT        30.09s   killed by signal 15 SIGTERM
> 2/3 Test plugins      TIMEOUT        30.06s   killed by signal 15 SIGTERM
> 3/3 Test fundamentals TIMEOUT        30.08s   killed by signal 15 SIGTERM
>
> Ok:                0
> Fail:              0
> Timeout:           3
>
> Full log written to /nix/var/nix/builds/nix-98143-141305849/gst-python-1.26.0/build/meson-logs/testlog.txt
For full logs, run:
  nix log /nix/store/a4f7b1agz1bi3x9ia124nyhndd7iqsh0-python3.12-gst-python-1.26.0.drv
```

## Additional context

### History of partial fixes

The gst-python package has a **known history of test timeouts on Darwin** that have been only partially addressed:

1. **PR #448371** (merged Oct 2025): Disabled the `analytics` tests on Darwin due to build failures
   - Commit 3ea3a24f3e9a added this fix
   - See: https://github.com/NixOS/nixpkgs/pull/448371

2. **Current derivation** already acknowledges the issue in `pkgs/development/python-modules/gst-python/default.nix:45-50`:
   ```nix
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # The analytics tests often timeout under load on Darwin (e.g. on Hydra), so remove them
     substituteInPlace testsuite/meson.build --replace-fail \
       "['Test analytics', 'test_analytics.py', ...]" \
       ""
   '';
   ```
   The comment explicitly states "tests often timeout under load on Darwin (e.g. on Hydra)"

### Remaining unfixed tests

While the analytics tests were disabled, **three other tests continue to timeout consistently**:
- `Test gst`
- `Test plugins`
- `Test fundamentals`

These tests appear to have similar timeout issues but were not addressed by PR #448371.

### Related issues and PRs

- #431180 - Build failure with cross-compilation (different but related)
- #451261 - Fix compilation when `doInstallCheck=false` (test-related configuration)
- Upstream GStreamer issue referenced in commit 2b5ebf5e40bb: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/issues/4322

### Impact

This affects both:
- `python312Packages.gst-python`
- `python313Packages.gst-python`
- All packages that transitively depend on gst-python on aarch64-darwin

The consistent Hydra failures indicate this is a **systemic issue on the Darwin platform**, not specific to individual user environments.

## System metadata

```
- system: "aarch64-darwin"
- host os: Darwin 25.0.0, macOS 26.0
- multi-user?: yes
- sandbox: no
- version: nix-env (Nix) 2.31.2
- nixpkgs: /nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source
```

## Notify maintainers

The package currently has no listed maintainers (`maintainers = []`).

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

## Potential solutions

Based on the pattern established by PR #448371, potential fixes could include:

1. **Disable the failing tests on Darwin** (similar to analytics tests):
   - Add the three failing tests to the `postPatch` substitution
   - This would allow the package to build successfully on Darwin

2. **Increase timeout values** for Darwin builds:
   - The 30-second timeout may be insufficient for Darwin/macOS Virtualization framework
   - Could configure longer timeouts via Meson build options

3. **Investigate upstream GStreamer issue**:
   - The GStreamer warnings about failed plugin loading suggest potential upstream issues
   - May need coordination with GStreamer project

4. **Mark package as broken on Darwin**:
   - If tests are essential and can't be fixed, mark `broken = stdenv.hostPlatform.isDarwin`
   - This is less desirable but prevents silent failures on Hydra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454955
