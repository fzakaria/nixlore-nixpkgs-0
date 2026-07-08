From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/locate: remove bash wrapper from systemd
Date: Wed, 08 Jul 2026 13:30:50 +0000
Message-ID: <539609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539609
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a few reasons this is useful:

- it makes it easier to override the unit temporarily with, say,
  `systemctl edit --runtime update-locatedb.service` because you can see
  the actual command that's in use -- this was my initial motivation
- it removes an unnecessary layer of indirection when systemd executes
  the updatedb command
- it permits using locate with a bashless image
- not strictly necessary -- we could have done this with the bash script
  as well -- but the change is a chance to make sure every argument is
  properly escaped

In passing, update the type for the `services.locate.output` to
`externalPath`.  This prevents specifying a path in the Nix store to
house the locate database, since updatedb is never going to be able to
rewrite the database when running as a systemd unit.  We could revert
this if we somehow find a way and a use case for having the database
created while building a NixOS image, but that seems unlikely to me.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux *specifically, built `config.system.build.etc` with the tip of this branch as nixpkgs for one of my systems, and verified the unit looks as I expected*
  - ~[ ] aarch64-darwin~ *not applicable*
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] *specifically, `nixosTests.locate`*
  - ~[ ] [Package tests] at `passthru.tests`~ *not applicable*
  - ~[ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality~ *not applicable*
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- ~[ ] Tested basic functionality of all binary files, usually in `./result/bin/`~ *not applicable*
- Nixpkgs Release Notes
  - ~[ ] Package update: when the change is major or breaking~ *not applicable*
- NixOS Release Notes
  - ~[ ] Module addition: when adding a new NixOS module~ *not applicable*
  - ~[ ] Module update: when the change is significant~ *not applicable*
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs
- [x] Follows the [automation/AI policy]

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539609
base-commit: f499ec3e1b118a9d3eae650d58e3ca13cc08310f
