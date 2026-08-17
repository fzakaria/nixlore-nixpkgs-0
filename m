From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Gcc checksum fixes
Date: Mon, 17 Aug 2026 05:58:16 +0000
Message-ID: <553534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553534
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like to watch nixpkgs work its way through the bootstrap under `nix-output-monitor`, and was wondering why `xgcc` builds a copy of `bash`, but also its direct buildinput (`texinfo`) builds a different copy of `bash`. Since both `bash` builds can launch in parallel, at least one of them feels redundant. It turns out the checksum calculation was using `runtimeShell` when it probably doesn't need to, since it assembles a wrapper that runs at derivation build time, and does not persist in the store outputs.

Also, the arguments to `install` in this script were given in the wrong order, so I don't know when this last worked perfectly and who actually relies on this feature.

AI Disclosure: I had Claude Code 2.1.233 use Sonnet 5 to diagnose why `xgcc` was building multiple `bash` derivations. It identified the cause and flagged the `install` argument-order issue in passing; I verified the `install` arguments against the manpage and made both fixes by hand.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [X] Tested `nix build .#hello` to ensure that the toolchain continues to work in this nixpkgs.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553534
base-commit: 5d343e2e712703adb6975ffffc697cb52401160f
