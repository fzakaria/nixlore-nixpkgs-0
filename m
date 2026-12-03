From: "lunar-seal" <lunar-seal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chuckya: 0-unstable-2026-11-19 -> 0-unstable-2026-12-07
Date: Thu, 03 Dec 2026 12:40:17 +0000
Message-ID: <597046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597046
X-GitHub-Login: lunar-seal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TheEssem/mastodon/compare/0f64da10b804791bf31774201def12f684803040...e649e0580b0af64d224fcdf6ccc416d6a3dfeb2a

On 2026-12-02, the vulnerability [GHSA-5j82-r5fw-73xp](https://github.com/mastodon/mastodon/security/advisories/GHSA-5j82-r5fw-73xp) (LD-Signature forgery) has been announced.
This allows an attacker to trivially impersonate other actors.

This PR bumps chuckya to the latest commit that includes the fix.

Unfortunately, this also includes other changes, as the base is upgraded from mastodon 5.0 to 5.1:

Migrations will run. This should not be an issue, but as always, a downgrade to mastodon 5.0 is not possible without restoring an earlier database backup.

The ruby version has been pinned by upstream to an exact version.
Thus, this PR upgrades ruby 3.4 -> 4.0.10 (pinned by upstream chuckya/mastodon)
Ruby 4.0.10 is the current ruby_4_0 in nixpkgs. Just using ruby_4_0 could also work, but would be an unsupported configuration.

All other minimum versions that increased have already been satisfied before.
(node now 24+, redis now 7.2+)

If this gets merged, an open question would be what to do with chuckya on 26.11
I suggest adding the vulnerability to knownVulnerabilities

I upgraded my own instance to this, and it has been working fine/no errors appear in the logs.

Alternatives considered:
- Backport the GHSA-5j82-r5fw-73xp fix on chuckya, but this would have to be done correctly, and for all future fixes

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]. (mastodons standard.nix test)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597046
base-commit: 09afaa48c3f9a1b87c160459c53258613af7072b
