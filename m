From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.modules: allocate less when merging modules
Date: Thu, 22 Oct 2026 09:21:29 +0000
Message-ID: <577256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577256
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Push computing around to avoid unnecessary work.

mergeModules' was building `pushedDownDefinitionsByName` over every attribute of every module's config, at every level of the option tree. But only the names that recurse into mergeModules' use it.

This code moves it to on-demand instead.

Benchmark:

NixOS server config (openssh, nginx, postgresql, printing, docker), evaluating `config.system.build.toplevel.drvPath` with Nix 2.34.8:

| metric         | before    | after     | change |
|----------------|-----------|-----------|--------|
| nrThunks       | 7595091   | 7412445   | -2.4%  |
| values         | 11701755  | 11253923  | -3.8%  |
| function calls | 5003164   | 4785194   | -4.4%  |
| GC total bytes | 667036816 | 647275920 | -3.0%  |
| wall time      | 2.224 s   | 2.176 s   | -2.2%  |

Wall time is the mean of 15 hyperfine runs.

Minimal NixOS (profiles/minimal.nix): thunks -2.7%, values -4.3%, function calls -4.6%.

Parity checks:
- the toplevel drvPath is identical with `documentation.nixos.enable = false` (the manual copies the nixpkgs source, so it changes with any edit to lib/);
- the options.json of the server config is byte-identical;
- `loc`, `declarations`, `declarationPositions` and `options` of all options are identical;
- lib/tests/modules.sh and lib/tests/release.nix pass.

Assisted-by: Claude Code (claude-opus-5)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577256
base-commit: 275c14265de58e0f697664c62f6f4fbdf421c663
