From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] esdb: rename from scowl, 2020.12.07 -> 2026.02.25
Date: Mon, 09 Nov 2026 13:37:55 +0000
Message-ID: <585467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585467
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously SCOWL (Spell Checker Originated Word Lists), the package is now ESDB (English Speller Database).

I was inclined to look into this package when I was reviewing [`photocraft`](https://github.com/NixOS/nixpkgs/pull/571418/changes#r4227739703) and noticed that we marked SCOWL as `MIT` when it had a custom license. Then I found out the package was renamed and updated.

This PR renames the derivation from `scowl` to `esdb` (with an alias for compatibility), and then performs the update.
It also fixes the license to be:
```
LicenseRef-scowl AND LicenseRef-scowl-au AND Advanced-Cryptics-Library AND BSD-Mark-Modifications
```
The first three licenses come from the SCOWL wordlists ([link](https://github.com/en-wl/wordlist/blob/v2/Copyright)) and the last is for the hunspell .aff files ([link](https://github.com/en-wl/wordlist/blob/v2/speller/Copyright.sh)).

I think the `scowl-au` license is the [`HPND-sell-variant`](https://spdx.org/licenses/HPND-sell-variant.html) SPDX license, but with "software" replaced with "array". But neither license is common so I don't think it matters for nixpkgs either way.

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/585467
base-commit: 5d6d3cba7640792e8d82e87109fa8d6806af3de6
