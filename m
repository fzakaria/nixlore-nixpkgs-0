From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/modules/steve: init
Date: Sat, 28 Nov 2026 16:52:26 +0000
Message-ID: <594632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594632
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the MVP for #314888  — depends on #594615 and #594625.

This allows one to enable the system wide jobserver and automatically inject it and advertise it into Nix builds. Doing so on a build farm lead to happy outcomes.

Is this the end point? steve suffers from a couple of issues, namely:

1. do not abort when a client vanish (`processes.at` throws in a libevent callback)
2. it writes on stderr from the event loop on client death which can and will lead to deadlocks
3. could be optimized with a pidfd → pid index rather than scanning every client
4. can attain a state where `state->tokens <= 0` due to `min-jobs` processing
5. and more I figured out through this journey of productionalizing The Steve.

Stay tuned for future improvements to steve.

## Little story of jobservers

@pennae are the original authors of the jobserver idea in NixOS in #143820 in 2021..
I worked with them and made #314888 but we were busy with other things, like building a better Nix interpreter and I was no longer interested in contributing in nixpkgs due to the lack of serious governance to say it politely.

Michał Górny from Gentoo wrote, in 2025, https://blogs.gentoo.org/mgorny/2025/11/30/one-jobserver-to-rule-them-all/ and mentioned the NixOS jobserver work and made steve while mentioning the existence of https://codeberg.org/amonakov/guildmaster.

It's 2026 and 80 % of the hard work has been done (convincing our dear upstreams to adopt a certain jobserver API shape).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. (still building after a couple of changes)
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/594632
base-commit: 61bd54a95a2de5e8be89667b9b1cc2e9c62b7d2f
