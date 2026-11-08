From: "emankced" <emankced@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elephant: fix build by handling empty runtimeDeps
Date: Sun, 08 Nov 2026 18:18:14 +0000
Message-ID: <585033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585033
X-GitHub-Login: emankced
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed build issues when overriding `enabledProviders` parameter. Changing this parameter might lead to an empty `runtimeDeps` variable. If `runtimeDeps` is empty, `lib.makeBinPath runtimeDeps` in postInstall evaluates to an empty string. However, `wrapProgram --prefix` expects three more parameters, but if `runtimeDeps` is empty, only two are provided:
```
wrapProgram $out/bin/elephant \
  --prefix PATH : ${lib.makeBinPath runtimeDeps} \
  --set ELEPHANT_PROVIDER_DIR "$out/lib/elephant/providers"
```
The generated command line is broken, if `runtimeDeps` is empty.

## How to Reproduce
Override providers, so that no other runtime dependencies are required. E.g.
```
(elephant.override { enabledProviders = [ "desktopapplications" ] ; })
```
## Proposed Fix
Wrap generated PATH with double quotes. This ensures that even empty strings are encoded properly and passed as parameters. `wrapProgram` handles empty string inputs fine.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585033
base-commit: 724a769a4786f60e298912589d5005c14461d6cb
