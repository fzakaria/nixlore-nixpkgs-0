From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tsduck: 3.40-4165 -> 3.44-4676; build fixes
Date: Thu, 23 Oct 2025 09:12:56 +0000
Message-ID: <454832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454832
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump tsduck from 3.40-4165 (master) to 3.44-4676 (latest stable, released May 2026).

Split into three atomic commits:

**1. `tsduck: 3.40-4165 -> 3.42-4421; build fixes`**
- Intermediate bump to 3.42-4421.
- Broaden ignored warnings so newer compilers (clang 17+, gcc 13+) build.
- Extend `tests.patch` to skip additional sandbox-incompatible unit tests.

**2. `tsduck: 3.42-4421 -> 3.44-4676`**
- Bump to 3.44-4676; modern `fetchFromGitHub` (`tag`, `hash`).
- Add `passthru.tests.version` (testers.testVersion) and `passthru.updateScript` (nix-update-script).
- Drop `utimes-fix.patch` (upstreamed in 3.44).
- Add `no-werror.patch` (replaces the previous `NIX_CFLAGS_COMPILE` approach; survives `-Werror` re-additions in upstream sub-makefiles).
- Rewrite `tests.patch` as `tests-sandbox.patch`: remove only the `TSUNIT_DEFINE_TEST` blocks of sandbox-incompatible tests; leave matching `TSUNIT_DECLARE_TEST` declarations in place as inert method declarations. Within-body upstream API changes (e.g. `WebRequest(rep)` -> `WebRequest(&rep)` in 3.44) no longer break patch context, which was the failure mode of the previous monolithic patch.

**3. `tsduck: fall back to SCHED_OTHER`**
- Add `sched-policy-fallback.patch`: ofborg Linux builders run under scheduler policies that `pthread_attr_setschedpolicy` rejects, which previously failed every thread-dependent test before it could start. Retry with `SCHED_OTHER` on `EINVAL`/`EPERM`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [N/A] NixOS tests
  - [x] Package tests at `passthru.tests` (`passthru.tests.version`)
  - [N/A] Tests in lib/tests or pkgs/test
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454832
base-commit: 10b7fbeb2203fb3a61667aa4886b2de536d685f9
