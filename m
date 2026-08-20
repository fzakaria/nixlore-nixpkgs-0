From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: select ffmpeg by the libavcodec each browser prefers
Date: Thu, 20 Aug 2026 10:27:48 +0000
Message-ID: <554652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554652
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)


Follow-up to #548879. Browsers at Gecko 153.1 and later get `ffmpeg_9`. No wrapped browser is below libavcodec 62, so the `ffmpeg_7` tier is removed and `ffmpeg_8` becomes the floor. The previous comment said libavcodec 62 wasn't uplifted to ESR 140, which was wrong; this replaces it.

Evidence, checked against `mozilla-firefox/firefox` tags:

- libavcodec 63: 154 and later, ESR 153.1 and later ([bug 2057577](https://bugzilla.mozilla.org/show_bug.cgi?id=2057577))
- libavcodec 62: 146 and later, ESR 140.10.2 and later ([bug 1962139](https://bugzilla.mozilla.org/show_bug.cgi?id=1962139), [bug 2036244](https://bugzilla.mozilla.org/show_bug.cgi?id=2036244))

Resolved ffmpeg per `wrapFirefox` consumer:

| package | version | before | after |
| --- | --- | --- | --- |
| firefox, firefox-bin, firefox-mobile | 154.0 | 8 | 9 |
| firefox-beta, firefox-devedition | 154.0b10 | 8 | 9 |
| firefox-esr-153 | 153.1.0esr | 8 | 9 |
| librewolf | 154.0-2 | 8 | 9 |
| librewolf-bin | 153.0.4-1 | 8 | 8 |
| thunderbird | 153.0.3 | 8 | 8 |
| firefox-esr-140 | 140.14.0esr | 7 | 8 |
| thunderbird-esr | 140.13.0esr | 7 | 8 |
| firefoxpwa | 2.18.4 | 7 | 8 |
| floorp-bin | 12.16.4 | 7 | 8 |

`floorp-bin` and `firefoxpwa` report their own release number instead of the Gecko version they run, so `lib.versionAtLeast` puts them on the floor, which every in-tree Gecko supports.  This is preexisting and if addressed should be in separate PRs.

`vimb` also goes through `wrapFirefox`, but doesn't set `ffmpegSupport`, so it pulls no ffmpeg at all.


## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554652
base-commit: 3909cd7790aa03b6c20b64bb2f2017deefe6bf92
