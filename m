From: "uku3lig" <uku3lig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/anubis: switch default runtime directory to the new one
Date: Sun, 14 Dec 2025 13:52:07 +0000
Message-ID: <470740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470740
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC. This PR switches the default values for BIND and METRICS_BIND to the new runtime directory (`/run/anubis/anubis-<name>`).

### Motivation
As of right now (both 25.11 and unstable), a "minimal" anubis configuration either results in a deprecation warning, or worse, not evaluating at all due to the `useLegacyRuntimeDirectory` assertion. For example, the following doesn't evaluate, due to the module wanting the new runtime directories:
```nix
services.anubis.instances = {
  "forgejo".settings.TARGET = "http://etna:3000";
  "nitter".settings = {
    TARGET = "http://localhost:1234";
    DIFFICULTY = 6;
  };
};
```
BIND _and_ METRICS_BIND therefore have to be both defined manually, which in my opinion adds a lot of unnecessary friction to the module. However, this is a breaking change. In an attempt to keep some sort of backwards compatibility, I tried both making the default value dependent on `useLegacyRuntimeDirectory` which causes an infinite recursion, or to make it dependent on `stateVersion` which doesn't really fix the issue for the existing module users.

I don't even really know if this change is really interesting in the scope of the module, therefore I'm leaving this PR as a draft until a consensus is found.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/470740
base-commit: ddf625aa20de9a728d63ab56f90738f17a92aec0
