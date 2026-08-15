From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] llvmPackages.*: enable strict Deps, enable structuredAttrs
Date: Sat, 15 Aug 2026 20:48:19 +0000
Message-ID: <553112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553112
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is part of an ongoing effort to prepare nixpkgs for a future where `strictDeps` and `__structuredAttrs` are enabled for all derivations, either by setting these attributes explicitly, or - hopefully - at some point setting them in builders for various package sets (and eventually `mkDerivation`), or by enabling `strictDepsByDefault` and `structuredAttrsByDefault` in the nixpkgs configuration. We are moving towards this future by having a ratchet in place in CI that forces new packages to have both options enabled.

Transitioning the rest of nixpkgs however is a lot of work, especially since rebuilds with `strictDepsByDefault` and `structuredAttrsByDefault` enabled are very expensive because they rebuild the world from the ground up. Over the last couple of weeks I have been working on setting `strictDeps` and `__structuredAttrs` for various low-level packages to have a foundation that is automatically built by Hydra as part of the normal process. This PR is part of that effort; both for llvm/clang as a compiler in its own right, but also because it is in the closure of the Rust compiler, another big chunk of (new) packages.

* When `strictDeps` are enabled, there is better separation between various types of `*Inputs`, which is both nice for general cleanliness, but also helps set up packages in a way that support cross-compilation more easily (`strictDeps` is enabled for cross, so it's nice to have it enabled for native builds as well). Since `llvmPackages` is part of the closure of various important low-level packages and its own compiler toolchain, I assume that these various `*Inputs` are well-separated already, so I would expect  that enabling `strictDeps` does not break anything.

* When `__structuredAttrs` are enabled, arguments to the (bash) builder are passed in a safer and more consistent way. One of the changes is that attributes of a derivation are only exported as variables if they are defined inside the `env` attrset (something [I already touched `llvmPackages` for](https://github.com/NixOS/nixpkgs/pull/473918)). This also affects `substituteAll`, which I've touched on in this PR - there is some consensus that [using `substituteAll` is a bad idea anyway](https://github.com/NixOS/nixpkgs/issues/237216). Another common source of potential migration issues is that lists in nix code will now actually be arrays on the bash side, so looping over them requires the `$var[@]` syntax now. I have gone through the files when setting `strictDeps` and `__structuredAttrs` and I didn't see anything that falls into that category, but I might've missed something.

I expect the impact of this PR to be both small and big: if all goes well, this is just a modernization of the implementation and shouldn't affect downstream packages or use(r)s at all. But it also is a big step in lowering the effort required to move forward with applying these two attributes everywhere.

In addition to the `nixpkgs-review` for the individual packages in the `llvmPackages` set I have anecdotally tested this change multiple times by rebuilding my existing system configurations (desktop / laptop / servers) with `strictDepsByDefault` and `structuredAttrsByDefault` enabled, and this did not expose any issues - a good smoke test if not firm proof that all is well. Note that this only exercised native compilation on `x86_64-linux` - I am not in a position to test other platforms and if there is doubt about this PR I hope someone else will be willing to run those tests.

## Things done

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553112
base-commit: ba5559be4800918afd19684be61a0d2461451316
