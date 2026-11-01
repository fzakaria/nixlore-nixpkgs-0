From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cockatrice: 3.0.0 -> 3.1.2
Date: Sun, 01 Nov 2026 17:55:14 +0000
Message-ID: <581857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581857
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug fix. The 3.0.0 in nixos-unstable cannot load any card image for "unknown reason". All cards show as blank. The log is pasted below. The URLs in the log can be downloaded in browser or `curl` without issues, only cockatrice fails to do so.
```
[2026-11-01 12:50:59.874 D] [unknown] - PictureLoader: [card: "Arc Lightning" set: "HOP"]: Trying to fetch picture from url "https://gatherer.wizards.com/Handlers/Image.ashx?multiverseid=205386&type=card" [unknown:0]
[2026-11-01 12:50:59.891 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: following redirect to "https://cards.scryfall.io/display/front/e/7/e768c957-3a1f-42f5-853a-96942f645df5.webp?1783941805" [unknown:0]
[2026-11-01 12:50:59.891 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: following redirect to "https://cards.scryfall.io/display/front/e/7/e768c957-3a1f-42f5-853a-96942f645df5.webp?1783941805" [unknown:0]
[2026-11-01 12:50:59.892 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: Possible cached picture at "https://cards.scryfall.io/display/front/e/7/e768c957-3a1f-42f5-853a-96942f645df5.webp?1783941805" could not be loaded: "Unknown error" [unknown:0]
[2026-11-01 12:50:59.892 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: Trying to fetch picture from url "https://gatherer.wizards.com/Handlers/Image.ashx?multiverseid=205227&type=card" [unknown:0]
[2026-11-01 12:50:59.892 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: Possible cached picture at "https://cards.scryfall.io/display/front/e/7/e768c957-3a1f-42f5-853a-96942f645df5.webp?1783941805" could not be loaded: "Unknown error" [unknown:0]
[2026-11-01 12:50:59.892 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: Trying to fetch picture from url "https://gatherer.wizards.com/Handlers/Image.ashx?multiverseid=205227&type=card" [unknown:0]
[2026-11-01 12:50:59.895 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: following redirect to "https://cards.scryfall.io/display/front/e/7/e768c957-3a1f-42f5-853a-96942f645df5.webp?1783941805" [unknown:0]
[2026-11-01 12:50:59.895 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: Possible cached picture at "https://cards.scryfall.io/display/front/e/7/e768c957-3a1f-42f5-853a-96942f645df5.webp?1783941805" could not be loaded: "Unknown error" [unknown:0]
[2026-11-01 12:50:59.895 D] [unknown] - PictureLoader: [card: "Lightning Bolt" set: "M11"]: Trying to fetch picture from url "https://gatherer.wizards.com/Handlers/Image.ashx?multiverseid=205227&type=card" [unknown:0]
```
The new version fixes this issue for me.

It seems upstream is using Qt6 now. I'm not sure the standard way to package Qt6, but replacing all `qt5` to `qt6` seems just work.
EDIT: It works with the default protobuf now, so the override is removed.

Did a online play test and it works fine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `41a1714a2afecb9fd54394052597934757ab8570`

---
### `x86_64-linux`

  ✅ 1 package built:

- cockatrice

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581857
base-commit: 00c83a6219ddf578ab4ce0dd712472e098e78fe9
