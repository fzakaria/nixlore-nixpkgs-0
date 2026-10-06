From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.lomiri: Always flip DE into light mode
Date: Tue, 06 Oct 2026 23:08:25 +0000
Message-ID: <571096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571096
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should *massively* improve worst OCR speeds. `0x111111` accent colour of dark mode resulted in massive noise once the image pre-processing for OCR was done with it, which made `tesseract` spend dozens of minutes on scanning just the first frame.

Light mode's `0xF7F7F7` looks less pretty, but gives faster results most of the time.

---

  Example ppm.positive.png file
https://github.com/user-attachments/assets/ed15239a-a245-4812-86f9-30c87b99cb2d

Was necessary on my end to get VM tests on #565308 working more reliably, `nixosTests.lomiri.desktop-ayatana-indicator-network` kept running into an external time-out (>1h, *not* the timeout from within the `retry` function).

`nixosTests.lomiri.desktop-basics` takes a ~5min hit with this when looking for the web browser contents, `ppm.negative.png` takes abit to process.

  Morph Browser scene from nixosTests.lomiri.desktop-basics that takes abit to process
https://github.com/user-attachments/assets/b477195b-f875-4579-9cfc-69926f97b69d
https://github.com/user-attachments/assets/570981d2-8d68-4037-b5b4-8482a641a642

Nowhere *near* as bad as the other way around though, so I'll take it… Alternative is to override `{lomiri,lomiri-qt6}.{lomiri-ui-toolkit,qqc2-suru-style}` in the tests to define easier-to-process colours, but that'll cost rebuilds of a decent chunk of stuff - rebuilding Qt5 LUITK takes like 30 mins. And iunno if it'll bloat the cache when Hydra runs the tests…

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571096
base-commit: 41b1a256f8be2a17539c3ffe8c9191d0a611b70d
