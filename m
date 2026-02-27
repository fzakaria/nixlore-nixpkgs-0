From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/cli: add toCommandLineString and toCommandLineStringGNU functions
Date: Fri, 27 Feb 2026 17:14:05 +0000
Message-ID: <494876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494876
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
lib/cli: add toCommandLineString and toCommandLineStringGNU functions

Add the toCommandLineString and toCommandLineStringGNU functions
complementary to toCommandLineShell and toCommandLineShellGNU,
leveraging the underlying toCommandLine construction without escaping
values:

    lib.cli.toCommandLineStringGNU { } {
      seed = ''"$(( RANDOM % 256 ))"'';
    }

Link: 73e8a483e6ba ("lib/cli: add toCommandLine")
```

This implements the https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2442469490 suggestion.

CC: @gabyx, @h7x4, @hsjobeki, @lukaswrz

## Changelog

### v1: https://github.com/NixOS/nixpkgs/commit/b2113b498e84a3b3a14557843689daef8c19d7df

- Drop `[PATCH 2/2] lib/cli: add toCommandLineStandard{,Shell,String}`, following https://github.com/NixOS/nixpkgs/pull/494876#discussion_r2865934599.
- Add `toCommandLineStringGNU` function.
- Update function documentations.

### v0: https://github.com/NixOS/nixpkgs/commit/e033d6aa6856c7a75bb6866dd7f98f4cc9528f14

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
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/494876
base-commit: dedeca4120ce6e82ecc59c01db8a6333fe412d1f
