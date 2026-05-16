From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] speedify: drop
Date: Sat, 16 May 2026 14:16:22 +0000
Message-ID: <520939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520939
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package was introduced in #415937 and then once bumped back in #445390.

Source: https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/sp/speedify/package.nix

The current version in nixpkgs 15.8.2-12611 is a few versions behind the current one: https://speedify.com/tag/new/

When trying to build you run into the following issue:
```
setting interpreter of /nix/store/6yn9yfczil4hn46jha5hj6p08pl46s7y-speedify-15.8.2-12611/share/speedify/speedify_cli
searching for dependencies of /nix/store/6yn9yfczil4hn46jha5hj6p08pl46s7y-speedify-15.8.2-12611/share/speedify/speedify_cli
    libgcc_s.so.1 -> not found!
setting interpreter of /nix/store/6yn9yfczil4hn46jha5hj6p08pl46s7y-speedify-15.8.2-12611/share/speedify/speedify
searching for dependencies of /nix/store/6yn9yfczil4hn46jha5hj6p08pl46s7y-speedify-15.8.2-12611/share/speedify/speedify
    libgcc_s.so.1 -> not found!
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/6yn9yfczil4hn46jha5hj6p08pl46s7y-speedify-15.8.2-12611/share/speedify/speedify_cli
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/6yn9yfczil4hn46jha5hj6p08pl46s7y-speedify-15.8.2-12611/share/speedify/speedify
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
#516381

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520939
base-commit: b3a0792dc5b3a306358af98f93f74f35157c038b
