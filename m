From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] curl: enable websocket support
Date: Thu, 24 Sep 2026 10:47:42 +0000
Message-ID: <566474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566474
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream enables WebSockets by default and no longer lists them in `docs/EXPERIMENTAL.md`, so nixpkgs is the one passing an explicit `--disable-websockets`. Debian stable and testing, Fedora, Alpine and Ubuntu 26.04 all ship curl with `ws`/`wss` in the protocol list.

This costs nothing else: `websocketSupport` gates no build input, only the configure flag, so the dependency set stays identical and the closure grows by roughly 26 KB. `cache.nixos.org` already carries this build, because `mcpelauncher-client` overrides curl the same way.

`curlMinimal` keeps it disabled. The now redundant overrides in `curlFull` and `mcpelauncher-client` evaluate to the same derivation, so I left them alone.

Targeting staging because curl is a mass rebuild.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

## Automation disclosure

This summary and the commit message were drafted with Claude Code (Claude Opus 5), which also gathered the evidence above: reading curl's `configure.ac` and `docs/EXPERIMENTAL.md`, running `curl -V` in the distribution images, and comparing the two closures. I reviewed the change and checked the findings before submitting. The commit carries an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566474
base-commit: c7edb10bd7cf63ec862e22d092182779f073484b
