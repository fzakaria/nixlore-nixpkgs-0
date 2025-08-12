From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] [25.05] telegram-desktop: 5.13.1 -> 6.0.2, tdlib: 1.8.47 -> 1.8.52, update forks
Date: Tue, 12 Aug 2025 19:38:04 +0000
Message-ID: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of:

- https://github.com/NixOS/nixpkgs/pull/405944
- https://github.com/NixOS/nixpkgs/pull/414062
- https://github.com/NixOS/nixpkgs/pull/415423
- https://github.com/NixOS/nixpkgs/pull/415823
- https://github.com/NixOS/nixpkgs/pull/416566
- https://github.com/NixOS/nixpkgs/pull/421830
- https://github.com/NixOS/nixpkgs/pull/428474
- https://github.com/NixOS/nixpkgs/pull/432995

Gets stable up to speed on the messaging/channels features from the last couple months. As discussed [here](https://github.com/NixOS/nixpkgs/pull/428474#issuecomment-3175792440). The idea behind this backport is that stable users are losing feature parity with the rest of the world, who are constantly being served the latest version....

Tested basic functionality of every telegram-desktop fork and paper-plane. In other words: they all got to the login screen.

Possible problem: the binary name got changed from `telegram-desktop` to `Telegram`. This already caused complaints from unstable, so I am scared of stable users might expect...

I have since added this to the 25.11 release notes:

> `telegram-desktop` packages now uses `Telegram` for its binary. The previous name was `telegram-desktop`. This is due to [an upstream decision](https://github.com/telegramdesktop/tdesktop/commit/56ff5808a3d766f892bc3c3305afb106b629ef6f) to make the name consistent with other platforms.

But I don't think it's fair to retroactively add that to release notes that already are final. I guess I could patch this backport up with a `postFixup` that renames the binaries back again? But that doesn't work with most forks. Some of them even adopted the naming scheme. The binary for `ayugram-desktop` is now called `AyuGram`...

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/433177
base-commit: 5081cea0f45b6d3a8bbe77fd7f38dfc31da77832
