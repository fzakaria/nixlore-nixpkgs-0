From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/getty: allow disabling
Date: Sat, 27 Jun 2026 07:09:47 +0000
Message-ID: <535928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535928
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/480686 made getty unconditional, fixing  several bugs and bad interactions. This imposes no runtime costs due to lazy  systemd-based activation, but it does drag getty and its closure in to images.  For many NixOS installations, this is fine - they want console login and such  anyway - but it's a burden on lights-out containers aiming for minimal image  sizes.

This change adds a new configuration knob to totally disable getty for these  sorts of headless/lights-out/appliance-style set-ups. The option's description  is deliberately made stern to hopefully dissuade anyone from toggling it if  their system isn't in that class. As the option defaults to enabling getty,  there should be no behaviour change for anyone not explicitly opting themselves  in - hopefully with full knowledge of the consequences.

My local testing chopped a whole 15% off one of my images by being able to  remove getty (the big contributor being util-linux and its friends), and that's  just for one random image - others might be even bigger relative gains. I think  that's more than enough to justify this configuration knob.

I had a look for uses of getty in NixOS to see if anywhere wanted to either  have a hard dependency on getty and hence explicitly enable it (so that weird  configurations get picked up at evaluation time rather than runtime) or disable  it. The use sites fall into two categories:

0. Virtualised set-ups that wire up units to getty listening on ttyS0. These  probably don't want a hard dependency: it's reasonable to run these lights-out,  and just disabling getty will DTRT here.

1. `modules/profiles/headless.nix`, which disables some of the getty units.  This _could_ instead disable getty as a whole, but that might break e.g.  `machinectl shell`, and I can imagine set-ups where you want that even without  console login, so I have left it alone. Maybe someone else feels differently  and more strongly, and then that someone else can put together a PR and argue  their case.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/535928
base-commit: aa3f34806fdbc5033064b1539633a9fff019a233
