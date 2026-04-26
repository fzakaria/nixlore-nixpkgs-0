From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maven: add fixed point evaluation to buildMavenPackage
Date: Sun, 26 Apr 2026 13:39:27 +0000
Message-ID: <513696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513696
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows calling `buildMavenPackage` with a function that receives `finalAttrs` as argument, much like `stdenv.mkDerivation(finalAttrs: ...)` works.
This eliminates the need for recursive attr sets, e.g. the following:
```nix
maven.buildMavenPackage rec {
	version = "1.0";
	name = "foo";
	src = fetchFromGitHub {
		owner = "jane-doe";
		repo = "some-repo";
		tag = "v${version"};
		hash = ...;
	}
}
```
can be replaced with:
```nix
maven.buildMavenPackage(finalAttrs: {
	version = "1.0";
	name = "foo";
	src = fetchFromGitHub {
		owner = "jane-doe";
		repo = "some-repo";
		tag = "v${finalAttrs.version"};
		hash = ...;
	}
})
```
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513696
base-commit: 7d12338ee76f60f7e5e750b408ede035008245ba
