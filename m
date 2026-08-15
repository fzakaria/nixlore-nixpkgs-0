From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Sat, 15 Aug 2026 20:30:51 +0000
Message-ID: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the Traefik module to modernize it. Primary changes:
- Removed `useEnvSubst` in favor of `environmentFile`
- Rename `*ConfigOptions` and `*ConfigFile` to `*.settings` and `*.file`
- Rename `dynamic` to `routing` and `static` to `install` to remain consistent with upstream
- Introduce a new method of routing configuration, `routing.extraFiles`
- Update the NixOS tests to cover more cases
- Added documentation

_Note: I have been running an older variant of this PR on my server for the past two years without issue. It (primarily the extraFiles functionality) has worked seamlessly ever since, surviving many updates and continuing to proxy a slew of services. I have just updated the module to the version in this PR, and have not run into any issues. See the comment below._
## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [X] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [X] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

## Full changelog
### The following changes have been implemented:

- [X] Increase UDP buffer sizes to the recommended modern value, ~7.5MB
  - Changed to use `mkDefault` to match the `kubo` and `caddy` modules
- [X] Add the module refactor note to notable changes (the refactor doesn't actually break configs, except for `envsubst`)
  - [X] Add removal of `useEnvSubst` as a breaking change
- [X] Add redirects to doc/redirects.json
- Updated the NixOS tests to cover more cases
  - [X] A VM is used to test the `docker` provider
  - [X] The rest of the tests use `systemd-nspawn` containers, which are much faster. Multiple tests are run in parallel, using different configuration methods
- [X] Added documentation to the NixOS manual
  - I did my best to make this conform to the style guide, but it's by no means perfect. Suggestions are welcome
- [X] Added `mkRenamed`/`mkRemoved` option modules
- [X] Fixed the `enable` option description, which incorrectly called Traefik a web server
- [X] Updated the systemd service definition
  - See: https://github.com/traefik/traefik/blob/master/contrib/systemd/traefik.service
  - [X] Fixed the description, which incorrectly called Traefik a web server
  - [X] Added a `unitConfig.documentation` link
  - [X] Set the service type to `notify`, allowing for more accurate unit status
  - [X] Set `ProtectSystem = "strict"`
  - [X] Rename `LimitNPROC` to `TasksMax`
    - [ ] Upstream this is set to `1`, not `64` - I haven't tested if that works or not. Upstream systemd service hasn't been updated in 6 years
  - [X] Protect cgroups and kernel tunables
- [X] Add/use the `cfg.user` option
- [X] Only create user/group if it is the default value
- [X] Added `meta` attributes to the module
- [X] Renamed references to `static` and `dynamic` configuration to the new `install` and `routing` terminology
- [X] Use `settings` and `file` instead of `<method>ConfigOptions` and `<method>ConfigFile`
  - [X] Renamed all references in nixpkgs to the new values
- [X] Use `pkgs.formats.json` instead of `toml`
- [X] Add more information to `cfg.user` and `cfg.group` (matching the `redis` server options)
- [X] Add/use `supplementaryGroups` to give access to the `docker` daemon instead of setting the primary group
  - An assertion has been added to prevent this from happening, as it poses a security risk
- [X] Add instructions to the `environmentFiles` for usage in place of `envSubst`
- [X] Options directly under `routing` or `install` could be considered "vendored" options - they add extra glue to make the module feel better to use
- [X] Wherever reasonable, internal logic ("glue") have been exposed through `defaultText` or `readOnly` options
  - `install.settings` now houses most of the `mkIf` logic that adds the `file` provider
  - In order to make this work, `install.settings` is a submodule with `freeformtype`.
    - `install.file` now contains the logic to generate the install configuration from `install.settings`
    - empty lists (`[]`), attribute sets (`{}`), or null values (`null`) are now filtered out in the generation logic to allow definition of typed options with default values
- This replaces the following logic, which was only exposed through the `let ... in` block at the top of the module - it was not really documented anywhere
```nix
  dynamicConfigFile =
    if cfg.dynamicConfigFile == null then
      format.generate "config.toml" cfg.dynamicConfigOptions
    else
      cfg.dynamicConfigFile;

  staticConfigFile =
    if cfg.staticConfigFile == null then
      format.generate "config.toml" (
        recursiveUpdate cfg.staticConfigOptions {
          providers.file.filename = "${dynamicConfigFile}";
        }
      )
    else
      cfg.staticConfigFile;

  finalStaticConfigFile =
    if cfg.environmentFiles == [ ] then staticConfigFile else "/run/traefik/config.toml";
```
- [X] if services.traefik.routing.extraFiles are declared, routing.dir is **not** set, and routing.settings **is**, automatically merge contents of files.settings into routing.settings. Modules can declare `traefik.enable` options as `routing.extraFiles`, and it will work with either `routing.extraFiles` or `routing.settings`
  -  A new `readOnly` option, `routing.settingsDrv`, is used to merge everything together.

### What remains to be done:

- [ ] Optional: In addition to the nixosTests, traefik provides unit tests (see: https://doc.traefik.io/traefik/contributing/building-testing/#testing). These could be added to the package directly (as part of the check phase)

### Final Checks - just before merge
- [ ] Ensure that options referenced in documentation (option descriptions, manuals) accurately reflect the final option trees
- [ ] Probably a good idea: Manually test migration from a config with the old system to the new module
- [ ] Probably a good idea: test the new system with an actual config (I can do this since I'm already using the option interface from the original PR, which is largely unchanged). This should hopefully catch any issues with a more complex system that the tests may not have
- [ ] Possibly a good idea: write a brief history of this and previous PRs for historical purposes
- [ ] Thorough review by a third party (not previously involved with this PR) as a sanity check (once everything is ready to merge)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/553100
base-commit: d7685e76efea244f9dd39fef5367cc735894dd1f
