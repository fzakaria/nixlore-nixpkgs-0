From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] factor: refactor deploy to embed image + setting 0.101 as the default packages
Date: Wed, 20 May 2026 08:15:13 +0000
Message-ID: <522173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522173
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.101 is the default `factor-lang`, but not the default Factor package set. I needed 0.101 vocabularies & my environment showed I was using, but was surprised to see the 0.100 vocabularies being unexpectedly referenced.
```console
$ factor -version
Factor 0.101 x86.64 (2298, -, Dec  9 2025 04:49:49)
[Clang (GCC Clang 21.1.8)] on linux
```
To investigate, I created a basic `hello.factor` program that took argument flags to test the basic feature set & debug the factor deployment (where I used AI (DeepSeek) to help walk thru that code since I am still learning Factor).

There are a number of issues:

1. In 0.101, the `unix` vocab changed & started appending an `out` extension breaking expected output locations (which embedding directly into an image avoids)
2. ~~The C bin wrapper is better for this application since we just need to set env vars (no need for Bash’s overhead)~~ (standalone: #527895)
3. The old wrapper adding the `factor -i=*.image`  made it hard to make bins with their own flags (hence testing `hello --name …`)
4. Stripping in the fixup phase culls the magic Factor footer?

This approach copies a base image, embeds the application into that copy postFixup (avoid stripping the image) without needing a separate image.

I have been using this patchset for a few days on a binary I made which worked.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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

[^1]

[^1]: Please consider [giving up MS GitHub](https://sfconservancy.org/GiveUpGitHub/) or offering a non-proprietary, non-US-corporate-controlled mirror for this free software project. I wish to delete this Microsoft account in the future, but I need more projects like this to support alternative methods to send patches & contribute.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522173
base-commit: 15869aa3b532ebbf7561bea7932ddcd19b21c75e
