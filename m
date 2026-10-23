From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] portable generation of configuration files
Date: Fri, 23 Oct 2026 14:13:09 +0000
Message-ID: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factor config file generation out for reuse [beyond NixOS](https://github.com/nix-community/home-manager/compare/master...KiaraGrouwstra:home-manager:picom-config-files).

Closes #564656.

Adds functions:

- `pkgs.generatedFiles`: helper to generate files, typed `{ namePrefix, extraModules } -> { type, toDirectory :: string -> attrsOf { enable, target, text, source } -> derivation }`
- `pkgs.configFiles`: a helper to generate files from a module, function typed `{ name, modules, moduleFiles, extraFileModules } -> { module, type, eval, files }`

Usage:
```nix
# NixOS
options.services.lact = lib.mkOption {
  type = lib.types.submoduleWith {
    modules = [
      (pkgs.configFiles (import ../../../../pkgs/by-name/la/lact/config-files.nix)).module
      { options.enable = lib.mkEnableOption "lact"; }
    ];
  };
};

# Any other system
(pkgs.lact.configFiles.eval { settings.daemon.log_level = "info"; }).portable.directory
```
## Evaluation cost

On a minimal system, with `lact`/`litellm`/`rspamd`/`neovim` using this, CPU time looked similar, thunks and function calls increased by less than 0.25%. With 1000 `environment.etc` entries, they increase by <1.5%. If the 408 services with a `package` and `settings` option all used it, the estimate is approximately +6.6%.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Run the tests with `nix-build pkgs/pkgs-lib/tests -A generated-files -A config-files`. The Nixpkgs manual and the NixOS manual build. With `documentation.enable = false`, a minimal system has the same toplevel derivation as on master.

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

Change, commits messages and PR assisted by Claude.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577887
base-commit: bac4bc6f000e16f4d0c5c83a1239de7b4c730dd8
