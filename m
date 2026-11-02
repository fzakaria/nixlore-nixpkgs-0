From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dotnetCorePackages.fetchNupkg: add more X libs to Avalonia.X11
Date: Mon, 02 Nov 2026 16:25:02 +0000
Message-ID: <582301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582301
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an extension of https://github.com/NixOS/nixpkgs/pull/577560

Some other issues I've noticed are window sizing and placement. Sometimes it extends the window across screens. If you have two screens, it will appear in the center of the two.

Without the X libs, center of two screens:

`nix run nixpkgs#mesen`

With the X libs, center on one screen:

`nix run github:keenanweaver/nixpkgs/avalonia-x11-libxrandr#mesen`

Verified fixed behavior on `mesen`, `hedgemodmanager`, and `knossosnet`.

In addition, I've added libxi separately as this adds XInput2 with smooth/fractional scrolling. I couldn't really verify this one myself, so I put it as a separate commit. I used an LLM to measure:
```
  ┌────────────────────────────────────┬──────────────────────────────────────────┬───────────────────────────────────────────────────┬─────────────────────────────┐
  │                Test                │              Without libXi               │                    With libXi                     │             App             │
  ├────────────────────────────────────┼──────────────────────────────────────────┼───────────────────────────────────────────────────┼─────────────────────────────┤
  │ libXi loaded                       │ No                                       │ Yes                                               │ hedgemodmanager, knossosnet │
  ├────────────────────────────────────┼──────────────────────────────────────────┼───────────────────────────────────────────────────┼─────────────────────────────┤
  │ Basic X11 pointer events requested │ Yes                                      │ No, so it's using XInput2                         │ hedgemodmanager             │
  ├────────────────────────────────────┼──────────────────────────────────────────┼───────────────────────────────────────────────────┼─────────────────────────────┤
  │ Quarter-notch scrolling, per event │ 0, 0, 50, 0, 0, 0, 50, 0, 0, 0, 50, 0 px │ 12, 13, 13, 12, 12, 13, 13, 12, 12, 13, 13, 12 px │ hedgemodmanager             │
  ├────────────────────────────────────┼──────────────────────────────────────────┼───────────────────────────────────────────────────┼─────────────────────────────┤
  │ Quarter-notch total (12 events)    │ 150 px                                   │ 150 px                                            │ hedgemodmanager             │
  ├────────────────────────────────────┼──────────────────────────────────────────┼───────────────────────────────────────────────────┼─────────────────────────────┤
  │ Full-notch scrolling               │ 50, 50, 50, 42, 0, 0 px                  │ 50, 50, 50, 42, 0, 0 px                           │ hedgemodmanager             │
  ├────────────────────────────────────┼──────────────────────────────────────────┼───────────────────────────────────────────────────┼─────────────────────────────┤
  │ Raw values X delivered             │ 0.25 and 1.0                             │ 0.25 and 1.0                                      │ hedgemodmanager             │
  └────────────────────────────────────┴──────────────────────────────────────────┴───────────────────────────────────────────────────┴─────────────────────────────┘
```
# LLM Disclaimer
I used Claude Code to research and verify the findings, but the code is mine. I didn't add the commit trailers, but will do so if needed.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/582301
base-commit: 8cb8f896983571463db567ccfe6c98925afef48d
