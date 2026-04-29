From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] groff: add patch reverting problematic commit from upstream
Date: Wed, 29 Apr 2026 20:12:16 +0000
Message-ID: <514839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514839
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The recent 50fca07b8e98d987eab929212651a9e004e959e7 bump from groff 1.23 to 1.24.1 caused a massive regression in performance when rendering big manpages, like `man 5 configuration.nix`.

This was traced to some recent changes upstream to the continuous rendering mode, that triggered a dormant bug in the code. See:
- https://savannah.gnu.org/bugs/?68145
- https://lists.gnu.org/archive/html/groff/2026-03/msg00087.html

Sadly even applying the recent fixes upstream doesn't fix the issue completely. It seems that the previous behavior was to render the manpage continuously, while the new behavior tries to render the whole manpage in one go. So while the fixes helps, it is never going to recover the same performance as before the bump.

So this is an alternative approach: revert the upstream patch that causes the issue, reverting to the previous rendering behavior. This will make the rendering fast regardless of the optimizations.

Alternative for #514498.
Fixes: #513348.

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/514839
base-commit: e1db70ea0b97c2999d4d8dcb50a7dc438867e0d3
