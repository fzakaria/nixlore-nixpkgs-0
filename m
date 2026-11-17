From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.05] youtrack: 2026.2.17765 -> 2026.2.19656
Date: Tue, 17 Nov 2026 00:23:10 +0000
Message-ID: <589254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589254
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports #578573 (merged 2026-11-08, commit `e8aeb95d12`) to `release-26.05`.

`release-26.05` still carries `youtrack` `2026.2.17765`, which is affected by the security issues tracked in:

- #569361 — youtrack: security issues < 2026.2.19422
- #568911 — youtrack: security issues < 2026.2.19197
- #561157 — youtrack: security issues < 2026.2.18788

Addresses #569361, #568911 and #561157. (They should be closed once this lands on `release-26.05`; kept as "Addresses" so the tracker issues are not auto-closed before the backport merges.)

This is a direct cherry-pick of the master bump:

- `version` → `2026.2.19656` (the current `Release` build in JetBrains' update feed, https://www.jetbrains.com/youtrack/update.xml, ≥ all three fix versions)
- `imageDigest` → digest for the `2026.2.19656` image
- `hash` → updated for the matching source

No other changes. None of the 1,976 commits merged into `release-26.05` since the cherry-pick base touch `pkgs/by-name/yo/youtrack/`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Evaluated `youtrack.version` and built the package on x86_64-linux: `/nix/store/33ypxcvlsk70ph8m4w6k0s7cblpm1l9x-youtrack-2026.2.19656`
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`. (covered by the master build's runtime smoke test: youtrack serves HTTP 200 on `127.0.0.1:8080`; derivation content is identical apart from version/digest fields)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## Note for reviewers

Security release backport. Please apply the appropriate backport/security workflow labels (e.g. `4.workflow: backport`, `1.severity: security`) — as a non-committer I cannot set them.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: OpenCode (Inkling 2 Small Free) — summary and cherry-pick produced with assistance, reviewed by @shahzadp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589254
base-commit: f68407657ad294471eb4b2e65d193df26edf729f
