From: "etrobert" <etrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ankama-launcher: 3.15.5 -> 3.15.10
Date: Mon, 26 Oct 2026 14:09:08 +0000
Message-ID: <579240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579240
X-GitHub-Login: etrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ankama now serves 3.15.10, so 3.15.5 fails its self-update on startup the same way 3.14.14 did in #561705:

```
[AUTO_UPDATER] An update is available
[1015 AUTO_UPDATER] error, Error: APPIMAGE env is not defined
[1074 MAIN] A fatal error occurred (unhandled rejection)
```

With 3.15.10 it logs `[AUTO_UPDATER] Has checked for updates true` and starts normally. The 2026-11-02 Wayback Machine snapshot's sha512 matches the one in Ankama's [`latest-linux.yml`](https://launcher.cdn.ankama.com/installers/production/latest-linux.yml). The URL uses the `id_` suffix because without it the Wayback Machine currently redirects to the older 3.15.9 capture.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux — n/a, `meta.platforms` is `x86_64-linux` only
  - [ ] aarch64-darwin — n/a, `meta.platforms` is `x86_64-linux` only
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`. — n/a, none defined
  - [ ] [NixOS tests] in [nixos/tests]. — n/a, none for this package
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. — n/a, not a library change
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. — n/a, neither
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module. — n/a
  - [ ] Module update: when the change is significant. — n/a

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

This pull request summary was written with Claude Code (claude-opus-5-5), as was the commit; both were reviewed before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579240
base-commit: 8cb8f896983571463db567ccfe6c98925afef48d
