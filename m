From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wechat: use static Noto CJK fonts on linux
Date: Sat, 26 Sep 2026 05:06:04 +0000
Message-ID: <567062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567062
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WeChat on Linux bundles its own statically linked Qt 5.15 and FreeType. With the variable Noto CJK fonts that `noto-fonts-cjk-sans` ships (`NotoSansCJK-VF.otf.ttc`), text typed into the message input box is rendered at the fonts' default Thin weight, while chat messages render at the expected weight. This affects the default NixOS font setup, since `fonts.enableDefaultPackages` (enabled by default for graphical desktops) installs the variable fonts.

This change points WeChat at its own fontconfig config, exported as `FONTCONFIG_FILE` from the FHS env profile, which:

- includes the system `/etc/fonts/fonts.conf`, so system and user font settings still apply;
- rejects the variable Noto Sans CJK, Noto Sans Mono CJK and Noto Serif CJK font files;
- adds `noto-fonts-cjk-sans-static`, so CJK text still falls back to Noto Sans CJK.

Only the CJK variable fonts are hidden. Other variable fonts such as the Latin Noto Sans default to their Regular instance and render fine.

Trade-off: `noto-fonts-cjk-sans-static` (~125 MiB) is added to the closure of `wechat` on Linux. Darwin is unaffected.

Tested on NixOS x86_64-linux: with this change, the running WeChat process has `FONTCONFIG_FILE` set and maps `NotoSansCJK-Regular.ttc` instead of `NotoSansCJK-VF.otf.ttc`, and the input box renders at regular weight.

Related open PRs that also touch `linux.nix`: #539457 (sets `LC_NUMERIC=C` via `runScript`) and #560225 (draft refactor to the deb source). I'm happy to rebase on whichever lands first.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

AI disclosure: the change, the commit message and this description were drafted with Claude Code (Claude Opus 5.5). I reviewed them and tested the change on my NixOS machine.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/567062
base-commit: fc805333a7b12d3e2926d1bfdeb59629a8f78baa
