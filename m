From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/fileset/internal.nix: introduce `lib.lists.commonPrefixLength`
Date: Tue, 07 Apr 2026 15:45:02 +0000
Message-ID: <507639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507639
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds `lib.lists.commonPrefixLength`, which returns the length of the common prefix of two lists without allocating an intermediate list. The length-computation logic was already inside `commonPrefix`; this PR just exposes it as its own function.
- Reimplements `commonPrefix` in terms of `commonPrefixLength` so behavior is unchanged.
- Updates the two `length (commonPrefix ...)` callers in `lib/fileset/internal.nix` (`_intersection` and `_difference`) to use the new function, resolving the existing TODOs that were waiting on this.
- Adds tests in `lib/tests/misc.nix` mirroring the existing `commonPrefix` cases (basic examples, empty/equal lists, laziness, and a long-list non-stack-overflow check).

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is `sandbox = relaxed` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested via `nix-instantiate --eval lib/tests/misc.nix` (lib unit tests pass)
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` in a clone of [nixpkgs](https://github.com/nixos/nixpkgs) — N/A, lib-only change
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) release notes)
- [ ] (Package updates) Added a release notes entry if the change is major or breaking — N/A
- [ ] (Module updates) Added a release notes entry if the change is significant
- [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Added documentation — function has a doc comment with type signature and examples, matching `commonPrefix`

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507639
base-commit: ae6006a7eeb68c27be1882d857df7cb3cb83d165
