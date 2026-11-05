From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] go: remove GO_EXTLINK_ENABLED
Date: Thu, 05 Nov 2026 18:48:08 +0000
Message-ID: <583737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583737
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261105184808.uwMqswVc2u8rhYy90m9UidJY0Oq-wlr32yTpcMWK4V4@z>

Depends on: #588476

TODO: find test case for pkgsStatic failure -- #593410 may be relevant? Also, add a test case to ensure that both cross- and native- compilation with CGO don't result in a `file` with `/lib`, and does have a `/nix`.

I've done a lot more research on what this variable was supposed to be doing, which I documented as this comment in the original version of the PR:
```
# When CGO is disabled, Go defaults to using it's internal linker. Usually this results
# in a static binary, but enabling PIE causes the output to be dynamically loaded. When cross-compiling,
# the internal linker doesn't know the correct interpreter to use for Nix, so it picks a generic
# /lib one instead. Forcing external linking in this cases allows us to select the right interpreter.
# (Go is capable of finding the correct interpeter for native builds, so this is just a cross-compilation issue.)

# The fact that this variable causes the external linker to be used in CGO-disabled cases might be a bug.
# Go 1.22 specifically disallowed this behavior, and passing the -linkmode=external flag instead results
# in a hard error. As such we should probably try to move away from this, or at least clarify with upstream.
```
So, let's stop relying on a bug. For the PIE case, that behavior only existed in spite of our toolchain patch because of a bug, which is now being resolved in #588476. The only other thing this affects is incidentally static compiling, so do the proper thing in that case and just tell it to externally link. (This is the same solution #582300 landed on.)

I'm pretty confident that what I said above about the interpreter only being an issue when cross-compiling with PIE is accurate because of all the testing we did in #565635 -- we tried cross-compiling tons of things (before the variable got put back), and never had any issues with the interpreter. Now, setting `GO_LDSO` in the compiler derivation and `buildGoModule` means that Go is able to find the correct interpreter in these cases.

There's actually a chance this will unbreak some cross builds: specifically, ones where the package is pure Go and doesn't have a C compiler in it's closure, so cross-compiling fails as the variable forces it to use external. Without it it will use internal and likely succeed (or at least get further).

Closes #465283 (CGO-enabled packages still don't cross-compile statically, but that issue is specifically about CGO-disabled. Static cross-compiled packages using the cc wrapper seems to be broken nixpkgs-wide, AFAICT from my limited testing.)

## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/583737
base-commit: 1e4fd24cea26e2067464c9dffcf9b64810e2d2d3
