From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 21 Sep 2026 19:47:43 +0000
Message-ID: <565635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several of these environment variables were being misused in ways that happened to work fine when host == target, but were likely to break otherwise. Using `targetPlatform` in Go doesn't even really make sense, because of it's native support for cross-compiling, so this is a first step towards removing it from the compiler derivation.

Here is the build script, which docs all of these variables: https://github.com/golang/go/blob/go1.27.1/src/make.bash. (It's equivalent for both 1.26 and 1.27.)

The native build evaluates the same, so this only affects cross-compiling. I built `pkgsCross.aarch64-multiplatform.go` from x86_64-linux, and it built fine, but of course I can't run it. If someone who can could test it, I would appreciate it. Especially for a CGO package, where breakage is probably most likely.

Split off from #565065, which has lots of issues, but I'm relatively confident this part is correct.

See also the Golang matrix room for some extra context on this.

Probably best reviewed commit-by-commit; see the review comments for a bit of context on some decisions. The final commit can be dropped if we don't want to take that risk in this PR.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/565635
base-commit: 597f8f84c2b37fe825a7579066d7cd26b461aa00
