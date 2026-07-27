From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sssd: fix broken host keytab renewal
Date: Mon, 27 Jul 2026 09:15:56 +0000
Message-ID: <546219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546219
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SSSD uses the `adcli` command to renew the host keytab, however, the mechanism by which it discovers `adcli` changed over SSSD versions. This commit fixes the discovery so that SSSD knows where to find the `adcli` executable file.

Also, remove long-stale configure script args:

- Version 2.10.0 was the first release in which the `--with-semanage` `./configure` switch was removed; it is now fully covered by `--with-selinux` (0a254e4341d886c68394019fa610a67492f14fce).
- Version 2.6.0 was the first release in which the `-with-nscd` `./configure` switch was dropped (3e94b64daa7638fb53e3f527d4308d9d1875c517). Subsequently, version 2.11.0 was the first release in which the `--with-nscd-conf` `./configure` switch was then also dropped (5e16c957f212f7f71ed9e34a7f0dfab5f4350d6d).

We should backport this to 26.05 too, IMHO. I'm seeing AD enrolled machines falling out of the AD due to the lack of renewal.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/546219
base-commit: 34ca302a9572963c02e385c056be37c85ff51b77
