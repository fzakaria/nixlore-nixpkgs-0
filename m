From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gemini-cli-bin: 0.42.0 -> 0.53.0 and deprecate
Date: Tue, 02 Jun 2026 09:25:20 +0000
Message-ID: <527065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527065
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google-gemini/gemini-cli/compare/v0.42.0..v0.53.0

- Update `ripgrep` patches for the new upstream implementation introduced in v0.44.0
- Add checks to ensure patches take effect

Add `meta.problems.removal` to warn about deprecation.

---

I personally encountered the error "Your current account is not eligible for Gemini Code Assist for individuals because it is not currently available in your location." and thus could not test the basic functionality.
The changes here are aligned with #525473, thanks to @attilaolah.
I am deprecating this package. The source-based `gemini-cli` package now utilizes a bundled build, which resolves the closure size issue and is easier to maintain than dealing with the chunks in this `-bin` variant. And of course, there is the `antigravity-cli` factor.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/527065
base-commit: 16d3b402cfe4a58a4a1c344d1937eda81dbd329c
