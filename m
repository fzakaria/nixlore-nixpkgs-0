From: "jnclark" <jnclark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zabbix.web-service: init multiple versions
Date: Sun, 08 Mar 2026 03:08:02 +0000
Message-ID: <497779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497779
X-GitHub-Login: jnclark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This introduces the `zabbix-web-service` package, as `zabbix{,60,70,74}.web-service`, using the existing nixpkgs zabbix packaging structure. `zabbix-web-service` is used for generating and sending scheduled reports within zabbix.

Following the packaging structure, it introduces several versions,

- zabbix60.web-service: 6.0.46
- zabbix70.web-service: 7.0.27
- zabbix74.web-service: 7.4.11

Importantly, this introduces just the package with an eventual goal of a module (or module option) to run the web service.

For testing, I have successfully built all the above variants, and run the zabbix70 and zabbix74 versions (with chromium in path) to generate a sample report from a zabbix70 server/web.

Upstream documentation:
- https://www.zabbix.com/documentation/current/en/manual/concepts/web_service
- https://www.zabbix.com/documentation/current/en/manual/appendix/install/web_service
- https://www.zabbix.com/documentation/current/en/manual/config/reports

## Things done

- Built on platform:
  - [X] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/497779
base-commit: 65337ce6adbaa7e2a455f8f6833c4195249b210d
