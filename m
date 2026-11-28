From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildMozillaMach: allow unsigned addons and sideloading by default
Date: Sat, 28 Nov 2026 01:27:41 +0000
Message-ID: <594417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594417
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, upstream release/beta builds of Firefox prevent users from loading unsigned extensions with no escape hatch (Thunderbird already [does not support addons signing](https://developer.thunderbird.net/add-ons/web-extension-themes#the-manifest.json-file) so this change has no effect there). This seems to help Mozilla maintain control of their ecosystem, but serves no discernible security purpose:

1. Even with these build options, the default `xpinstall.signatures.required = true` option protects technically unsophisticated users from accidentally installing unsigned extensions.
2. I can't imagine a security model where an adversary can install Firefox addons but not pwn the user in a million other ways, e.g. replacing firefox on `$PATH` with their own hostile binary, installing a malicious `userscript.js`, or simply exfiltrating the user's auth cookies.
3. Firefox addons [do not even necessarily undergo manual review](https://extensionworkshop.com/documentation/publish/signing-and-distribution-overview/) before being signed, and some extensions that were removed from addons.mozilla.org (like bypass-paywalls-clean) continue be signed by Mozilla.

Librewolf [already sets](https://github.com/NixOS/nixpkgs/blob/5cc6a2f59569b66f57cef001d8609ea6af0b3c12/pkgs/by-name/li/librewolf-unwrapped/package.nix#L54) these options as sensible defaults. I think the most user-friendly thing is to do the same here, so that users who want to install their own unsigned extensions need not recompile Firefox.

Closes #273509.

## Things done

Set `enableAddonSigning = false` and `enableAddonSideload = true` by default for Firefox.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594417
base-commit: 9aed5d46f9422c873fe45930d008fb447d7dbb66
