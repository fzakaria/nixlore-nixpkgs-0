From: "emzbtw" <emzbtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glance: 0.8.6 -> 0.8.7
Date: Sat, 17 Oct 2026 12:45:00 +0000
Message-ID: <575239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575239
X-GitHub-Login: emzbtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the glance dashboard from 0.8.6 to 0.8.7. Upstream release notes: https://github.com/glanceapp/glance/releases/tag/v0.8.7

The main fix is the Reddit widget, which stopped fetching data after Reddit's API changes. Note from upstream: the Reddit widget's `search` property now requires `app-auth` to be configured. Other fixes cover the AdGuard Home DNS stats widget, relative links in the RSS widget and the `mountpoint:info` command, and authentication request bodies are now capped at 512 KB.

`go.mod` and `go.sum` are unchanged between v0.8.6 and v0.8.7, so `vendorHash` stays the same and only the `src` hash changes. Go is still 1.27.1, so `buildGo127Module` stays.

Diff: https://github.com/glanceapp/glance/compare/v0.8.6...v0.8.7

PR description drafted with Claude Code (claude-opus-5-5) and reviewed by me. The package change was produced by `nix-update`.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. (nixosTests.glance is attached via `passthru.tests` and will run in CI; not run locally)
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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

Verified locally:
```
nix-update glance --commit --build
./result/bin/glance --version
# v0.8.7
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575239
base-commit: 557f48e5754a84062df4437ad7988cfe6c0dc4f3
