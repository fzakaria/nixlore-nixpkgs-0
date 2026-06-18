From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lore, nixos/loreserver, nixosTests.loreserver: init at 0.8.4
Date: Thu, 18 Jun 2026 01:25:01 +0000
Message-ID: <532842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532842
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is [Lore](https://lore.org/), a brand new source control from Epic Games designed to handle video games well. Since this just released earlier today, I obviously have not had a lot of time for this to bake yet, but it seems fairly straightforward so I want to get some eyes on it sooner rather than later :) I'll be trying this out on my own machines. If it delivers on its promises, it's going to be pretty awesome and I'd love to have NixOS be early to the party.

Here's the broad overview:
- Added package `lore`, which gives you the client (`lore`) and server (`loreserver`).
    - Set it up with `nix-update-script` which I believe should be sufficient. Seems to work but you know, there's only one release, so I can't really test it properly.
    - Didn't bother wiring up Oodle support. I think this is needed if anyone wants to use this with Unreal Editor for Fortnite, but since Epic says they're moving away from Oodle here and since I don't personally have any interest in this I decided against trying to handle this case. (I don't have a license for Oodle to try this anyways, which I assume you need.)
- Added `nixos/loreserver`, a basic NixOS module for setting up the server. There isn't really all that much to it.
    - For convenience, the NixOS module supports setting up a self-signed certificate. This may seem a little pointless since loreserver will generate one on-the-fly, but it seems to be ephemeral, which isn't very useful for this context.
- Added `nixosTests.loreserver`, which mostly tests a few different modalities of authentication. I ran into some issues with memory but the knobs on each VM is not very carefully tweaked so it's possible I have oversized them a bit. I'll take another pass to make sure it makes sense.

I have not tested replication but it should work if you configure it right.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/532842
base-commit: 2b7d895a0d41bb9438a4144106003b00f217a4f2
