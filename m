From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] np2kai: Drop OPNA2608 from meta.maintainers, mark Unfree
Date: Sun, 20 Sep 2026 23:02:31 +0000
Message-ID: <565364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565364
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Regarding dropping myself from `meta.maintainers`

  I no longer trust the upstream maintainer, so I will no longer look after this.
Upstream has added a completely new GUI front-end based on wxWidgets to their repo not too long ago. They were quite inactive before the rewrite, but then pushed one huge commit (31k line additions) containing most of the new GUI front-end. Said mega-commit also contained changes to the project's `.gitignore` file to ignore various files & directories that relate to AI usage for development.

I asked if they're using AI for the project, both on the commit that added these lines and in a separate issue, and have received no reply to either message. Looking around their GitHub pages thingy (idk what the proper name for these is) shows various experiments with AI, and when I checked their Twitter account back when this first came up, there were a decent amount of posts & boosts talking very positively about (code) AI.

I no longer have confidence that they aren't using an AI for work on this emulator, so I am personally no longer interested in maintaining it.

##### Regarding the change of `meta.license`

  After some digging, I don't think the purported license of the repo can be fully trusted.
AZO234/NP2kai labels itself as MIT-licensed, with the license added with the first commit in the repo stating:

> Copyright (c) 2017 AZO

NP2kai is really just a Linux-friendly fork of Neko Project II, which has much older roots: https://www.yui.ne.jp/np2/

I was importing the SVN history of the repo linked there into Git to do some tinkering of my own, and this is the first commit that I see there post-import:
```
commit 8d0dffba41c4675d6d5c3010648e1d5c483094ca
Author: yui <yui@7c2116fe-53d0-4aec-ab59-80607f05abc0>
Date:   Thu Oct 16 17:59:41 2003 +0000

    Neko Project II
    
    git-svn-id: https://amethyst.yui.ne.jp/svn/pc98/np2/trunk@2 7c2116fe-53d0-4aec-ab59-80607f05abc0
```
In the original repo, some original source files have 2-clause BSD licensing text, and vendored things like zlib have their expected licenses, but a large chunk of essential files have no licensing text whatsoever. There is no assumed-to-be-generally-applicable LICENSE file at the base repo, nor do any of the contained text files mention a license. So this should prolly be considered source-available Freeware, or for our purposes, `lib.licenses.unfree`.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/565364
base-commit: 9001ff687e423a9d9b18dbe2e7820705065565e5
