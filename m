From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ups: update systemd service dependencies
Date: Mon, 16 Nov 2026 03:58:03 +0000
Message-ID: <588879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588879
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was troubleshooting a race condition with my upsd listen options (it was trying to bind to an address before it was assigned), and I started investigating the service dependencies for the module. I noticed that `upsd` had an After attribute for `network.target`, but no corresponding Wants or Requires attribute, meaning it won't actually wait for the target. While addressing that one, I noticed the dependencies between services in the module all seemed to be backwards. For example, `upsdrv` is marked as After `upsd`, despite `upsd` requiring the drivers to be loaded (even if `upsd` can handle delayed loading of the drivers, there's no reason the drivers should be "After" the daemon).

I ended up referencing the upstream service templates for [`upsmon`], [`upsd`], and [`upsdrv`], and applying the same dependencies here as are applied there. (Note that the upstream services use different names than the services declared here, though they have aliases for the names used here (except for `upsdrv`, which is defined as an instantiated service instead)). Some of these changes may not be 100% required due to implicit dependencies (eg. I'm not sure the references to `local-fs.target` are required), but adding them here helps keep it consistent with any upstream expectations. These changes here should make the service startups more consistent, and avoid errors / warnings from the different services initializing in the wrong order.

[`upsmon`]: https://github.com/networkupstools/nut/blob/0e051f9f6853e9ae0087b388b70840c9651a5eed/scripts/systemd/nut-monitor.service.in
[`upsd`]: https://github.com/networkupstools/nut/blob/0e051f9f6853e9ae0087b388b70840c9651a5eed/scripts/systemd/nut-server.service.in
[`upsdrv`]: https://github.com/networkupstools/nut/blob/0e051f9f6853e9ae0087b388b70840c9651a5eed/scripts/systemd/nut-driver%40.service.in

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all ~~binary files, usually in `./result/bin/`~~ services.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/588879
base-commit: 07b383c9d5f02bf2406bc98099c6aec83089621e
