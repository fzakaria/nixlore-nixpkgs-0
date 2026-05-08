From: "ranidspace" <ranidspace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ryubing: migrate to forgejo
Date: Fri, 08 May 2026 18:58:15 +0000
Message-ID: <518159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518159
X-GitHub-Login: ranidspace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Ryubing has migrated from Gitlab to Forgejo](https://blog.ryujinx.app/migration-to-forgejo/)

This PR switches out FetchFromGithub to FetchFromForgejo, and changes the updater script to fit with the Forgejo API and new repository name.

The hash didn't change, so I believe the package should still work as it did before, but I tested it a bit anyway, and it was fine.

Currently, the updater script doesn't work. It only fetches the previous 50 tagged commits (gitlab only fetched 20), and the most recent non-canary version was over 140 tags ago, however I have tested both commands outside of the script, and they work.

The next release of Ryubing will need to be manually updated anyway due to updating dotnet and SDL major versions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518159
base-commit: 21723e75b58c95e6c5cf900bfbfeedcb14eb1049
