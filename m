From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rustPlatform.cargoSetupHook: Override build scripts POC
Date: Tue, 13 Oct 2026 20:53:04 +0000
Message-ID: <573765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573765
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This is a proof of concept. I don't really want to do any more changes to the rustPlatform until my others are looked at. If you want to pick this up go ahead, do not ask for permission. If anyone does pick it up, I can probably help push it along a bit in  the background.

### The problem

We want to use Nixpkgs-provided libraries. This is because we will update them, while upstreams generally do not make releases just to bump their lock-files. It also makes it easier to audit what is being built.

The main way of doing this is setting some mystery environment variable (different for every crate), then using pkg-config or cmake to inject the library into the build.

Not all Rust crates support this. Some will unconditionally always build their libraries from a vendored source. One example of this is the mimalloc crate, though there are many others.

### The solution

Cargo has this little-user feature called "[build script overrides](https://doc.rust-lang.org/cargo/reference/build-scripts.html#overriding-build-scripts)". Basically if Cargo detects that a build script tries to link the library specified in the override, the build script **does not run at all*. This means we can use Nixpkgs-built libraries for more crates.

This proof-of-concept shows a library that I am familiar with, with a crate I am familiar with. I also tried using a build-script override for libsqlite for cargo-c, but I am unsure if it is possible to do so.

### The new problem

This circumvents the build script, so we must be careful to enable the correct features and other flags **as if** the build script did run. This is not a simple as it sounds in all cases.

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573765
base-commit: 0f8f3a5d73247cfe9d5df0861c9307e7ee5b34bb
