From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] parallel-launcher: 8.3.0 -> 9.0.2
Date: Fri, 17 Oct 2025 03:18:22 +0000
Message-ID: <452803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452803
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

parallel-launcher release notes:
https://gitlab.com/parallel-launcher/parallel-launcher/-/releases/v9.0-0
https://gitlab.com/parallel-launcher/parallel-launcher/-/releases/v9.0-1
https://gitlab.com/parallel-launcher/parallel-launcher/-/releases/v9.0-2

parallel-launcher.parallel-n64-core release notes:
https://gitlab.com/parallel-launcher/parallel-n64/-/releases/v2.25-0
https://gitlab.com/parallel-launcher/parallel-n64/-/releases/v2.26-0
https://gitlab.com/parallel-launcher/parallel-n64/-/releases/v2.26-1
https://gitlab.com/parallel-launcher/parallel-n64/-/releases/v2.26-2
https://gitlab.com/parallel-launcher/parallel-n64/-/releases/v2.27-0
https://gitlab.com/parallel-launcher/parallel-n64/-/releases/v2.27-1

The big packaging change for the PL application is an upgrade from Qt 5 to Qt 6 plus some other new build dependencies that 9.0.0+ expects.

The state of the `discord-rpc` dependency in the nixpkgs PL package as of 8.3.0 is a little strange because:
1. The `discord-rpc` dependency is not actually needed at compile time at all because PL lazy loads it with `dlopen` and provides the headers in its source.
2.  If you enable Discord integration in PL, it downloads a version of `libdiscord-rpc.so` at runtime to a PL config directory somewhere in `$HOME/...`. The nixpkgs `discord-rpc` dependency is not needed to build the current 8.3.0 version of the package at all.
3. Due to #&#8203;2, Discord integration will work even if you have `withDiscordRpc` set to `false`.

Following up from my comment [here](https://github.com/NixOS/nixpkgs/pull/449212#issuecomment-3373471808), this PR changes how we handle the `discord-rpc` dependency to force it to use the version in nixpkgs. With my PR here, if you build the package with `withDiscordRpc` set to `false` and enable Discord integration in PL, it will still prompt you to download the PL-hosted one, but it won't be able to load it because we patched it to no longer look for it in the path in the user's `$HOME/...` directory. I don't want to do more invasive patching to prevent the download and/or not lazy load it.

This is a breaking change because the behavior described by #&#8203;3 is no longer true. To restore Discord integration, this will now force people to override the package. Should I change the default of `withDiscordRpc` to `true` to make sure the old behavior is retained (I would prefer this)? Should people just have to deal with it? Am I overthinking this? Probably.

That all being said... it does feel dumb to purposely cripple the package this way. Especially because it works fine if things are set up as described in #&#8203;2. Part of me just wants to remove the `discord-rpc` dependency stuff entirely, but letting a program download dependencies at runtime like this when they're available in nixpkgs isn't very Nix-y. This is probably fine for now and I can restore the downloading behavior if nixpkgs ever fully drops `discord-rpc`.

If anyone has opinions on how to handle this `discord-rpc` thing, please let me know.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/452803
base-commit: aaa9838faee87663d68d5fb494fd0fa62426d4f1
