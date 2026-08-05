From: "deadbaed" <deadbaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [26.05] opencloud{,-web}: 7.0.0 -> 7.2.0
Date: Wed, 05 Aug 2026 15:45:48 +0000
Message-ID: <549569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549569
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opencloud-eu/opencloud/compare/v7.0.0...v7.1.0

Changelog: https://github.com/opencloud-eu/opencloud/blob/v7.1.0/CHANGELOG.md (cherry picked from commit 3b4b66aa34551bbb1762b75042dade6dd31f685f)

This is the first time I am attempting to do a manual backport, I followed the instructions given in https://github.com/NixOS/nixpkgs/pull/529410 when the automatic backport failed.

Ran `nix-build -A opencloud`, and it built fine, but an error came (related to cgroups) because I do not have a linux machine nearby, only my darwin laptop.
```
checkPhase completed in 3 minutes 52 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-83416-3241002432/ in /nix/store/z53y9kalq9vzza2mbvd0i6xclblw9mm6-opencloud-7.1.0...
patching script interpreter paths in /nix/store/z53y9kalq9vzza2mbvd0i6xclblw9mm6-opencloud-7.1.0
stripping (with command strip and flags -S) in  /nix/store/z53y9kalq9vzza2mbvd0i6xclblw9mm6-opencloud-7.1.0/bin
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 7.1.0 in the output of the command /nix/store/z53y9kalq9vzza2mbvd0i6xclblw9mm6-opencloud-7.1.0/bin/opencloud version
2026/08/05 17:18:10 ERROR failed to set GOMEMLIMIT package=github.com/KimMachineGun/automemlimit/memlimit error="failed to set GOMEMLIMIT: cgroups is not supported on this system"
Version: 7.1.0+nixos
Edition: dev
Compiled: 1970-01-01 00:00:00 +0000 UTC

could not list services: Failed to connect to NATS Server: nats: no servers available for connection
Error: Failed to connect to NATS Server: nats: no servers available for connection
Usage:
  opencloud version [flags]

Flags:
  -h, --help            help for version
      --skip-services   skip service listing

Failed to connect to NATS Server: nats: no servers available for connection
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/z53y9kalq9vzza2mbvd0i6xclblw9mm6-opencloud-7.1.0
```
I also saw https://github.com/NixOS/nixpkgs/issues/543956 requesting to update to 7.3.0 on stable, but I do not know if it is better to apply the backport first and update to 7.3.0 in another PR, or do everything at once.

Please let me know if I did something wrong.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549569
base-commit: 8b8c811c7c2541c30382c5de7ed26be055569c60
