From: "Joibel" <Joibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] argo-workflows: 4.0.5 -> 4.1.6
Date: Tue, 17 Nov 2026 04:16:58 +0000
Message-ID: <589310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589310
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #563679 (r-ryantm's bump, which I can't push to) and adds a fix for the aarch64-darwin build failure reported there.

- `argo-workflows: 4.0.5 -> 4.1.6`: the bot's commit, unchanged. Changelog: https://github.com/argoproj/argo-workflows/blob/v4.1.6/CHANGELOG.md
- `argo-workflows: fix darwin build`: `postInstall` runs the freshly built `argo` to generate shell completions. Its `modernc.org/libc` dependency reads `/etc/protocols` during package init and panics with `open /etc/protocols: operation not permitted` under the Darwin sandbox (it only falls back to built-in tables when the file is absent). When building on Darwin, this redirects `/etc/protocols` and `/etc/services` to `iana-etc` via `libredirect.hook`, the same approach as `headscale` and `mark`. It only affects the build; on a real system the file is readable.

The x86_64-linux and aarch64-linux derivations are identical to #563679's, so this causes no extra Linux rebuilds. I have no Darwin builder, so a `nixpkgs-review` run on aarch64-darwin would be appreciated.

AI disclosure: Claude Code (Claude Opus 5.5) diagnosed the failure from the nixpkgs-review log, wrote the fix commit and drafted this description. I reviewed both. Verified by comparing derivation paths against #563679 per platform and building on x86_64-linux.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01CyoCekkV2BGBvomz7H6sAy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589310
base-commit: 2c393d268a8a8ec29809cd12a0b3e1c4d84d4777
