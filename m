From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glances: 4.3.3 -> 4.5.0.5
Date: Tue, 10 Feb 2026 19:23:38 +0000
Message-ID: <489172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489172
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

supersedes https://github.com/NixOS/nixpkgs/pull/470558.
Some tests are failing because of the nix sandbox (I believe?) and two because of a bug in the test itself, so they are ignored.

otherwise, the release notes are here: https://github.com/nicolargo/glances/blob/develop/NEWS.rst

However, to note:
-  ~~currently, there is a bug preventing glances from starting, when not disabling the new npu plugin for some AMD CPU users: https://github.com/nicolargo/glances/issues/3425~~
- the nixpkgs dependency on pysnmp is of version 7.1.x, while glances specifically pins version <=6.2.0 (6.1.4 being the newest): https://github.com/nicolargo/glances/issues/2874
	- this currently breaks the snmp features of glances, but I did not feel comfortable overriding the dependency to pin it to 6.1.4
	- happy to hear feedback on how this should/could be done
- I do not know why in the above linked PR @qubitnano added webdriver-manager, since it is only listed as a dev dependency, but maybe I overlooked something. Also happy to hear feedback about this.
- we do not have Docker as a dependency. Does that mean, that glances won't be able to provide information about docker containers? Maybe this should be changed? idk

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/489172
base-commit: d69b492008fb056e5fba2a2dc3c4bfbdaa08e3ca
