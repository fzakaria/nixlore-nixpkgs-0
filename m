From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] music-assistant: 2.8.7 -> 2.9.4
Date: Mon, 29 Jun 2026 15:38:24 +0000
Message-ID: <536704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bad rebase in #523179, so here we go again ...

# TODO

- [x] decide how to handle providers that enable themselves which are shown in the UI as "require attention, reconfigure" and that log many errors https://github.com/music-assistant/server/blob/2.9.0b13/music_assistant/constants.py#L1028-L1035
	- They also seem to ignore our patch that prints ``RuntimeError: Configure smart_fades in `services.music-assistant.providers` to install the required dependencies.``
	- List of them that would cause issues as they require extra deps:
		- airplay
		- chromecast
		- dlna
		- sonos (only when found via mdns)
		- bluesound (only when found via mdns)
		- heos (only when found via mdns)
		- party (no deps)
		- smart_fades
	- We probably need to patch this
- [x] How to handle default enabled providers that cannot be disabled?
	- Should the update_provider.py script generate those? Probably, but I have no idea how to do that.
		- it seems like we must enable all providers unconfigurable that set allow_disable: false and builtin: true
	- Alternatively: write them into the package.nix passthru
	- list of them:
		- builtin (no deps)
		- sendspin (aiosendspin, av, aiosendspin.optional-dependencies.server)
		- sync_group (no deps)
		- universal_player (no deps)
		- musicbrainz (no deps)
		- loudness_analysis (no deps)
	- My suggested solution is the new builtins list of providers.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/536704
base-commit: 38cabf027ce07b5854a95059c5ab23e888f0085d
