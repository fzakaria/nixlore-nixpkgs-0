From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_lib/types:_fix_either_lazy_value_regression_in_case?= =?utf-8?q?_of_non-matching_v=E2=80=A6?=
Date: Sat, 30 Aug 2025 09:21:48 +0000
Message-ID: <438558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438558
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/438459 a regression introduced by #391544

cc @eclairevoyant feel free to test and approve if this solves your problem.

Example of the warning
```nix-repl
nix-repl> nixos.config.services.printing.cups-pdf.instances.pdf.settings
evaluation warning: See https://github.com/NixOS/nixpkgs/issues/438825. If you are the maintainer of this module please fix the followin issue:
                    The option `services.printing.cups-pdf.instances.pdf.settings` is neither a value of type `signed integer or string or absolute path` nor `package`, Definition values:
                    - In `example.nix':
                        {
                          UserUMask = "0033";
                        }
{
  AnonDirName = "/var/spool/cups-pdf-pdf/anonymous";
  Anonuser = "root";
  GhostScript = "/nix/store/lin169x3s56razcp2j6z31nic7h1m07s-ghostscript-with-X-10.05.1/bin/gs";
  Out = "/var/spool/cups-pdf-pdf/users/\${USER}";
  Spool = "/var/spool/cups-pdf-pdf/spool";
  UserUMask = "0033";
}
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/438558
base-commit: 6cfbaf0be9248c3695d09f6bb949426ce8a1f1c8
