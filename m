From: "autopeasant" <autopeasant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?libadwaita:_intermittent_checkPhase_failure_=E2=80=94_test-navi?= =?utf-8?q?gation-view_killed_by_SIGABRT_(1.9.3,_aarch64-linux)?=
Date: Sun, 01 Nov 2026 20:31:26 +0000
Message-ID: <581920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581920
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

`libadwaita` 1.9.3 has an intermittent `checkPhase` failure on aarch64-linux: the `libadwaita:test-navigation-view` test suite (14 subtests) is occasionally killed by SIGABRT after ~0.18s. Rebuilding the **identical derivation** immediately afterwards succeeds with all 70 tests passing. The test outcome is nondeterministic.

### Affected package & environment

- Package: `libadwaita` 1.9.3
- nixpkgs revision: `31ecbaca1bdefa45dffc409f0250bd8039ea0010` (channel label 26.11.20261027.31ecbac)
- Platform: aarch64-linux (built on a remote aarch64-linux builder)
- Derivation: `/nix/store/pcw5im5v7bkdbmck2swzf6k1mn3hraqc-libadwaita-1.9.3.drv`
- `checkPhase` runs `xvfb-run meson test --timeout-multiplier 10 --print-errorlogs` (see `pkgs/by-name/li/libadwaita/package.nix` at the above revision)

### Minimal reproduction

Build the above derivation on aarch64-linux. The failure is intermittent and cannot be reproduced on demand: in our case the first build attempt failed and an immediate second build of the very same derivation (same drv hash) succeeded. Expect to need multiple attempts to observe the failure.

### Observed behavior

**Attempt 1 (failed):** `checkPhase` exited with code 1; the meson summary reports exactly one failing test out of 70:

```
37/70 libadwaita:test-navigation-view ERROR 0.18s killed by signal 6 SIGABRT

Summary of Failures:
 37/70 libadwaita:test-navigation-view ERROR 0.18s killed by signal 6 SIGABRT

Ok: 69, Fail: 1
Full log written to /build/source/build/meson-logs/testlog.txt
```

The build then failed with exit code 1 and its dependent build chain failed.

**Attempt 2 (same derivation, succeeded):** all 70 tests pass, including the same suite:

```
35/70 libadwaita:test-navigation-view OK 0.18s 14 subtests passed
```

Output paths were realized from this run.

### Expected behavior

A deterministic test outcome: `test-navigation-view` should either pass or fail reliably for a given derivation; the suite should not abort nondeterministically within the same wall time (~0.18s) on identical inputs.

### Notes

- Since the identical derivation passes on retry, this looks like timing/load-sensitive flakiness in the test suite or a builder-environment-specific issue; both hypotheses are plausible and we cannot distinguish them from two observations.
- Possibly related: #409346 (libadwaita test timeout increase from a timeout-sensitive test on slow hardware) and upstream https://gitlab.gnome.org/GNOME/libadwaita/-/issues/907 (audit of idle callbacks in navigation-related code). Neither reports this specific intermittent SIGABRT.

### Sanitized logs

The verbatim meson summaries for the failing and passing runs are quoted above; full meson logs are at `/build/source/build/meson-logs/testlog.txt` inside the build sandbox (failing run) and retrievable via `nix log /nix/store/pcw5im5v7bkdbmck2swzf6k1mn3hraqc-libadwaita-1.9.3.drv` (passing run). All builds were performed on a remote aarch64-linux builder; no further environment details are relevant to the failure.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/581920
