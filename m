From: "yd-null" <yd-null@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pihole-ftl: rotate all configured log files
Date: Sun, 30 Aug 2026 13:49:16 +0000
Message-ID: <558041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558041
X-GitHub-Login: yd-null
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Pi-hole FTL module configures three text log files:

- `pihole.log`
- `FTL.log`
- `webserver.log`

Its logrotate configuration currently includes only `FTL.log`. The DNS query and webserver logs are missed.

On a NixOS Pi-hole host, this was observed as an unbounded `pihole.log` (710 MB, 8.6 million lines in seven days), with the resulting file cache charged to `pihole-ftl.service`'s cgroup memory.

Configure rotation for all three files using the retention and reopen behavior from Pi-hole's upstream logrotate template:

https://github.com/pi-hole/pi-hole/blob/master/advanced/Templates/logrotate

- `pihole.log`: daily, five archives, `USR2` signal after rotation because FTL keeps the file open
- `FTL.log` and `webserver.log`: weekly, three archives; opened and closed per line, no signal needed

I verified the change by evaluating `services.logrotate.settings` for a minimal `services.pihole-ftl.enable = true` config and confirming the expected stanzas render (daily `pihole.log` with the `USR2` postrotate, weekly FTL/webserver stanzas). `nixosTests.pihole-ftl.basic` and `nixosTests.pihole-ftl.dnsmasq` pass on an x86_64-linux builder.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

Automation disclosure: this change was diagnosed and drafted with the assistance of an AI coding tool (OpenCode); I reviewed the implementation and verified the rendered module configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558041
base-commit: d13c4bddb9801c86b25016cff54949f143d75054
