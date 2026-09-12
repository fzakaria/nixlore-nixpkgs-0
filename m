From: "makeev" <makeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] alphai-tui: init at 0.36.0
Date: Sat, 12 Sep 2026 06:35:50 +0000
Message-ID: <562488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562488
X-GitHub-Login: makeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `alphai-tui` 0.36.0, an open-source (MIT) Bloomberg-style stock dashboard for the terminal, a single Rust binary built on ratatui: live quotes and candlestick charts next to AI-scored news, SEC Form 4 insider filings and earnings reads. Homepage: https://github.com/makeev/alphai-tui. I am the upstream author and add myself as maintainer in the first commit.

Packaging notes: `rustPlatform.buildRustPackage` with `cargoHash`, `versionCheckHook` (`alphai-tui --version` prints `alphai-tui 0.36.0`), `nix-update-script` for updates. No native build inputs were needed on x86_64-linux or aarch64-linux (TLS is rustls with aws-lc-rs, which built without cmake or pkg-config in the sandbox). The upstream test suite (495 tests) runs in `checkPhase` and passes; it needs the CA bundle from `cacert` (`SSL_CERT_FILE` in `preCheck`), and on darwin local networking for its mock servers.

Automation/AI disclosure per CONTRIBUTING.md: both commits were drafted with Claude Code (Claude Fable 5.1; the bump to 0.36.0 with Claude Opus 5.5) and carry the `Assisted-by:` trailer, and this description was drafted with the same tool. I reviewed the package expression. Earlier versions were built on x86_64-linux and aarch64-linux and the binary was run by hand; 0.36.0 was rebuilt in the sandbox on aarch64-linux against current master (495 tests pass, `versionCheckHook` finds 0.36.0).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`. (`versionCheckHook` runs as installCheck instead.)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/562488
base-commit: 1e8d9abcdcfa3e99630590209920653cc165a5dc
