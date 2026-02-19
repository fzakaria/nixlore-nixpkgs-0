From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-sitter-grammars: fix version attributes to follow nixpkgs conventions
Date: Thu, 19 Feb 2026 15:19:33 +0000
Message-ID: <492132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492132
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday I've been flooded by automatic updates by @r-ryantm for a lot of grammars. @NickCao closed them referencing #491704 (you can see the list there).
Today it sent another 6 PRs that are both updated just `version` (same rev) and also update one version.
To my understanding the `version` I've used isn't following the convention and this is why @r-ryantm updates is.
I've also realized that for several grammars there were real stable versions available so I updated them, probably an oversight by me when I first added them (they were too many).

The entire reason why these grammars were added was because of #452275 so in theory they are used only by it (which overrides the versions anyway). Instead `diffsitter` will be affected since it depends on all the grammars. For the rest it should harmless and safe to merge :crossed_fingers:

## Things done

- Convert 19 grammars to stable where the pinned rev matches the latest
  upstream tag: awk, bicep, blade, csv, dbml, diff, gitcommit, hurl,
  inko, pascal, pest, ponylang, powershell, purescript, robot,
  sourcepawn, t32, teal, xit
- Fix version prefix for 33 unstable grammars that had upstream tags but
  incorrectly used `0-unstable-*`: capnp, clarity, cylc, d, dhall,
  fsharp, gas, ghostty, gren, hoon, htmldjango, ini, ink, koto, matlab,
  nim, odin, openscad, org, php-only, pkl, prolog, properties, rescript,
  ron, slang, smali, snakemake, sway, tact, thrift, vhdl, yuck
- For stable grammars where upstream tags lack a `v` prefix (nim, hoon,
  gas, dhall, xit, ghostty), use `rec` with explicit `url` containing
  `?ref=${version}` to construct the correct flake reference
- Update hashes for grammars that were behind their latest tag (inko,
  pascal, t32, robot, matlab, openscad)

I've tried running `nixpkgs-update` and it does nothing now, so I hope that after this PR I'll not be flooded anymore and I'll be able to process only real ones.

Tagging all the people who has been involved into this somethow: @teto @kimburgess @andresilva

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492132
base-commit: b1c76ee7828298f0013d5e6e43dd20e03be4deee
