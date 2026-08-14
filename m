From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] makeSetupHook: use explicit substitution and enable structuredAttrs
Date: Fri, 14 Aug 2026 16:50:40 +0000
Message-ID: <552708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552708
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By avoiding the use of `substituteAll` we don't need the substutions to be exported when `__structuredAttrs` is enabled, and by using `--subst-var` I think we avoid argument length issues in practice (since we only use variable names as arguments, not their contents). There is also prior art in https://github.com/NixOS/nixpkgs/blob/ad466008250e04e2633c1a174fb1284840bdc6fb/pkgs/build-support/replace-vars/replace-vars-with.nix#L94 (that function uses `--replace-fail` instead to be more strict about failed substitutions, but using that in this PR would complicate things I think - maybe something to consider in future).

Alternatively, we could keep `substituteAll` and explicitly export all substitution variables beforehand, which is a bit uglier but avoids the argument length issues.

What we cannot do is keep `substituteAll` and put the substitions into `env`, because a substitution can have the same attrname as one of the derivation arguments (e.g. `pname` substitution appears in `nixpkgs`), which causes an eval failure. So I don't really understand the comment I removed.

I have tested this on top of https://github.com/NixOS/nixpkgs/pull/551108 (via the same tests) , so it should pass the sniff test, but it wasn't exhaustively tested on all hooks.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/552708
base-commit: 7cbc6c094ab0e87e2e919e428fdb8d1855d506ac
