From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] changedetection-io: 0.53.6 -> 0.60.8
Date: Fri, 02 Oct 2026 08:20:54 +0000
Message-ID: <569349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569349
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Update changedetection.io from 0.53.6 to [0.60.8](https://github.com/dgtlmoon/changedetection.io/releases/tag/0.60.8), audit runtime dependencies, and add regression coverage for the service and both default browser backends.
- Restore Apache-2.0 metadata after [upstream removed the commercial agreement](https://github.com/dgtlmoon/changedetection.io/pull/4445); the release also replaces GPL levenshtein with rapidfuzz.

Diff: https://github.com/dgtlmoon/changedetection.io/compare/0.53.6...0.60.8

Closes #558278. Follows the dependency/testing direction of #498313 and complements the version-only update in #500317. The earlier runtime failures and rollback (#496696, #496698) motivate testing actual startup and monitoring rather than imports alone.

## Packaging

Use `python3Packages.buildPythonApplication`, `pyproject`, explicit build/runtime/test dependencies, and `finalAttrs` for override-compatible source tags. Add the new runtime dependencies, retain Playwright and required extras, and remove obsolete direct dependencies. Move pytest tooling out of runtime metadata; omit the unavailable optional `pyppeteerstealth` injection, which upstream handles gracefully.

Replace blanket dependency relaxation with these explicit exceptions:

| Upstream requirement | nixpkgs version tested |
| --- | --- |
| apprise == 1.13.1 | 1.13.0 |
| beautifulsoup4 >= 4.0.0, <= 4.14.3 | 4.15.0 |
| chardet >= 7.6.0 | 6.0.0.post1 |
| cryptography == 44.0.0 | 50.0.0 |
| flask_wtf ~= 1.3 | 1.2.2 |
| pyppeteer-ng == 2.0.0rc16 | 2.0.0rc13 |
| selenium ~= 4.49.0 | 4.40.0 |
| werkzeug == 3.1.6 | 3.1.8 |

Flask/SocketIO bounds remain enforced. The tests below provide compatibility evidence, not a guarantee for every feature; changes to already-relaxed upstream constraints still require manual review.

## Validation

- Entire upstream unit directory: **342 tests and 119 subtests passed**, without exclusions. New tests in that directory are automatically included; wheel dependency and installed-import checks also pass.
- Package-local NixOS tests use the real service module and `finalAttrs.finalPackage`. Override and platform-selection assertions pass. All three tests were run on x86_64-linux with sandboxing:
```console
nix-build -A changedetection-io --no-out-link --option sandbox true
nix-build -A changedetection-io.tests.service -A changedetection-io.tests.playwright -A changedetection-io.tests.webdriver --no-out-link --option sandbox true
```
- Service coverage: startup, homepage/API, authentication rejection, local HTTP monitoring, changed snapshots and restart persistence. A separate synthetic 0.53.6 datastore-copy upgrade preserved the API token, watch and history; the original data remained unchanged.
- Browser coverage: JavaScript-only content, screenshots and changed snapshots using the module's default Podman, Browserless/Selenium images and driver URLs. Test images are digest-pinned for offline reproducibility; no production module defaults change. Journals and container logs are captured on failure.
- `nixfmt`, test-driver lint/type checks and `git diff --check` pass; shared Python helpers pass basedpyright with **0 errors and 0 warnings**.
- [Multi-platform review](https://github.com/DaVinci42/nixpkgs-review-gha/actions/runs/36986175982) passed on x86_64-linux, aarch64-linux and aarch64-darwin (sandbox = relaxed), confirming the Darwin local-networking fix. x86_64-darwin reported no rebuilds.

### Manual testing

Tested this PR package on an x86_64-linux NixOS NUC using the service module and an existing datastore. Both basic HTTP monitoring and Playwright monitoring with SockPuppetBrowser completed successfully; browser screenshots were generated. The first entry below is the HTTP check, and the second is the Playwright check of example.com (local time, UTC+08:00). Successful fetching and unchanged content were confirmed in the surrounding logs, along with screenshot completion for Playwright; the completion lines alone are not a success assertion.
```console
$ journalctl -u changedetection-io.service --since '2026-10-02 21:37:07' --until '2026-10-02 21:37:09' '--grep=completed watch' -o cat --no-pager
2026-10-02 21:37:08.143 | DEBUG    | changedetectionio.worker:async_update_worker:707 - Worker 3 completed watch ffbf90a1-1e14-4036-92df-a466d015a918 in 3.14s

$ journalctl -u changedetection-io.service --since '2026-10-02 21:47:14' --until '2026-10-02 21:47:22' '--grep=completed watch' -o cat --no-pager
2026-10-02 21:47:21.450 | DEBUG    | changedetectionio.worker:async_update_worker:707 - Worker 0 completed watch 9de3a8e7-47a5-4325-8b70-7951e520043a in 7.45s
```
## Limitations

Interactive visual selector, browser steps, notification delivery and external LLM calls remain untested. Browserless/SockPuppetBrowser migration (#490236, #528320) is separate. The service restart test logged an upstream coroutine-cleanup `RuntimeError: no running event loop`, but systemd deactivated successfully and restart/persistence assertions passed.

Back up existing datastores before upgrading; the synthetic migration test is not an exhaustive migration matrix.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

cc @MikaelFangel @thanegill

AI disclosure: implementation, testing and this PR description were assisted by Crush using gpt-6-astra. The commit includes an Assisted-by trailer.

💘 Generated with Crush

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569349
base-commit: 85b7122e79ec5c42d456aa2b2c3eb4cd3c2ba3a3
