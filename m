From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.DBDOracle: fix darwin build
Date: Thu, 15 Oct 2026 13:33:36 +0000
Message-ID: <574460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574460
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DBD-Oracle 1.83 adds an rpath to ORACLE_HOME on Oracle.bundle. This causes a duplicate path issue when `postBuild` makes `install_name_tool` fail with "would duplicate path".

https://github.com/perl5-dbi/DBD-Oracle/pull/129

Assisted-by: Claude-Code

Issue was discovered when reviewing changes from https://github.com/NixOS/nixpkgs/pull/509869#pullrequestreview-5533522885

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
```bash
> NIXPKGS_ALLOW_UNFREE=1 nix-build -A perlPackages.DBDOracle
/nix/store/0mq28csy7p1krjl4aqxzzcc045m4nsxw-perl5.42.3-DBD-Oracle-1.83
```
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
```bash
> otool -l "$(find -L result -name Oracle.bundle)" | grep -A2 LC_RPATH | grep oracle-instantclient
NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=. -p "perl.withPackages (p: [ p.DBDOracle ])" \
  --run 'perl -MDBD::Oracle -e "print qq(DBD::Oracle \$DBD::Oracle::VERSION loaded\n)"'
         path /nix/store/hr9avy5i139845s1z35sfz3zb3n2v1hm-oracle-instantclient-23.3.0.23.09-lib/lib (offset 12)
DBD::Oracle 1.83 loaded
```
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
```bash
> NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#nixpkgs-review -- pr 574460 --no-shell --print-result               

================================================================================
PR #574460: perlPackages.DBDOracle: fix darwin build
================================================================================
Author: 81reap
Branch: 81reap:perl.obdc.darwin -> NixOS:master
State: open
Status: Draft

[...]

--------- Report for 'aarch64-darwin' ---------
1 package built:
perlPackages.DBDOracle

Logs can be found under:
/Users/praybh/.cache/nixpkgs-review/pr-574460-2/logs

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574460`
Commit: `0acf0cb2740aa7ddb182787d15ec794dd4597742`

---
### `aarch64-darwin`
<details>
  <summary>:white_check_mark: 1 package built:</summary>
  <ul>
    <li>perlPackages.DBDOracle (perl5Packages.DBDOracle)</li>
  </ul>
</details>


$ git worktree remove -f /Users/praybh/.cache/nixpkgs-review/pr-574460-2/nixpkgs
```
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574460
base-commit: 7f3165dc6c1df4ba5de2a0e8b434f3dfc473626b
