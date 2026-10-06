From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dwarf-fortress-packages.dwarf-fortress_0_47_05.dfhack: use cizra fork
Date: Tue, 06 Oct 2026 10:19:15 +0000
Message-ID: <570829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570829
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What: Switch to cizra's fork
Why: The version in nixpkgs is severely out of date, and does not compile anymore (CMake version, compiler warnings-as-errors).
Why not fix the upstream: they're not accepting maintenance PRs, see https://github.com/DFHack/dfhack/pull/5893
Changelog: https://github.com/DFHack/dfhack/compare/0.47.05-r8...cizra:dfhack:v0.47.05

Tested manually via this overlay:
```nix
final: prev:
let
  packages = prev.dwarf-fortress-packages;
  original = packages.dwarf-fortress_0_47_05;

  patchedDfHack = original.dfhack.overrideAttrs (old: {
    src = final.fetchFromGitHub {
      owner = "cizra";
      repo = "dfhack";
      rev = "d61235c5ad8f9de506c9f68f54680b1bbd3b7a96";
      hash = "sha256-StyOYmBw1EenxyuiPvn+eU/o3YHAvguVXaScU4Fh75M=";
      fetchSubmodules = true;
    };
  });
in
{
  dwarf-fortress-packages = packages // {
    dwarf-fortress_0_47_05 = original.override {
      dfhack = patchedDfHack;
    };
  };
}
```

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Assisted-by: gpt-6-luna (update.rb changes)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570829
base-commit: 24149febc01640a614b51b59cfddd09e975d33ff
