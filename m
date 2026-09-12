From: "levtoji" <levtoji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jellyfin: fix qsv device path written to encoding.xml
Date: Sat, 12 Sep 2026 17:05:06 +0000
Message-ID: <562643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562643
X-GitHub-Login: levtoji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

`services.jellyfin.hardwareAcceleration.type = "qsv"` writes the configured
`device` path into an `<OpenclDevice>` element in the generated `encoding.xml`.
Jellyfin's own [`EncodingOptions`](https://github.com/jellyfin/jellyfin/blob/master/MediaBrowser.Model/Configuration/EncodingOptions.cs)
model only has `VaapiDevice` and `QsvDevice` properties for device paths --
there is no `OpenclDevice` field -- so this element is silently dropped when
Jellyfin loads the config, and the QSV device path is never actually applied.

This fixes the branch to write `<QsvDevice>` instead, mirroring the `vaapi`
branch immediately above it, which correctly writes `<VaapiDevice>`.

Found while setting up `hardwareAcceleration.type = "qsv"` on a real Intel
QuickSync box and noticing the resulting `encoding.xml` never got a working
device path.

Also extends `nixos/tests/jellyfin.nix` with a `machineWithQsvTranscoding`
node mirroring the existing vaapi coverage, asserting via
`/System/Configuration/encoding` that `QsvDevice` is actually populated.
This subtest would have failed against the old code (the field was always
absent from the API response).

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: ran the full updated `jellyfin` test
    locally via `pkgs.testers.runNixOSTest` (all nodes, all subtests,
    including the new `QSV hardware acceleration configuration` one) --
    passed in ~270s.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: n/a.
- NixOS Release Notes
  - [ ] Module update: this restores intended behaviour of an existing,
    fairly new option rather than changing documented behaviour -- happy to
    add a release note if maintainers think it's warranted.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Opening as draft since I'd like a maintainer to weigh in on whether the
release-notes box above should be checked before marking ready for review.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562643
base-commit: 01d9fdc035beea14ea415a6d6e573be72c005e27
