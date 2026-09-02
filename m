From: "mmanciop" <mmanciop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/opentelemetry-collector: validate configs built from settings
Date: Wed, 02 Sep 2026 09:06:40 +0000
Message-ID: <559055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559055
X-GitHub-Login: mmanciop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `opentelemetry-collector` package, `validateConfigFile` defaulted to `isStorePath cfg.configFile`, which is false whenever the configuration comes from `settings`, because `configFile` is then null. So the validation added in #392701 never applied to the idiomatic way of configuring the service.

A configuration generated from `settings` is always a store path and is therefore always available at build time. Only a `configFile` pointing outside the store is not, which is what the original guard was protecting against.

Flipping the default, by itself, would break configurations that inject secrets through confmap providers: `otelcol validate` would resolve `${file:...}` and `${env:...}` references, and those are not readable in a build sandbox, failing with an error like:

```
  Error: failed to get config: cannot resolve the configuration: unable to
  read the file file:/var/lib/secrets/dash0-token: open
  /var/lib/secrets/dash0-token: no such file or directory
```

This commit introduces the `validateConfigOverrides` option, that passes `--set` arguments to `validate` only. `--set` takes precedence before resolution, so the affected property can be replaced with a literal for validation while the deployed configuration keeps the provider reference.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [X] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [X] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/559055
base-commit: ab2c1b9ed105fea891a6b914c445071fd9df822d
