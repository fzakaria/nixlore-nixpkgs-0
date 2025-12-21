From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] keyd: 2.5.0 -> 2.6.0, fix service config and cleanup
Date: Sun, 21 Dec 2025 03:15:37 +0000
Message-ID: <472863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472863
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #472585.

Updates and fixes the service so it doesn't fail on startup due to permission issues, since the daemon now tries to up itself to realtime scheduling, which makes sense for a daemon that manages input.

I couldn't get the `CapabilityBoundingSet` settings (left by the previous maintainer) to work, even with realtime scheduling changed to allowed.
This service isn't a useful security boundary, so I'm not worried about removing a broken setting.

This change should also, by consequence, partially fix #290161.
The `keyd` group doesn't exist by default (and is unnecessary for the base daemon), but it shouldn't fail to set itself to the group if the group was created separately/manually.
I haven't tested the application-specific remapper (more than iirc noticing the warning in the service logs was gone), so if this turns out not to be true I'll look at that again separately.

I decided to do some cleanup on the files while I was doing this, including removing some old commented out stuff and unnecessary settings.

In addition to the below, I manually tested the package with equivalent changes to the module.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
   ```
   --------- Report for 'x86_64-linux' ---------
   2 packages blacklisted:
   nixos-install-tools tests.nixos-functions.nixos-test

   2 packages built:
   keyd nixpkgs-manual
   ```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/472863
base-commit: 4930931c997bcfea0429e76e315abf12819c5738
