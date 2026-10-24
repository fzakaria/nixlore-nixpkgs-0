From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] gotenberg: use upstreams forked unoconv
Date: Sat, 24 Oct 2026 17:32:58 +0000
Message-ID: <578404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578404
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #558211 to release-26.05.

On 26.05, Gotenberg's `UNOCONVERTER_BIN_PATH` points at plain unoconv 0.9.0,
but Gotenberg 8.34.0 passes flags that only its fork
[gotenberg/unoconverter](https://github.com/gotenberg/unoconverter) knows. For
example, when a client sends `updateIndexes=false`, Gotenberg adds
`--disable-update-indexes`
([libreoffice.go#L321-L323](https://github.com/gotenberg/gotenberg/blob/v8.34.0/pkg/modules/libreoffice/api/libreoffice.go#L321-L323)).
unoconv 0.9.0 exits with status 255 on it and Gotenberg answers HTTP 500.
paperless-ngx 3.x always sends `updateIndexes=false`, so with
`services.paperless.configureTika = true` every office document
(docx/xlsx/odt/...) fails to consume on 26.05.

Differences from the master commit:
- unoconverter **0.3.0** instead of 0.4.0, because that is what Gotenberg
  8.34.0's [build/Dockerfile](https://github.com/gotenberg/gotenberg/blob/v8.34.0/build/Dockerfile#L91)
  pins (the version check from #558211 enforces this).
- The distutils removal comes from the two upstream commits that went into
  unoconverter v0.5.0
  ([22c69ee](https://github.com/gotenberg/unoconverter/commit/22c69eef64fbefda9e56c49a95f518e2957bec0d),
  [5940b20](https://github.com/gotenberg/unoconverter/commit/5940b20d7c225825e886bd21f8c6c79241b1c8aa))
  via `fetchpatch` instead of `5.patch`. Both apply cleanly to 0.3.0, and the
  second one also drops the `LooseVersion` call in `Listener.__init__`
  (`unoconv --listener`), which `5.patch` leaves behind.

I did not cherry-pick the 8.35.0/8.36.0 bumps from master because 8.35.0
stops inheriting `HTTP_PROXY`/`HTTPS_PROXY` implicitly, which is a breaking
change for a stable branch.

Testing, on x86_64-linux with this commit on top of nixos-26.05 (da6dc0e7,
so that Chromium came from the cache):
- `gotenberg` builds, including its test suite.
- `nixosTests.gotenberg` with an additional LibreOffice conversion using
  `updateIndexes=false` (the test change from #578403) passes. The same test
  against unmodified release-26.05 fails with `exit status 255`.
- The equivalent change as a local override fixed office document
  consumption on a host running paperless-ngx 3.3.4.

Disclosure: I used Claude Code (Claude Opus 5.5) to investigate the failure
and draft this change and description; I reviewed both and tested the result.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578404
base-commit: 9010467672793828b37aef74fba3d31066e28816
