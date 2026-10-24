From: "ScatteredCognition" <ScatteredCognition@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] noto-fonts, nixos/fontconfig: add fontconfig configuration files
Date: Sat, 24 Oct 2026 19:25:49 +0000
Message-ID: <578451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578451
X-GitHub-Login: ScatteredCognition
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meant to address issue - https://github.com/NixOS/nixpkgs/issues/578274
Neither upstream Noto Fonts nor fontconfig ships with `fontconfig` configuration files (.conf) required for the Noto Fonts to be integrated with fontconfig properly, leading to issues such as the issue linked above (and potentially many more) to occur.
As such, major distros such as Debian/Fedora/Arch etc ship their own downstream fontconfig .conf files for the Noto Fonts (documented in the aforementioned issue thread).

However, to the best of my knowledge, NixOS does not ship any such fontconfig .conf files as of yet.
Thus, I have taken the fontconfig .conf files from a Fedora Linux install and adapted them to be used in NixOS, both to avoid duplication of extremely tedious labor (there are over 250+ fonts total in the entire Noto Fonts collection) and due the implicit assumption that the files shipped by Fedora Linux should be better in quality, as they have defaulted to Noto Fonts as the default font since Fedora 36 (source for the claim also linked in the aforementioned issue thread) .

I have gone through Fedora Linux's [Miscellaneous legal packaging topics](https://docs.fedoraproject.org/en-US/legal/misc/)  page and there should not be any licensing issues regarding redistribution, modification or attribution as the files are implicitly licensed as MIT No Attribution (MIT-0) to the best of my understanding.

I would also like to disclose that assistance of AI tools (Google Antigravity and the Gemini 3.8 Flash model) was used heavily for the contents of this PR, but that the code in this PR have been reviewed by me and I take sole responsibility for the code being submitted in accordance with the Nix/NixOS/nixpkgs project's Automation/AI Policy.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578451
base-commit: 656cfce2e31842f7f5ecb4198169e0e78b60ca19
