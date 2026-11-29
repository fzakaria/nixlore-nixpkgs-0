From: "cepe" <cepe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jellyfin: write transcoding.deleteSegments to encoding.xml
Date: Sun, 29 Nov 2026 19:28:26 +0000
Message-ID: <595182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595182
X-GitHub-Login: cepe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.jellyfin.transcoding.deleteSegments` is declared (default `true`) but never used: the
generated `encoding.xml` has no `EnableSegmentDeletion`. With `forceEncodingConfig = true`, Jellyfin
then falls back to its own default (`false`), whatever the option is set to.

This matters beyond disk usage. Jellyfin adds `-readrate 10` to a stream-copy HLS remux
(`-codec:v:0 copy`) only when segment deletion is on (`GetInputModifier` in
`MediaBrowser.Controller/MediaEncoding/EncodingHelper.cs`). Without it, ffmpeg remuxes the whole
file into the transcode directory at full disk speed.

I hit this on Jellyfin 12.4 (NixOS 26.11) with an LG webOS client, which gets an MKV-to-HLS remux.
ffmpeg wrote a ~30 GB film to the transcode directory within minutes, the disk saturated (I/O
pressure around 90 %), and playback stuttered. With `<EnableSegmentDeletion>true</EnableSegmentDeletion>`
in `encoding.xml`, the same remux runs with `-readrate 10 -readrate_catchup 1000` and the disk stays
idle.

The change writes the option next to `EnableThrottling`, and the existing `forceEncodingConfig`
machine in `nixosTests.jellyfin` now checks that it reaches `encoding.xml`. Users with
`forceEncodingConfig = true` and the default `deleteSegments = true` will get segment deletion
turned on, which is what the option has always promised.

The same kind of gap was fixed before for `hardwareDecodingCodecs.hevc10bit` (#517352).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.jellyfin` passes. Run on `nixos-26.11`
    (113c616) with this change applied, as that revision is fully cached; the changed lines of the
    module and the test are the same on `master`.
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

A backport to `release-26.11` would help users there, as Jellyfin 12 is new in that release.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595182
base-commit: ff7f7f5c903d2ce4bace514feb43f87d600cae03
