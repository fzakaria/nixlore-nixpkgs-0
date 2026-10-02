From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] breakpad: fix vtable link failure
Date: Fri, 02 Oct 2026 06:51:47 +0000
Message-ID: <569323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569323
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Fix breakpad failing to link microdump_stackwalk with the current toolchain.

`FastModuleFactory::CreateModule` and `BasicModuleFactory::CreateModule` were defined inline in `module_factory.h`. This causes translation units including the header, notably `source_line_resolver_base.o`, to reference the corresponding source line resolver vtables. `microdump_stackwalk` links `source_line_resolver_base.o` but not `fast_source_line_resolver.o`, resulting in:
```text
undefined reference to `vtable for google_breakpad::FastSourceLineResolver::Module'
```
Carry the fix from OpenEmbedded (`openembedded/meta-openembedded@5effccd77aa63986f3169c2e9a012ab35dc0b2c8`), authored by Khem Raj, which moves the `CreateModule` definitions into their respective implementation files.

Resolves #569271

### Verification

`nixpkgs-review wip --staged` on `x86_64-linux` identified and successfully built all 5 affected packages:

- `breakpad`
- `sentry-native`
- `noctalia-qs`
- `protonmail-bridge-gui`
- `noctalia-shell`

`breakpad`, `noctalia-qs`, and `noctalia-shell` were also built directly before running `nixpkgs-review`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569323
base-commit: daa207ec8de771f6dccbfe7c2aa6eaa2e3dc67a8
