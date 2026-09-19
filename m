From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nar-serve: 0.8.1 -> 0.9.0, fix license and `domain`, add `maxConcurrency` and `metricsAddress`
Date: Sat, 19 Sep 2026 08:12:27 +0000
Message-ID: <564819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564819
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/numtide/nar-serve/releases/tag/v0.9.0

Adds `services.nar-serve.maxConcurrency` and `services.nar-serve.metricsAddress`, which the program has read since 0.8.0, and gives the unit the `domain` the module already declares. The NixOS test covers all three.

Each commit stands alone, thus any one of them can go without a change to the others:

- `nar-serve: 0.8.1 -> 0.9.0` -- 0.9.0 answers a missing path, a directory page, a symlink and a `HEAD` from the `.ls` listing of the cache, thus these no longer fetch the NAR.
- `nar-serve: set the license to Apache-2.0` -- the `LICENSE` file in the source is Apache-2.0, the package said MIT.
- ``nixos/nar-serve: pass `domain` to the service`` -- the option was declared, but the unit never got `DOMAIN`, thus the option did nothing.
- ``nixos/nar-serve: add `maxConcurrency` and `metricsAddress` options`` -- `maxConcurrency` bounds how many requests walk an archive at the same time, which is what bounds the CPU use of the service. `metricsAddress` starts a second listener for the Prometheus metrics.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Assisted-by: Claude:claude-fable-5-1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564819
base-commit: ec29f764b15c1d31b421da38d721d54549c056ba
