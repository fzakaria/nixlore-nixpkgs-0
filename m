From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] stdenv.mkDerivation: cache as much as possible in bootstrapping
Date: Thu, 28 May 2026 18:36:55 +0000
Message-ID: <525312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525312
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, mkDerivation args weren't passed very lazily during bootstrapping. It only passed lib and config at the very end, but it had access to that info far earlier. This meant during each stage, a lot of the helpers that were supposed to be memoised would actually be recomputed. This is specifically a problem for our problems infrastructure, as genCheckProblems tries to compute the problems cache ahead of time - but an import chain from make-derivation -> check-meta -> problems meant that it would make a new cache on every phase.

Now, we pass `lib`, `config`, and `stdenv` individually and as early as we have access to them. Since config is technically overridable when calling the generic stdenv, but all current stdenvs just pass the global config directly, I chose to pass a `defaultConfig` early on, and reuse that for memoisation if a custom config wasn't passed. It'd be simpler to just remove config from the arguments to the generic stdenv, but this would technically make it less powerful - so feedback welcome.

Profiling, this saves about 1% primops for pkgs.hello. This will likely have a smaller impact on larger packages, as they spend more time using the stdenv and less time bootstrapping.

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/525312
base-commit: a2ce3ff95492b2ed7684883a683b437fe9d4b613
