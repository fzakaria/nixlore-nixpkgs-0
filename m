From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rsshub: 0-unstable-2026-07-05 -> 2026.10.15-8431.b4a7c36
Date: Fri, 09 Oct 2026 16:08:39 +0000
Message-ID: <572172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572172
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Update RSSHub to its new upstream release and follow GitHub releases instead of master snapshots, so automated updates use published versions.
- Fix the route-generation patch for the new upstream registry and avoid generating route metadata twice, restoring sandboxed builds after the previous update failed to apply the patch.

Upstream release: https://github.com/DIYgod/RSSHub/releases/tag/v2026.10.09-5117089
Previous automated update failure: https://nixpkgs-update-logs.nixos.org/rsshub/2026-09-30.log

## Validation and remaining review

- `nix-build -A rsshub --no-out-link` succeeded on x86_64-linux.
- `nixpkgs-review` succeeded against the parent revision: 1 package built (`rsshub`) on x86_64-linux. The final commit only adds the release link to the reviewed commit message.
- Started the installed executable and checked `/healthz` (200, `ok`), `/` (200), and `/rsshub/routes/en` (200, valid RSS containing 3942 items).
- `nixfmt --check` and `git diff --check` passed.
- The pnpm dependency hash was calculated using a predownloaded store after network stalls. An independent clean-fetch reproducibility check has not been completed.
- Multiple releases on the same day are ordered by their hash suffix by nix-update. This intentionally keeps the standard updater: it may skip subsequent same-day releases, but newer dates still take precedence.
- No `passthru.tests` are defined. Other platforms have not been built.

```text
$ nix-build -A rsshub --no-out-link
/nix/store/6s5krys5kvr016va8jb3zcfniycxrjcv-rsshub-2026.10.09-5117089

$ PORT=17890 /nix/store/6s5krys5kvr016va8jb3zcfniycxrjcv-rsshub-2026.10.09-5117089/bin/rsshub
Local HTTP requests (Node.js http client):
GET /healthz          -> 200, ok
GET /                -> 200, welcome page
GET /rsshub/routes/en -> 200, RSS with 3942 items
```

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation disclosure

Crush with gpt-6.1-sol assisted with the packaging changes, testing, review, commit message, and this PR description. The commit includes an `Assisted-by:` trailer.

💘 Generated with Crush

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
GitHub: https://github.com/NixOS/nixpkgs/pull/572172
base-commit: f5ea6bc44a39b96791af1bee46100a159fa34046
