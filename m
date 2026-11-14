From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildGoModule: coerce CGO_ENABLED to int
Date: Sat, 14 Nov 2026 10:51:46 +0000
Message-ID: <588071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588071
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two parts to this:
- Boolean `CGO_ENABLED` variables are transformed into `1` when true and an empty string when false, which results in Go falling back to it's default value (almost always `1`). Remove the footgun by throwing instead. Technically this is a breaking change, but it sees very little use out-of-tree (and most uses are forks of existing or historical Nixpkgs derivations), so I think it's fine. This low use is also why I'm just throwing on it instead of special-casing it like strings.
- Future PRs will have behavior that needs to toggle based on when CGO is enabled. Always being able to check against an int will make these much easier to handle, instead of needing to account for each case.

Mildly relevant as an example of the boolean footgun: #539612.

The int option is for the most part what's preferred in-tree, so I chose it:
```
$ git grep 'CGO_ENABLED = 0' | wc -l
182

$ git grep 'CGO_ENABLED = "0"' | wc -l
31

$ git grep 'CGO_ENABLED = 1' | wc -l
27

$ git grep 'CGO_ENABLED = "1"' | wc -l
10
```
The odd rebuild count is becuase this only affects derivations that set `CGO_ENABLED` to a string *and* have `__structuredAttrs = true`. Seemingly this only affects the derivation though, not the evaluation output.

One important note: upstream will likely be adding a third, string option for CGO in the near-ish future, which naturally won't work with this. I've thought about it a bit, and I feel that the only realistic alternative option, coercing to a string, tends to violate the expectations users have here -- both we and upstream have pretty consistently recommended using an int, and I assume there's at least some out-of-tree code that relies on this. It also just feels weird to encourage people to use a string to represent what will be, in the vast majority of cases, an int. Instead I'd prefer just special-casing that value if and when it materializes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588071
base-commit: beb7c169d78759734e4aab883421974c95fd8b51
