From: "ashen-dawn" <ashen-dawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/mediawiki: fix error from wfGetDB being removed
Date: Wed, 23 Jul 2025 02:24:25 +0000
Message-ID: <427623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427623
X-GitHub-Login: ashen-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MediaWiki 1.44 has removed the wfGetDB function, so the init script can no longer use it (since the package was updated in #424259).  This causes the `mediawiki-init` service to fail to set up the database schema, so new wikis cannot be created

In the process this also gives a confusing error, "Can not upgrade from versions older than 1.35", as the schema update script is still run but on an empty database

Also fixes a warning that shows up about calling maintenance scripts directly, which was deprecated in 1.40

Closes #336773

- Relevant section in the release notes for `wfGetDB` being removed: https://www.mediawiki.org/wiki/Release_notes/1.44#Breaking_changes_in_1.44

- Relevant section in the release notes for how to call maintenance scripts: https://www.mediawiki.org/wiki/Release_notes/1.40#Upgrading_notes_for_1.40

I'm not familiar with how to run the nixOS tests but I did manually verify that the `mediawiki-init` service successfully identifies the table doesn't exist and runs the install script, both on 1.44.0 (as is currently on master) and with 1.43.2 (currently on nixos-25.05)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427623
base-commit: 80d5efcc1c78068c47f6aa3b4c0ebb44db503678
