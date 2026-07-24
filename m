From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] meta.problems: move unsupported platform support to meta.problems
Date: Fri, 24 Jul 2026 13:02:15 +0000
Message-ID: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Things done

This is the initial draft of migrating the `meta.platforms` checks aka `unsupported` (platforms) into the new [RFC127](https://github.com/NixOS/rfcs/blob/master/rfcs/0127-issues-warnings.md) style `meta.problems`.

This is still missing support for
 * proper remediation messages like we used to have them. The way they are currently implemented in `problems.nix` isn't flexible enough yet. I'll work on that next.
 * it isn't enabled by default (see commit messages) 
 * there are no new tests for it yet but I've some locally and will add them once the kinks are ironed out
 * release notes making note of using the `matchers` facilities to deal with unsupported platform attributes. The current configuration via `nixpkgs.config` and the environment variables are still supported. We likely need at least one release cycles before we can deprecate them (if we want that).

This PR currently depends on #545182 as the test otherwise show false negatives when ran.

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] `nix-build -A tests.problems`
- NixOS Release Notes
  - [ ] Make note in the matchers sections
  - [ ] Make a deprecation note on the old behaviour, probably first a `builtins.throw` warning when they are bing used (as authoritative override), then a failure and then rip them out for good in N+2 releases?
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy]. No AI was used for this work :)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/545234
base-commit: 6eab56a823dd5d37f6faed59056962f7b33dcadb
