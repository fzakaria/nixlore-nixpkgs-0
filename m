From: "m-ober" <m-ober@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] strichliste: fix config keys, fix config reload, optimize autoloader
Date: Tue, 02 Jun 2026 15:03:39 +0000
Message-ID: <527170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527170
X-GitHub-Login: m-ober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Config fixes

- transaction -> transaction**s**
- account.lower|upper -> account.**boundary**.lower|upper

### Stale cache on config change

An updated config (strichliste.yaml) is currently not picked up by the service.

Thus, `restartTriggers = [ settingsFile ];` was added to the systemd service. The service now also clear the cache of the application via `preStart`. Clearing the cache is also important when the backend version changes.

The service also got `RemainAfterExit = true`, because `nixos-rebuild ... switch` seems to only restart active units (without this line, the service is marked as inactive/dead).

### Optimized Autoloader

By default, `buildComposerProject2` does not generate an [optimized autoloader](https://getcomposer.org/doc/articles/autoloader-optimization.md) and also does not offer any setting to enable it (as far as I can see). I don't think adding `"classmap-authoritative": true` to the upstream composer.json is a good solution because then this setting would always be enabled, even during development.

Thus, I added a `postBuild` step to generate an optimized autoloader.

### Composer strict validation

The upstream composer.json passes strict validation since the 2.1.0 release, so set `composerStrictValidation` to `true`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/527170
base-commit: 35a8dad3f3ba48e1fcadf50e7126b13975bca2df
