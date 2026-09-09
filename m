From: "etrobert" <etrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ankama-launcher: 3.14.14 -> 3.15.5
Date: Wed, 09 Sep 2026 19:27:20 +0000
Message-ID: <561705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561705
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the launcher failing at startup: 3.14.14 finds Ankama's newer release and tries to self-update by rewriting `$APPIMAGE`, which does not exist for an extracted AppImage.

```
[AUTO_UPDATER] An update is available
[1015 AUTO_UPDATER] error, Error: APPIMAGE env is not defined
[1074 MAIN] A fatal error occurred (unhandled rejection)
```

It reaches the UI but with a blocking "An anomaly has occurred. The Launcher needs to be restarted." modal. With 3.15.5 the same check logs `[MAIN] Autoupdater update is not available` and it starts normally. `release-26.05` is affected too, so this may want a backport.

The Wayback Machine archives the download URL again (see #474164), so this takes a 2026-09-09 snapshot as the package comment describes.

Reopens #561673, which I accidentally closed by force-pushing its branch (GitHub then refuses to reopen). Same change; no review had happened there.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux — n/a, `meta.platforms` is `x86_64-linux` only
  - [ ] aarch64-darwin — n/a, `meta.platforms` is `x86_64-linux` only
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. — n/a, none for this package
  - [ ] [Package tests] at `passthru.tests`. — n/a, none defined
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. — n/a, not a library change
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. — n/a, neither
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. — n/a
  - [ ] Module update: when the change is significant. — n/a
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

This pull request summary was written with Claude Code (claude-opus-5), as was the commit; both were reviewed before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561705
base-commit: 8197304da9f8ac84619b92a8d291fc5e916acac3
